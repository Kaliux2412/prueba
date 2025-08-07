import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class CalendarioWidget extends StatelessWidget {
  final CalendarDataSource dataSource;

  const CalendarioWidget({Key? key, required this.dataSource}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SfCalendar(
      view: CalendarView.week,
      dataSource: dataSource,
    );
  }
}