// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'main_management.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MainState {
  Filter get filter => throw _privateConstructorUsedError;
  bool get loading => throw _privateConstructorUsedError;
  List<EventLog> get logs => throw _privateConstructorUsedError;
  List<EventLog> get filtered => throw _privateConstructorUsedError;

  /// Create a copy of MainState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MainStateCopyWith<MainState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MainStateCopyWith<$Res> {
  factory $MainStateCopyWith(MainState value, $Res Function(MainState) then) =
      _$MainStateCopyWithImpl<$Res, MainState>;
  @useResult
  $Res call(
      {Filter filter,
      bool loading,
      List<EventLog> logs,
      List<EventLog> filtered});

  $FilterCopyWith<$Res> get filter;
}

/// @nodoc
class _$MainStateCopyWithImpl<$Res, $Val extends MainState>
    implements $MainStateCopyWith<$Res> {
  _$MainStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MainState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filter = null,
    Object? loading = null,
    Object? logs = null,
    Object? filtered = null,
  }) {
    return _then(_value.copyWith(
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as Filter,
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      logs: null == logs
          ? _value.logs
          : logs // ignore: cast_nullable_to_non_nullable
              as List<EventLog>,
      filtered: null == filtered
          ? _value.filtered
          : filtered // ignore: cast_nullable_to_non_nullable
              as List<EventLog>,
    ) as $Val);
  }

  /// Create a copy of MainState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FilterCopyWith<$Res> get filter {
    return $FilterCopyWith<$Res>(_value.filter, (value) {
      return _then(_value.copyWith(filter: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MainStateImplCopyWith<$Res>
    implements $MainStateCopyWith<$Res> {
  factory _$$MainStateImplCopyWith(
          _$MainStateImpl value, $Res Function(_$MainStateImpl) then) =
      __$$MainStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Filter filter,
      bool loading,
      List<EventLog> logs,
      List<EventLog> filtered});

  @override
  $FilterCopyWith<$Res> get filter;
}

/// @nodoc
class __$$MainStateImplCopyWithImpl<$Res>
    extends _$MainStateCopyWithImpl<$Res, _$MainStateImpl>
    implements _$$MainStateImplCopyWith<$Res> {
  __$$MainStateImplCopyWithImpl(
      _$MainStateImpl _value, $Res Function(_$MainStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of MainState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filter = null,
    Object? loading = null,
    Object? logs = null,
    Object? filtered = null,
  }) {
    return _then(_$MainStateImpl(
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as Filter,
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      logs: null == logs
          ? _value._logs
          : logs // ignore: cast_nullable_to_non_nullable
              as List<EventLog>,
      filtered: null == filtered
          ? _value._filtered
          : filtered // ignore: cast_nullable_to_non_nullable
              as List<EventLog>,
    ));
  }
}

/// @nodoc

class _$MainStateImpl implements _MainState {
  const _$MainStateImpl(
      {this.filter = const Filter(),
      this.loading = false,
      final List<EventLog> logs = const [],
      final List<EventLog> filtered = const []})
      : _logs = logs,
        _filtered = filtered;

  @override
  @JsonKey()
  final Filter filter;
  @override
  @JsonKey()
  final bool loading;
  final List<EventLog> _logs;
  @override
  @JsonKey()
  List<EventLog> get logs {
    if (_logs is EqualUnmodifiableListView) return _logs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_logs);
  }

  final List<EventLog> _filtered;
  @override
  @JsonKey()
  List<EventLog> get filtered {
    if (_filtered is EqualUnmodifiableListView) return _filtered;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filtered);
  }

  @override
  String toString() {
    return 'MainState(filter: $filter, loading: $loading, logs: $logs, filtered: $filtered)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MainStateImpl &&
            (identical(other.filter, filter) || other.filter == filter) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            const DeepCollectionEquality().equals(other._logs, _logs) &&
            const DeepCollectionEquality().equals(other._filtered, _filtered));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      filter,
      loading,
      const DeepCollectionEquality().hash(_logs),
      const DeepCollectionEquality().hash(_filtered));

  /// Create a copy of MainState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MainStateImplCopyWith<_$MainStateImpl> get copyWith =>
      __$$MainStateImplCopyWithImpl<_$MainStateImpl>(this, _$identity);
}

abstract class _MainState implements MainState {
  const factory _MainState(
      {final Filter filter,
      final bool loading,
      final List<EventLog> logs,
      final List<EventLog> filtered}) = _$MainStateImpl;

  @override
  Filter get filter;
  @override
  bool get loading;
  @override
  List<EventLog> get logs;
  @override
  List<EventLog> get filtered;

  /// Create a copy of MainState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MainStateImplCopyWith<_$MainStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MainEffect {}

/// @nodoc
abstract class $MainEffectCopyWith<$Res> {
  factory $MainEffectCopyWith(
          MainEffect value, $Res Function(MainEffect) then) =
      _$MainEffectCopyWithImpl<$Res, MainEffect>;
}

/// @nodoc
class _$MainEffectCopyWithImpl<$Res, $Val extends MainEffect>
    implements $MainEffectCopyWith<$Res> {
  _$MainEffectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MainEffect
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$MainEffectImplCopyWith<$Res> {
  factory _$$MainEffectImplCopyWith(
          _$MainEffectImpl value, $Res Function(_$MainEffectImpl) then) =
      __$$MainEffectImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$MainEffectImplCopyWithImpl<$Res>
    extends _$MainEffectCopyWithImpl<$Res, _$MainEffectImpl>
    implements _$$MainEffectImplCopyWith<$Res> {
  __$$MainEffectImplCopyWithImpl(
      _$MainEffectImpl _value, $Res Function(_$MainEffectImpl) _then)
      : super(_value, _then);

  /// Create a copy of MainEffect
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$MainEffectImpl implements _MainEffect {
  const _$MainEffectImpl();

  @override
  String toString() {
    return 'MainEffect()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$MainEffectImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;
}

abstract class _MainEffect implements MainEffect {
  const factory _MainEffect() = _$MainEffectImpl;
}
