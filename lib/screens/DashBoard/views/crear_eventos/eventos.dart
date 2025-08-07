import 'dart:ui';

import 'package:syncfusion_flutter_calendar/calendar.dart';

class Evento {
  final String title;
  final DateTime start;
  final DateTime end;
  final String id;

  Evento({
    required this.title,
    required this.start,
    required this.end,
    required this.id,
  });

  factory Evento.fromMap(Map<String, dynamic> data, String id) {
    return Evento(
      title: data['title'],
      start: data['start'].toDate(),
      end: data['end'].toDate(),
      id: id,
    );
  }

  Appointment toAppointment() {
    return Appointment(
      startTime: start,
      endTime: end,
      subject: title,
      color: const Color(0xFF60A5FA), // azul lavanda pastel
    );
  }
}