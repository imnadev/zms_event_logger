// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EventLog _$EventLogFromJson(Map<String, dynamic> json) {
  return _EventLog.fromJson(json);
}

/// @nodoc
mixin _$EventLog {
  EventLogType get type => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String? get method => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  dynamic get headers => throw _privateConstructorUsedError;
  dynamic get body => throw _privateConstructorUsedError;
  int? get statusCode => throw _privateConstructorUsedError;
  String? get exception => throw _privateConstructorUsedError;
  List<String>? get stackTrace => throw _privateConstructorUsedError;
  String? get state => throw _privateConstructorUsedError;
  String? get from => throw _privateConstructorUsedError;
  String? get to => throw _privateConstructorUsedError;
  String? get event => throw _privateConstructorUsedError;
  String? get current => throw _privateConstructorUsedError;
  String? get next => throw _privateConstructorUsedError;
  Map<String, dynamic>? get eld => throw _privateConstructorUsedError;
  Map<String, dynamic>? get status => throw _privateConstructorUsedError;
  String? get effect => throw _privateConstructorUsedError;
  Map<String, dynamic>? get currentState => throw _privateConstructorUsedError;
  Map<String, dynamic>? get nextState => throw _privateConstructorUsedError;

  /// Serializes this EventLog to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EventLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventLogCopyWith<EventLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventLogCopyWith<$Res> {
  factory $EventLogCopyWith(EventLog value, $Res Function(EventLog) then) =
      _$EventLogCopyWithImpl<$Res, EventLog>;
  @useResult
  $Res call(
      {EventLogType type,
      DateTime timestamp,
      String? method,
      String? url,
      dynamic headers,
      dynamic body,
      int? statusCode,
      String? exception,
      List<String>? stackTrace,
      String? state,
      String? from,
      String? to,
      String? event,
      String? current,
      String? next,
      Map<String, dynamic>? eld,
      Map<String, dynamic>? status,
      String? effect,
      Map<String, dynamic>? currentState,
      Map<String, dynamic>? nextState});
}

/// @nodoc
class _$EventLogCopyWithImpl<$Res, $Val extends EventLog>
    implements $EventLogCopyWith<$Res> {
  _$EventLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? timestamp = null,
    Object? method = freezed,
    Object? url = freezed,
    Object? headers = freezed,
    Object? body = freezed,
    Object? statusCode = freezed,
    Object? exception = freezed,
    Object? stackTrace = freezed,
    Object? state = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? event = freezed,
    Object? current = freezed,
    Object? next = freezed,
    Object? eld = freezed,
    Object? status = freezed,
    Object? effect = freezed,
    Object? currentState = freezed,
    Object? nextState = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as EventLogType,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      method: freezed == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      headers: freezed == headers
          ? _value.headers
          : headers // ignore: cast_nullable_to_non_nullable
              as dynamic,
      body: freezed == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusCode: freezed == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int?,
      exception: freezed == exception
          ? _value.exception
          : exception // ignore: cast_nullable_to_non_nullable
              as String?,
      stackTrace: freezed == stackTrace
          ? _value.stackTrace
          : stackTrace // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String?,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as String?,
      current: freezed == current
          ? _value.current
          : current // ignore: cast_nullable_to_non_nullable
              as String?,
      next: freezed == next
          ? _value.next
          : next // ignore: cast_nullable_to_non_nullable
              as String?,
      eld: freezed == eld
          ? _value.eld
          : eld // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      effect: freezed == effect
          ? _value.effect
          : effect // ignore: cast_nullable_to_non_nullable
              as String?,
      currentState: freezed == currentState
          ? _value.currentState
          : currentState // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      nextState: freezed == nextState
          ? _value.nextState
          : nextState // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EventLogImplCopyWith<$Res>
    implements $EventLogCopyWith<$Res> {
  factory _$$EventLogImplCopyWith(
          _$EventLogImpl value, $Res Function(_$EventLogImpl) then) =
      __$$EventLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {EventLogType type,
      DateTime timestamp,
      String? method,
      String? url,
      dynamic headers,
      dynamic body,
      int? statusCode,
      String? exception,
      List<String>? stackTrace,
      String? state,
      String? from,
      String? to,
      String? event,
      String? current,
      String? next,
      Map<String, dynamic>? eld,
      Map<String, dynamic>? status,
      String? effect,
      Map<String, dynamic>? currentState,
      Map<String, dynamic>? nextState});
}

