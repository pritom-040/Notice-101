import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

/// Dio [HttpClientAdapter] that serves mock notices from `assets/mock/notices.json`,
/// maintains read state in memory across requests, and exposes deterministic
/// debug toggles to demonstrate error and rollback flows.
class MockNoticeAdapter implements HttpClientAdapter, NoticeMockDebugControl {
  MockNoticeAdapter({
    required NoticeLocalStorage localStorage,
    AssetBundle? assetBundle,
    String assetPath = 'assets/mock/notices.json',
    Duration loadDelay = const Duration(seconds: 5),
    Duration saveDelay = const Duration(milliseconds: 450),
  }) : this._internal(
         localStorage,
         assetBundle ?? rootBundle,
         assetPath: assetPath,
         loadDelay: loadDelay,
         saveDelay: saveDelay,
       );

  MockNoticeAdapter._internal(
    this._localStorage,
    this._assetBundle, {
    required this.assetPath,
    required this.loadDelay,
    required this.saveDelay,
  });

  final NoticeLocalStorage _localStorage;
  final AssetBundle _assetBundle;
  final String assetPath;
  final Duration loadDelay;
  final Duration saveDelay;

  List<Map<String, dynamic>>? _inMemoryNotices;

  @override
  bool failNextLoadOnce = false;

  @override
  bool failNextSaveOnce = false;

  @override
  bool simulateEmptyOnce = false;

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_inMemoryNotices != null) return _inMemoryNotices!;

    final jsonString = await _assetBundle.loadString(assetPath);
    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
    final rawList = (decoded['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();

    final overrides = _localStorage.loadReadOverrides();
    for (final item in rawList) {
      final id = item['id'] as String?;
      if (id != null && overrides.containsKey(id)) {
        item['is_read'] = overrides[id];
      }
    }

    _inMemoryNotices = rawList;
    return _inMemoryNotices!;
  }

  @override
  Future<void> resetAllReadStates() async {
    await _localStorage.clearAll();
    _inMemoryNotices = null;
    await _ensureLoaded();
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      await Future<void>.delayed(loadDelay);

      if (failNextLoadOnce) {
        failNextLoadOnce = false;
        return _jsonResponse({
          'message': 'Simulated network error',
        }, statusCode: 503);
      }

      if (simulateEmptyOnce) {
        simulateEmptyOnce = false;
        return _jsonResponse({
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': <Map<String, dynamic>>[],
        });
      }

      final notices = await _ensureLoaded();
      final filter = options.queryParameters['filter'];
      final payloadNotices = filter == 'unread'
          ? notices.where((n) => n['is_read'] == false).toList()
          : notices;

      return _jsonResponse({
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': payloadNotices
            .map((e) => Map<String, dynamic>.from(e))
            .toList(),
      });
    }

    if (method == 'POST' && path == '/notices/read-all') {
      await Future<void>.delayed(saveDelay);

      if (failNextSaveOnce) {
        failNextSaveOnce = false;
        return _jsonResponse({
          'message': 'Simulated save failure',
        }, statusCode: 500);
      }

      final notices = await _ensureLoaded();
      var updated = 0;
      for (final item in notices) {
        if (item['is_read'] != true) {
          item['is_read'] = true;
          updated++;
        }
      }
      return _jsonResponse({'updated': updated});
    }

    final singleMatch = RegExp(r'^/notices/([^/]+)/(read|unread)$')
        .firstMatch(path);
    if (method == 'POST' && singleMatch != null) {
      await Future<void>.delayed(saveDelay);

      if (failNextSaveOnce) {
        failNextSaveOnce = false;
        return _jsonResponse({
          'message': 'Simulated save failure',
        }, statusCode: 500);
      }

      final id = singleMatch.group(1)!;
      final markRead = singleMatch.group(2) == 'read';
      final notices = await _ensureLoaded();
      final idx = notices.indexWhere((n) => n['id'] == id);
      if (idx == -1) {
        return _jsonResponse({'message': 'Notice not found'}, statusCode: 404);
      }
      notices[idx]['is_read'] = markRead;
      return _jsonResponse({'id': id, 'is_read': markRead});
    }

    return _jsonResponse({'message': 'Not found'}, statusCode: 404);
  }

  ResponseBody _jsonResponse(
    Map<String, dynamic> data, {
    int statusCode = 200,
  }) {
    return ResponseBody.fromString(
      jsonEncode(data),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
