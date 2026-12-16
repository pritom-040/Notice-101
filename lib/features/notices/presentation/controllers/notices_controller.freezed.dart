// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get id; NoticeFeedbackKind get kind; String? get noticeId;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeFeedbackEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.noticeId, _this.noticeId) || other.noticeId == _this.noticeId));
}


@override
int get hashCode {
  final _this = this as NoticeFeedbackEvent;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.noticeId);
}

@override
String toString() {
  final _this = this as NoticeFeedbackEvent;
  return 'NoticeFeedbackEvent(id: ${_this.id}, kind: ${_this.kind}, noticeId: ${_this.noticeId})';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int id, NoticeFeedbackKind kind, String? noticeId
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? noticeId = freezed,}) {
  return _then(NoticeFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackKind,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFeedbackEvent value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  NoticeFeedbackKind kind,  String? noticeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.id,_that.kind,_that.noticeId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  NoticeFeedbackKind kind,  String? noticeId)  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
return $default(_that.id,_that.kind,_that.noticeId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  NoticeFeedbackKind kind,  String? noticeId)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.id,_that.kind,_that.noticeId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeFeedbackEvent implements NoticeFeedbackEvent {
  const _NoticeFeedbackEvent({required this.id, required this.kind, this.noticeId});
  

@override final  int id;
@override final  NoticeFeedbackKind kind;
@override final  String? noticeId;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFeedbackEventCopyWith<_NoticeFeedbackEvent> get copyWith => __$NoticeFeedbackEventCopyWithImpl<_NoticeFeedbackEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFeedbackEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,noticeId);
}

@override
String toString() {
    return 'NoticeFeedbackEvent(id: $id, kind: $kind, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$NoticeFeedbackEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory _$NoticeFeedbackEventCopyWith(_NoticeFeedbackEvent value, $Res Function(_NoticeFeedbackEvent) _then) = __$NoticeFeedbackEventCopyWithImpl;
@override @useResult
$Res call({
 int id, NoticeFeedbackKind kind, String? noticeId
});




}
/// @nodoc
class __$NoticeFeedbackEventCopyWithImpl<$Res>
    implements _$NoticeFeedbackEventCopyWith<$Res> {
  __$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final _NoticeFeedbackEvent _self;
  final $Res Function(_NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? noticeId = freezed,}) {
  return _then(_NoticeFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackKind,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$NoticesBoardState {

 List<Notice> get notices; NoticeReadFilter get readFilter; NoticeCategoryFilter get categoryFilter; Set<String> get expandedIds; Set<String> get savingIds; bool get isMarkingAllRead; NoticeFeedbackEvent? get feedbackEvent;
/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesBoardStateCopyWith<NoticesBoardState> get copyWith => _$NoticesBoardStateCopyWithImpl<NoticesBoardState>(this as NoticesBoardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesBoardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesBoardState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.readFilter, _this.readFilter) || other.readFilter == _this.readFilter)&&(identical(other.categoryFilter, _this.categoryFilter) || other.categoryFilter == _this.categoryFilter)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.savingIds, _this.savingIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead)&&(identical(other.feedbackEvent, _this.feedbackEvent) || other.feedbackEvent == _this.feedbackEvent));
}


@override
int get hashCode {
  final _this = this as NoticesBoardState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.readFilter,_this.categoryFilter,const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.savingIds),_this.isMarkingAllRead,_this.feedbackEvent);
}

@override
String toString() {
  final _this = this as NoticesBoardState;
  return 'NoticesBoardState(notices: ${_this.notices}, readFilter: ${_this.readFilter}, categoryFilter: ${_this.categoryFilter}, expandedIds: ${_this.expandedIds}, savingIds: ${_this.savingIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, feedbackEvent: ${_this.feedbackEvent})';
}


}

/// @nodoc
abstract mixin class $NoticesBoardStateCopyWith<$Res>  {
  factory $NoticesBoardStateCopyWith(NoticesBoardState value, $Res Function(NoticesBoardState) _then) = _$NoticesBoardStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeReadFilter readFilter, NoticeCategoryFilter categoryFilter, Set<String> expandedIds, Set<String> savingIds, bool isMarkingAllRead, NoticeFeedbackEvent? feedbackEvent
});