/// @nodoc
class __$$EventLogImplCopyWithImpl<$Res>
    extends _$EventLogCopyWithImpl<$Res, _$EventLogImpl>
    implements _$$EventLogImplCopyWith<$Res> {
  __$$EventLogImplCopyWithImpl(
      _$EventLogImpl _value, $Res Function(_$EventLogImpl) _then)
      : super(_value, _then);

  /// Create a copy of EventLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? timestamp = null,
    Object? method = freezed,
    Object? url = freezed,
    Object? headers = freezed,
    Object? body = freezed,
    Object? statusCode = freezed,
    Object? exception = freezed,
    Object? stackTrace = freezed,
    Object? state = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? event = freezed,
    Object? current = freezed,
    Object? next = freezed,
    Object? eld = freezed,
    Object? status = freezed,
    Object? effect = freezed,
    Object? currentState = freezed,
    Object? nextState = freezed,
  }) {
    return _then(_$EventLogImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as EventLogType,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      method: freezed == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      headers: freezed == headers
          ? _value.headers
          : headers // ignore: cast_nullable_to_non_nullable
              as dynamic,
      body: freezed == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusCode: freezed == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int?,
      exception: freezed == exception
          ? _value.exception
          : exception // ignore: cast_nullable_to_non_nullable
              as String?,
      stackTrace: freezed == stackTrace
          ? _value._stackTrace
          : stackTrace // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String?,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as String?,
      current: freezed == current
          ? _value.current
          : current // ignore: cast_nullable_to_non_nullable
              as String?,
      next: freezed == next
          ? _value.next
          : next // ignore: cast_nullable_to_non_nullable
              as String?,
      eld: freezed == eld
          ? _value._eld
          : eld // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      status: freezed == status
          ? _value._status
          : status // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      effect: freezed == effect
          ? _value.effect
          : effect // ignore: cast_nullable_to_non_nullable
              as String?,
      currentState: freezed == currentState
          ? _value._currentState
          : currentState // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      nextState: freezed == nextState
          ? _value._nextState
          : nextState // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventLogImpl extends _EventLog {
  const _$EventLogImpl(
      {required this.type,
      required this.timestamp,
      this.method,
      this.url,
      this.headers,
      this.body,
      this.statusCode,
      this.exception,
      final List<String>? stackTrace,
      this.state,
      this.from,
      this.to,
      this.event,
      this.current,
      this.next,
      final Map<String, dynamic>? eld,
      final Map<String, dynamic>? status,
      this.effect,
      final Map<String, dynamic>? currentState,
      final Map<String, dynamic>? nextState})
      : _stackTrace = stackTrace,
        _eld = eld,
        _status = status,
        _currentState = currentState,
        _nextState = nextState,
        super._();

  factory _$EventLogImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventLogImplFromJson(json);

  @override
  final EventLogType type;
  @override
  final DateTime timestamp;
  @override
  final String? method;
  @override
  final String? url;
  @override
  final dynamic headers;
  @override
  final dynamic body;
  @override
  final int? statusCode;
  @override
  final String? exception;
  final List<String>? _stackTrace;
  @override
  List<String>? get stackTrace {
    final value = _stackTrace;
    if (value == null) return null;
    if (_stackTrace is EqualUnmodifiableListView) return _stackTrace;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? state;
  @override
  final String? from;
  @override
  final String? to;
  @override
  final String? event;
  @override
  final String? current;
  @override
  final String? next;
  final Map<String, dynamic>? _eld;
  @override
  Map<String, dynamic>? get eld {
    final value = _eld;
    if (value == null) return null;
    if (_eld is EqualUnmodifiableMapView) return _eld;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _status;
  @override
  Map<String, dynamic>? get status {
    final value = _status;
    if (value == null) return null;
    if (_status is EqualUnmodifiableMapView) return _status;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? effect;
  final Map<String, dynamic>? _currentState;
  @override
  Map<String, dynamic>? get currentState {
    final value = _currentState;
    if (value == null) return null;
    if (_currentState is EqualUnmodifiableMapView) return _currentState;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _nextState;
  @override
  Map<String, dynamic>? get nextState {
    final value = _nextState;
    if (value == null) return null;
    if (_nextState is EqualUnmodifiableMapView) return _nextState;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'EventLog(type: $type, timestamp: $timestamp, method: $method, url: $url, headers: $headers, body: $body, statusCode: $statusCode, exception: $exception, stackTrace: $stackTrace, state: $state, from: $from, to: $to, event: $event, current: $current, next: $next, eld: $eld, status: $status, effect: $effect, currentState: $currentState, nextState: $nextState)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventLogImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.url, url) || other.url == url) &&
            const DeepCollectionEquality().equals(other.headers, headers) &&
            const DeepCollectionEquality().equals(other.body, body) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.exception, exception) ||
                other.exception == exception) &&
            const DeepCollectionEquality()
                .equals(other._stackTrace, _stackTrace) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.current, current) || other.current == current) &&
            (identical(other.next, next) || other.next == next) &&
            const DeepCollectionEquality().equals(other._eld, _eld) &&
            const DeepCollectionEquality().equals(other._status, _status) &&
            (identical(other.effect, effect) || other.effect == effect) &&
            const DeepCollectionEquality()
                .equals(other._currentState, _currentState) &&
            const DeepCollectionEquality()
                .equals(other._nextState, _nextState));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        type,
        timestamp,
        method,
        url,
        const DeepCollectionEquality().hash(headers),
        const DeepCollectionEquality().hash(body),
        statusCode,
        exception,
        const DeepCollectionEquality().hash(_stackTrace),
        state,
        from,
        to,
        event,
        current,
        next,
        const DeepCollectionEquality().hash(_eld),
        const DeepCollectionEquality().hash(_status),
        effect,
        const DeepCollectionEquality().hash(_currentState),
        const DeepCollectionEquality().hash(_nextState)
      ]);

  /// Create a copy of EventLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventLogImplCopyWith<_$EventLogImpl> get copyWith =>
      __$$EventLogImplCopyWithImpl<_$EventLogImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventLogImplToJson(
      this,
    );
  }
}

