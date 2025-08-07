import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba/app_view.dart';
import 'package:prueba/blocs/bloc/authentication_bloc.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';


import 'package:user_repository/user_repository.dart';

class MyApp extends StatelessWidget {
  final CalendarDataSource dataSource; // ✅ Agrega esto

  final UserRepo userRepo;
  const MyApp(this.userRepo, this.dataSource, {super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AuthenticationBloc>(
      create: (context) => AuthenticationBloc(
        userRepo: userRepo
    ),
    child:  MyAppView(dataSource: dataSource),
    );
  }
}