$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class _$NoticesBoardStateCopyWithImpl<$Res>
    implements $NoticesBoardStateCopyWith<$Res> {
  _$NoticesBoardStateCopyWithImpl(this._self, this._then);

  final NoticesBoardState _self;
  final $Res Function(NoticesBoardState) _then;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? readFilter = null,Object? categoryFilter = null,Object? expandedIds = null,Object? savingIds = null,Object? isMarkingAllRead = null,Object? feedbackEvent = freezed,}) {
  return _then(NoticesBoardState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as NoticeReadFilter,categoryFilter: null == categoryFilter ? _self.categoryFilter : categoryFilter // ignore: cast_nullable_to_non_nullable
as NoticeCategoryFilter,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,savingIds: null == savingIds ? _self.savingIds : savingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesBoardState].
extension NoticesBoardStatePatterns on NoticesBoardState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesBoardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesBoardState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesBoardState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesBoardState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategoryFilter categoryFilter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedbackEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that.notices,_that.readFilter,_that.categoryFilter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.feedbackEvent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategoryFilter categoryFilter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedbackEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticesBoardState():
return $default(_that.notices,_that.readFilter,_that.categoryFilter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.feedbackEvent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategoryFilter categoryFilter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedbackEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that.notices,_that.readFilter,_that.categoryFilter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.feedbackEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesBoardState implements NoticesBoardState {
  const _NoticesBoardState({required  List<Notice> notices, this.readFilter = NoticeReadFilter.all, this.categoryFilter = NoticeCategoryFilter.all,  Set<String> expandedIds = const <String>{},  Set<String> savingIds = const <String>{}, this.isMarkingAllRead = false, this.feedbackEvent}): _notices = notices,_expandedIds = expandedIds,_savingIds = savingIds;
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeReadFilter readFilter;
@override@JsonKey() final  NoticeCategoryFilter categoryFilter;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _savingIds;
@override@JsonKey() Set<String> get savingIds {
  if (_savingIds is EqualUnmodifiableSetView) return _savingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_savingIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticeFeedbackEvent? feedbackEvent;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesBoardStateCopyWith<_NoticesBoardState> get copyWith => __$NoticesBoardStateCopyWithImpl<_NoticesBoardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesBoardState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.readFilter, readFilter) || other.readFilter == readFilter)&&(identical(other.categoryFilter, categoryFilter) || other.categoryFilter == categoryFilter)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.savingIds, _savingIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.feedbackEvent, feedbackEvent) || other.feedbackEvent == feedbackEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),readFilter,categoryFilter,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_savingIds),isMarkingAllRead,feedbackEvent);
}

@override
String toString() {
    return 'NoticesBoardState(notices: $notices, readFilter: $readFilter, categoryFilter: $categoryFilter, expandedIds: $expandedIds, savingIds: $savingIds, isMarkingAllRead: $isMarkingAllRead, feedbackEvent: $feedbackEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticesBoardStateCopyWith<$Res> implements $NoticesBoardStateCopyWith<$Res> {
  factory _$NoticesBoardStateCopyWith(_NoticesBoardState value, $Res Function(_NoticesBoardState) _then) = __$NoticesBoardStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeReadFilter readFilter, NoticeCategoryFilter categoryFilter, Set<String> expandedIds, Set<String> savingIds, bool isMarkingAllRead, NoticeFeedbackEvent? feedbackEvent
});


@override $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class __$NoticesBoardStateCopyWithImpl<$Res>
    implements _$NoticesBoardStateCopyWith<$Res> {
  __$NoticesBoardStateCopyWithImpl(this._self, this._then);

  final _NoticesBoardState _self;
  final $Res Function(_NoticesBoardState) _then;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? readFilter = null,Object? categoryFilter = null,Object? expandedIds = null,Object? savingIds = null,Object? isMarkingAllRead = null,Object? feedbackEvent = freezed,}) {
  return _then(_NoticesBoardState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as NoticeReadFilter,categoryFilter: null == categoryFilter ? _self.categoryFilter : categoryFilter // ignore: cast_nullable_to_non_nullable
as NoticeCategoryFilter,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,savingIds: null == savingIds ? _self._savingIds : savingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}

// dart format on