abstract class _EventLog extends EventLog {
  const factory _EventLog(
      {required final EventLogType type,
      required final DateTime timestamp,
      final String? method,
      final String? url,
      final dynamic headers,
      final dynamic body,
      final int? statusCode,
      final String? exception,
      final List<String>? stackTrace,
      final String? state,
      final String? from,
      final String? to,
      final String? event,
      final String? current,
      final String? next,
      final Map<String, dynamic>? eld,
      final Map<String, dynamic>? status,
      final String? effect,
      final Map<String, dynamic>? currentState,
      final Map<String, dynamic>? nextState}) = _$EventLogImpl;
  const _EventLog._() : super._();

  factory _EventLog.fromJson(Map<String, dynamic> json) =
      _$EventLogImpl.fromJson;

  @override
  EventLogType get type;
  @override
  DateTime get timestamp;
  @override
  String? get method;
  @override
  String? get url;
  @override
  dynamic get headers;
  @override
  dynamic get body;
  @override
  int? get statusCode;
  @override
  String? get exception;
  @override
  List<String>? get stackTrace;
  @override
  String? get state;
  @override
  String? get from;
  @override
  String? get to;
  @override
  String? get event;
  @override
  String? get current;
  @override
  String? get next;
  @override
  Map<String, dynamic>? get eld;
  @override
  Map<String, dynamic>? get status;
  @override
  String? get effect;
  @override
  Map<String, dynamic>? get currentState;
  @override
  Map<String, dynamic>? get nextState;

  /// Create a copy of EventLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventLogImplCopyWith<_$EventLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
