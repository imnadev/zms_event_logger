import 'dart:async';

import 'package:easy_debounce/easy_debounce.dart';
import 'package:event_logger/domain/model/event_log/event_log.dart';
import 'package:event_logger/domain/model/filter/filter.dart';
import 'package:event_logger/domain/repo/logger_repo.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:management/management.dart';

import 'main_management.dart';

@injectable
class MainManager extends Manager<MainState, MainEffect> {
  MainManager(this._repo) : super(const MainState()) {
    _getFilter();
    _subscribeToFilterChanges();
  }

  final LoggerRepo _repo;

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final driverIdController = TextEditingController();
  final searchController = TextEditingController();
  final daysController = TextEditingController();

  void setSearch(String search) {
    emit(state.copyWith(
      filter: state.filter.copyWith(
        search: search.isEmpty ? null : search,
      ),
    ));
  }

  void toggleType(EventLogType type) {
    final types = {...state.filter.types};
    if (types.contains(type)) {
      types.remove(type);
    } else {
      types.add(type);
    }
    final filter = state.filter.copyWith(types: types);
    emit(state.copyWith(filter: filter));
  }

  void selectSort(Sort sort) {
    emit(state.copyWith(filter: state.filter.copyWith(sort: sort)));
  }

  void setRange(DateTime start, DateTime? end) {
    emit(state.copyWith(filter: state.filter.copyWith(start: start, end: end)));
  }

  void selectHost(Host host) {
    emit(state.copyWith(filter: state.filter.copyWith(host: host)));
  }

  Future<void> getLogs() async {
    final filter = state.filter.copyWith(
      username: usernameController.text,
      password: passwordController.text,
      driverId: driverIdController.text,
      days: int.parse(daysController.text),
    );
    await _repo.logs(filter).handle(
          onStart: () => emit(state.copyWith(loading: true)),
          onData: (logs) => emit(
            state.copyWith(logs: logs, filtered: state.filter.apply(logs)),
          ),
          onDone: () => emit(state.copyWith(loading: false)),
        );
  }

  Future<void> _getFilter() async {
    final filter = await _repo.getFilter();
    emit(state.copyWith(filter: filter));
    usernameController.text = filter.username ?? '';
    passwordController.text = filter.password ?? '';
    driverIdController.text = filter.driverId ?? '';
    daysController.text = filter.days.toString();
  }

  StreamSubscription? _onFilterChanged;

  void _subscribeToFilterChanges() {
    final stream = stateSubject.map((e) => e.filter).distinct();
    _onFilterChanged = stream.listen((filter) {
      EasyDebounce.debounce('filter', const Duration(seconds: 1), () {
        emit(state.copyWith(filtered: filter.apply(state.logs)));
      });
    });
  }

  @override
  Future<void> close() {
    usernameController.dispose();
    passwordController.dispose();
    driverIdController.dispose();
    _onFilterChanged?.cancel();
    return super.close();
  }
}
