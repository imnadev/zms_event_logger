// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventLogImpl _$$EventLogImplFromJson(Map<String, dynamic> json) =>
    _$EventLogImpl(
      type: $enumDecode(_$EventLogTypeEnumMap, json['type']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      method: json['method'] as String?,
      url: json['url'] as String?,
      headers: json['headers'],
      body: json['body'],
      statusCode: (json['statusCode'] as num?)?.toInt(),
      exception: json['exception'] as String?,
      stackTrace: (json['stackTrace'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      state: json['state'] as String?,
      from: json['from'] as String?,
      to: json['to'] as String?,
      event: json['event'] as String?,
      current: json['current'] as String?,
      next: json['next'] as String?,
      eld: json['eld'] as Map<String, dynamic>?,
      status: json['status'] as Map<String, dynamic>?,
      effect: json['effect'] as String?,
      currentState: json['currentState'] as Map<String, dynamic>?,
      nextState: json['nextState'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$EventLogImplToJson(_$EventLogImpl instance) =>
    <String, dynamic>{
      'type': _$EventLogTypeEnumMap[instance.type]!,
      'timestamp': instance.timestamp.toIso8601String(),
      'method': instance.method,
      'url': instance.url,
      'headers': instance.headers,
      'body': instance.body,
      'statusCode': instance.statusCode,
      'exception': instance.exception,
      'stackTrace': instance.stackTrace,
      'state': instance.state,
      'from': instance.from,
      'to': instance.to,
      'event': instance.event,
      'current': instance.current,
      'next': instance.next,
      'eld': instance.eld,
      'status': instance.status,
      'effect': instance.effect,
      'currentState': instance.currentState,
      'nextState': instance.nextState,
    };

const _$EventLogTypeEnumMap = {
  EventLogType.request: 'request',
  EventLogType.response: 'response',
  EventLogType.error: 'error',
  EventLogType.navigation: 'navigation',
  EventLogType.exception: 'exception',
  EventLogType.bloc: 'bloc',
  EventLogType.periodic: 'periodic',
  EventLogType.state: 'state',
  EventLogType.effect: 'effect',
};
