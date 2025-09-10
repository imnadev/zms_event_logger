import 'package:event_logger/common/extensions/list_extensions.dart';
import 'package:event_logger/common/extensions/string_extensions.dart';
import 'package:event_logger/common/widgets/non_dismissing_popup_menu_item.dart';
import 'package:event_logger/domain/model/event_log/event_log.dart';
import 'package:event_logger/domain/model/filter/filter.dart';
import 'package:event_logger/presentation/main/widgets/event_item.dart';
import 'package:event_logger/presentation/main/widgets/number_text_field.dart';
import 'package:event_logger/presentation/main/widgets/rotator.dart';
import 'package:flutter/material.dart';
import 'package:jk_fast_listview/jk_fast_listview.dart';
import 'package:management/management.dart';

import 'management/main_management.dart';
import 'management/main_manager.dart';

class MainPage extends Managed<MainManager, MainState, MainEffect> {
  const MainPage({super.key});

  @override
  Widget builder(context, manager, state) {
    return Scaffold(
      appBar: AppBar(
        elevation: 4,
        toolbarHeight: 64,
        actions: [
          const SizedBox(width: 24),
          PopupMenuButton(
            icon: const Icon(Icons.computer),
            itemBuilder: (context) => Host.values
                .map(
                  (e) => PopupMenuItem(
                    onTap: () => manager.selectHost(e),
                    child: Row(
                      children: [
                        Radio(
                          value: e,
                          groupValue: state.filter.host,
                          onChanged: (value) => manager.selectHost(e),
                        ),
                        Text(e.name.capitalized()),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 150,
            child: TextField(
              controller: manager.usernameController,
              decoration: InputDecoration(
                hintText: 'Username',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 150,
            child: TextField(
              controller: manager.passwordController,
              decoration: InputDecoration(
                hintText: 'Password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: TextField(
              controller: manager.searchController,
              onChanged: manager.setSearch,
              decoration: InputDecoration(
                hintText: 'Search',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 120,
            child: TextField(
              controller: manager.driverIdController,
              decoration: InputDecoration(
                hintText: 'Driver ID',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 75,
            child: NumberTextField(
              controller: manager.daysController,
              min: 1,
              max: 4,
            ),
          ),
          const SizedBox(width: 16),
          PopupMenuButton(
            icon: const Icon(Icons.sort_sharp),
            itemBuilder: (context) => Sort.values
                .map(
                  (e) => PopupMenuItem(
                    onTap: () => manager.selectSort(e),
                    child: Row(
                      children: [
                        Radio(
                          value: e,
                          groupValue: state.filter.sort,
                          onChanged: (value) => manager.selectSort(e),
                        ),
                        Text(e.name.capitalized()),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(width: 16),
          PopupMenuButton(
            icon: const Icon(Icons.filter_list_sharp),
            itemBuilder: (BuildContext context) => EventLogType.values
                .map(
                  (e) => NonDismissingPopupMenuItem(
                    onTap: () => manager.toggleType(e),
                    child: StreamBuilder(
                      stream: manager.stateSubject,
                      initialData: manager.state,
                      builder: (context, state) {
                        return Row(
                          children: [
                            Checkbox(
                              value: state.data!.filter.types.contains(e),
                              onChanged: (value) => manager.toggleType(e),
                            ),
                            Text(e.name.capitalized()),
                          ],
                        );
                      },
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: Rotator(
              loading: state.loading,
              child: const Icon(Icons.sync_sharp),
            ),
            onPressed: () => manager.getLogs(),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: JkFastListView(
        itemBuilder: (_, index) => EventItem(
          log: state.filtered[index],
          previous: state.filtered.getOrNull(index - 1),
        ),
        itemCount: state.filtered.length,
      ),
    );
  }
}
