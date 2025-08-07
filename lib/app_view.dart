import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:prueba/blocs/bloc/authentication_bloc.dart';
import 'package:prueba/screens/DashBoard/views/DashBoard_Principal.dart';
import 'package:prueba/screens/DashBoard/views/theme/app_themes.dart';
import 'package:prueba/screens/DashBoard/views/theme/theme_provider.dart';
import 'package:prueba/screens/auth/blocs/sign_in_bloc/sign_in_bloc.dart';
import 'package:prueba/screens/auth/views/WelcomeScreen.dart';
import 'package:prueba/screens/home_page.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class MyAppView extends StatelessWidget {
   final CalendarDataSource dataSource; // ✅ Agrega esto

  const MyAppView({Key? key, required this.dataSource}) : super(key: key); 
  

  @override
  Widget build(BuildContext context) {
        return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Uniflow',
          debugShowCheckedModeBanner: false,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light, // Dinámico
          home: BlocBuilder<AuthenticationBloc, AuthenticationState>(
            builder: (context, state) {
              if (state.status == AuthenticationStatus.authenticated) {
                return BlocProvider(
                  create: (context) => SignInBloc(
                    context.read<AuthenticationBloc>().userRepo,
                  ),
                  child: HomePage(dataSource: dataSource),
                );
              } else {
                return const WelcomeScreen();
              }
            },
          ),
        );
      },
    );
    
    // return MaterialApp(
    //   title: 'Uniflow',
    //   debugShowCheckedModeBanner: false,
    //   theme: ThemeData(
    //     colorScheme: ColorScheme.light(
    //       surface: Colors.grey.shade100,
    //       onSurface: Colors.black,
    //       primary: Colors.blue,
    //       onPrimary: Colors.white,
    //     ),
    //   ),
    //   home: BlocBuilder<AuthenticationBloc, AuthenticationState>(
    //     builder: ((context, state) {
    //       if (state.status == AuthenticationStatus.authenticated) {
    //         return BlocProvider(
    //           create: (context) => SignInBloc(
    //             context.read<AuthenticationBloc>().userRepo
    //           ),
    //           child: DashBoardPrincipal(),
    //         );
    //       } else {
    //         return WelcomeScreen();
    //       }
    //     }),
    //   ),
    // );
  }
}
