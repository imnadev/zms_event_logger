import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_log.freezed.dart';
part 'event_log.g.dart';

@freezed
class EventLog with _$EventLog {
  const EventLog._();

  const factory EventLog({
    required EventLogType type,
    required DateTime timestamp,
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
    Map<String, dynamic>? nextState,
  }) = _EventLog;

  factory EventLog.fromJson(Map<String, dynamic> json) =>
      _$EventLogFromJson(json);

  String title([bool format = false]) {
    var encoder = const JsonEncoder.withIndent("  ");
    switch (type) {
      case EventLogType.request:
        return '$method $url';
      case EventLogType.response:
        return '$method $url | Status: $statusCode';
      case EventLogType.error:
        return '$method $url | Status: $statusCode';
      case EventLogType.navigation:
        return '$state $from -> $to';
      case EventLogType.exception:
        return '$exception';
      case EventLogType.bloc:
        return '$event';
      case EventLogType.periodic:
        final title = eld ?? status;
        if (format) return encoder.convert(title);
        return title.toString();
      case EventLogType.state:
        if (format) return from ?? '';
        return '$from: $nextState';
      case EventLogType.effect:
        return '$from: $effect';
    }
  }

  String? subtitle([bool format = false]) {
    var encoder = const JsonEncoder.withIndent("  ");
    switch (type) {
      case EventLogType.request:
        return 'Body:\n${encoder.convert(body)}\n\n Headers:\n${encoder.convert(headers)}';
      case EventLogType.response:
        if (format && body is Map) return encoder.convert(body);
        return body.toString();
      case EventLogType.error:
        return body.toString();
      case EventLogType.navigation:
        return null;
      case EventLogType.exception:
        return stackTrace?.join('\n');
      case EventLogType.bloc:
        return state;
      case EventLogType.periodic:
        if (eld == null) return null;
        return encoder.convert(status);
      case EventLogType.state:
        return encoder.convert(nextState);
      case EventLogType.effect:
        return null;
    }
  }
}

enum EventLogType {
  request,
  response,
  error,
  navigation,
  exception,
  bloc,
  periodic,
  state,
  effect;

  Color get color {
    switch (this) {
      case EventLogType.request:
        return Colors.teal;
      case EventLogType.response:
        return Colors.green;
      case EventLogType.error:
        return Colors.red;
      case EventLogType.navigation:
        return Colors.blue;
      case EventLogType.exception:
        return Colors.red;
      case EventLogType.bloc:
        return Colors.grey;
      case EventLogType.periodic:
        return Colors.purple;
      case EventLogType.state:
        return Colors.orange;
      case EventLogType.effect:
        return Colors.orange;
    }
  }
}
