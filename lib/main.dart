import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:prueba/app.dart';
import 'package:prueba/screens/DashBoard/views/crear_eventos/calendario.dart';
import 'package:prueba/screens/DashBoard/views/theme/theme_provider.dart';
import 'package:prueba/simple_bloc_observer.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:user_repository/user_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final userRepo = FirebaseUserRepo();
  CalendarDataSource dataSource;

  final currentUser = FirebaseAuth.instance.currentUser;
  if (currentUser != null) {
    dataSource = await userRepo.getUserCalendarDataSource();
  } else {
    dataSource = MeetingDataSource([]);
  }

  runApp(
    MultiProvider(
      providers: [
        Provider<FirebaseUserRepo>.value(value: userRepo),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MyApp(userRepo, dataSource),
    ),
  );
}



