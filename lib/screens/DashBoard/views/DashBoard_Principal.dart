import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:prueba/screens/DashBoard/views/crear_eventos/calendario.dart';
import 'package:prueba/screens/DashBoard/views/crear_eventos/calendario_widget.dart';
import 'package:prueba/screens/DashBoard/views/theme/theme_provider.dart';
import 'package:prueba/screens/auth/blocs/sign_in_bloc/sign_in_bloc.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:user_repository/user_repository.dart';

class DashBoardPrincipal extends StatefulWidget {
  final CalendarDataSource dataSource;

  const DashBoardPrincipal({Key? key, required this.dataSource}) : super (key: key);

  @override
  State<DashBoardPrincipal> createState() => _DashBoardPrincipalState();

}

class _DashBoardPrincipalState extends State<DashBoardPrincipal>{
  void _mostrarFormularioAgregarEvento() {
  String titulo = '';
  DateTime inicio = DateTime.now();
  DateTime fin = inicio.add(const Duration(hours: 1));
  File? imagenSeleccionada;
  File? audioSeleccionado;

  showDialog(
    context: context,
    builder: (_) => StatefulBuilder(
      builder: (context, setState) {
        return AlertDialog(
          title: const Text('Nuevo evento'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Título del evento'),
                  onChanged: (value) => titulo = value,
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  icon: const Icon(Icons.calendar_today),
                  label: const Text('Seleccionar fecha'),
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: inicio,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (date != null) {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.fromDateTime(inicio),
                      );
                      if (time != null) {
                        setState(() {
                          inicio = DateTime(date.year, date.month, date.day, time.hour, time.minute);
                          fin = inicio.add(const Duration(hours: 1));
                        });
                      }
                    }
                  },
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  icon: const Icon(Icons.image),
                  label: const Text('Subir imagen'),
                  onPressed: () async {
                    final picker = ImagePicker();
                    final picked = await picker.pickImage(source: ImageSource.gallery);
                    if (picked != null) {
                      setState(() {
                        imagenSeleccionada = File(picked.path);
                      });
                    }
                  },
                ),
                if (imagenSeleccionada != null)
                  Text('📷 Imagen seleccionada', style: TextStyle(fontSize: 12)),

                const SizedBox(height: 10),
                ElevatedButton.icon(
                  icon: const Icon(Icons.audiotrack),
                  label: const Text('Subir audio'),
                  onPressed: () async {
                    final result = await FilePicker.platform.pickFiles(type: FileType.audio);
                    if (result != null) {
                      setState(() {
                        audioSeleccionado = File(result.files.single.path!);
                      });
                    }
                  },
                ),
                if (audioSeleccionado != null)
                  Text('🎵 Audio seleccionado', style: TextStyle(fontSize: 12)),

                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    final uid = FirebaseAuth.instance.currentUser?.uid;
                    if (uid == null || titulo.isEmpty) return;

                    // Subir archivos si existen
                    String? imagenUrl;
                    String? audioUrl;

                    final storage = FirebaseStorage.instance;

                    if (imagenSeleccionada != null) {
                      final ref = storage.ref().child('eventos/$uid/imagenes/${DateTime.now().millisecondsSinceEpoch}.jpg');
                      await ref.putFile(imagenSeleccionada!);
                      imagenUrl = await ref.getDownloadURL();
                    }

                    if (audioSeleccionado != null) {
                      final ref = storage.ref().child('eventos/$uid/audios/${DateTime.now().millisecondsSinceEpoch}.mp3');
                      await ref.putFile(audioSeleccionado!);
                      audioUrl = await ref.getDownloadURL();
                    }

                    // Guardar en Firestore
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(uid)
                        .collection('events')
                        .add({
                      'title': titulo,
                      'start': inicio,
                      'end': fin,
                      'imageUrl': imagenUrl,
                      'audioUrl': audioUrl,
                    });

                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Evento guardado correctamente')),
                    );
                  },
                  child: const Text('Guardar evento'),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

  @override
  Widget build(BuildContext context) {
     // Obtén el provider
    return  Scaffold(
      appBar: AppBar(
        
        title: Row(
          
          children: [
            Image.asset(Provider.of<ThemeProvider>(context).isDarkMode 
              ? 'assets/logo_dark.png': 'assets/logo_app.png',
              scale: 12,
            ),
            const SizedBox(width: 8,),
            Text(
              "LockIn",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 30,
                fontFamily: 'Averia',
                
              ),
            )
          ],
        ),
        actions: [
          
          IconButton(
            onPressed: (){
              final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
              themeProvider.toggleTheme(); // Esto debe disparar notifyListeners()//Aqui iria el boton que se encarga de cambiar a modo oscuro
            },
            icon: Icon(Provider.of<ThemeProvider>(context).isDarkMode 
                  ? CupertinoIcons.eye_fill
                  : CupertinoIcons.eye),
                  
          ),
          IconButton(
            onPressed: (){
              context.read<SignInBloc>().add(SignOutRequired());
            },
            icon: Icon(CupertinoIcons.arrow_right_to_line)
          )
        ]
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text('Bienvenido '),
            const SizedBox(height: 10,),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  
                ),
                itemCount: 2,
                itemBuilder:(context, int i) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade400,
                          blurRadius: 5,
                          offset: Offset(3, 3)
                        )
                      ]
                    ),
                    child: SfCalendar(
                      view: CalendarView.week,
                      dataSource: widget.dataSource,
                    ),
                  );
                },
              ),
            )
          ],
        )
        
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarFormularioAgregarEvento,
        child: const Icon(Icons.add),
      ),
    );
  }
}




