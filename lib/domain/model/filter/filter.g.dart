// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FilterImpl _$$FilterImplFromJson(Map<String, dynamic> json) => _$FilterImpl(
      types: (json['types'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$EventLogTypeEnumMap, e))
              .toSet() ??
          const {...EventLogType.values},
      sort: $enumDecodeNullable(_$SortEnumMap, json['sort']) ?? Sort.newest,
      host: $enumDecodeNullable(_$HostEnumMap, json['host']) ?? Host.test,
      start: json['start'] == null
          ? null
          : DateTime.parse(json['start'] as String),
      end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
      username: json['username'] as String?,
      password: json['password'] as String?,
      driverId: json['driverId'] as String?,
      search: json['search'] as String?,
      days: (json['days'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$$FilterImplToJson(_$FilterImpl instance) =>
    <String, dynamic>{
      'types': instance.types.map((e) => _$EventLogTypeEnumMap[e]!).toList(),
      'sort': _$SortEnumMap[instance.sort]!,
      'host': _$HostEnumMap[instance.host]!,
      'start': instance.start?.toIso8601String(),
      'end': instance.end?.toIso8601String(),
      'username': instance.username,
      'password': instance.password,
      'driverId': instance.driverId,
      'search': instance.search,
      'days': instance.days,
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

const _$SortEnumMap = {
  Sort.newest: 'newest',
  Sort.oldest: 'oldest',
};

const _$HostEnumMap = {
  Host.test: 'test',
  Host.production: 'production',
  Host.test1: 'test1',
  Host.production1: 'production1',
};
