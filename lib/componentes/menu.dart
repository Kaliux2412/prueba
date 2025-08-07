import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

//CONFIGURACIÓN DE DISEÑO DE BOTONES DE LA PARTE INFERIOR


// ignore: must_be_immutable
class NavBarBotones extends StatelessWidget {
  void Function(int)? onTabChange ;
  NavBarBotones({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 158, 188, 211),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal:15, vertical:20),
        child: GNav(
          gap: 8,

          backgroundColor: const Color.fromARGB(255, 161, 193, 200),
          color: Colors.black54,
          activeColor: Colors.black54,
          tabBackgroundColor: const Color.fromARGB(255, 194, 214, 224),
          padding: const EdgeInsets.all(12),
          tabBorderRadius: 16,
          onTabChange:  (value) => onTabChange!(value),
          tabs:const [
            GButton(
              icon: Icons.calendar_month_outlined,
              text: "Calendar",
            
            ),
            GButton(
              icon: Icons.note_alt_outlined,
              text: 'Notes',
            ),
            GButton(
              icon: Icons.school_outlined,
              text: 'Focus',
            ),
            // GButton(
            //   icon: Icons.note_alt_outlined,
            //   text: 'Registrar',
              
            // ),
            GButton(
              icon: Icons.account_circle_outlined,
              text: 'Account',
              
            ),
        ],
        ),
      ),
    );
  }
}