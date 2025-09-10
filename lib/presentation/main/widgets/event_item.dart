import 'package:event_logger/domain/model/event_log/event_log.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventItem extends StatelessWidget {
  const EventItem(
      {super.key, required this.log, this.previous, this.popup = false});

  final EventLog log;
  final EventLog? previous;
  final bool popup;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          if (previous?.timestamp.day != log.timestamp.day)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                DateFormat('EEEE, d MMMM, yyyy').format(log.timestamp),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          GestureDetector(
            onTap: () {
              if (popup) {
                return Navigator.of(context).pop();
              }
              showDialog(
                  context: context,
                  builder: (ctx) => SingleChildScrollView(
                        child: EventItem(
                          log: log,
                          popup: true,
                        ),
                      ));
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFE8E8E8),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Container(
                    width: 100,
                    decoration: BoxDecoration(
                      color: log.type.color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          log.type.name.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          log.title(popup),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: popup ? 100 : 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (popup) ...[
                          const SizedBox(height: 8),
                          Text(
                            log.subtitle(popup) ?? '',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ]
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    DateFormat('HH:mm:ss').format(log.timestamp),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
