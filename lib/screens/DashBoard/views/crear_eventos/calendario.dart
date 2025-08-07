import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prueba/screens/DashBoard/views/crear_eventos/eventos.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class CalendarioScreen extends StatefulWidget {
  const CalendarioScreen({Key? key}) : super(key: key);

  @override
  State<CalendarioScreen> createState() => _CalendarioScreenState();
}

class _CalendarioScreenState extends State<CalendarioScreen> {
  List<Appointment> _citas = [];

  @override
  void initState() {
    super.initState();
    cargarEventos();
  }

  Future<void> cargarEventos() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final eventos = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('events')
        .get();

    final lista = eventos.docs.map((doc) {
      final e = Evento.fromMap(doc.data(), doc.id);
      return e.toAppointment();
    }).toList();

    setState(() {
      _citas = lista;
    });
  }

  Future<void> agregarEvento(String titulo, DateTime inicio, DateTime fin) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('events')
        .add({
      'title': titulo,
      'start': inicio,
      'end': fin,
    });

    await cargarEventos(); // refrescar
  }

  void mostrarDialogoCrearEvento() {
    String titulo = '';
    DateTime inicio = DateTime.now();
    DateTime fin = inicio.add(const Duration(hours: 1));

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nuevo evento'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Título'),
              onChanged: (value) => titulo = value,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              child: const Text('Guardar'),
              onPressed: () {
                agregarEvento(titulo, inicio, fin);
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Calendario')),
      body: SfCalendar(
        view: CalendarView.week,
        dataSource: MeetingDataSource(_citas),
        todayHighlightColor: Colors.green,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: mostrarDialogoCrearEvento,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class MeetingDataSource extends CalendarDataSource {
  MeetingDataSource(List<Appointment> source) {
    appointments = source;
  }
}
