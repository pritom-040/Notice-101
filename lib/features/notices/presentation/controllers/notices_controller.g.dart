// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticesBoardState> {
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noNoticeAutoRetry,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'6a91d9e93e8c3edf092a5d1d840f3dbd9c90b1fa';

abstract class _$NoticesController extends $AsyncNotifier<NoticesBoardState> {
  FutureOr<NoticesBoardState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticesBoardState>, NoticesBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesBoardState>, NoticesBoardState>,
              AsyncValue<NoticesBoardState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
