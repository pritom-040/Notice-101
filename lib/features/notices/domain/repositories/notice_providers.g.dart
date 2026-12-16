// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'1cdc8a984f81ca3bb74c7e76322382d4cd5737cd';

@ProviderFor(noticeMockDebugControl)
final noticeMockDebugControlProvider = NoticeMockDebugControlProvider._();

final class NoticeMockDebugControlProvider
    extends
        $FunctionalProvider<
          NoticeMockDebugControl,
          NoticeMockDebugControl,
          NoticeMockDebugControl
        >
    with $Provider<NoticeMockDebugControl> {
  NoticeMockDebugControlProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeMockDebugControlProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeMockDebugControlHash();

  @$internal
  @override
  $ProviderElement<NoticeMockDebugControl> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeMockDebugControl create(Ref ref) {
    return noticeMockDebugControl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeMockDebugControl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeMockDebugControl>(value),
    );
  }
}

String _$noticeMockDebugControlHash() =>
    r'f5151eb3882399fb6d3912494806fd6d5d993d27';
