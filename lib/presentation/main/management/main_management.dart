import 'package:event_logger/domain/model/event_log/event_log.dart';
import 'package:event_logger/domain/model/filter/filter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'main_management.freezed.dart';

@freezed
class MainState with _$MainState {
  const factory MainState({
    @Default(Filter()) Filter filter,
    @Default(false) bool loading,
    @Default([]) List<EventLog> logs,
    @Default([]) List<EventLog> filtered,
  }) = _MainState;
}

@freezed
class MainEffect with _$MainEffect {
  const factory MainEffect() = _MainEffect;
}
