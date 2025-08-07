import 'dart:developer';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rxdart/rxdart.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:user_repository/src/entities/user_entity.dart';
import 'package:user_repository/src/models/meetingDataSource.dart';
import 'package:user_repository/src/models/models.dart';
import 'package:user_repository/src/user_repo.dart';

class FirebaseUserRepo implements UserRepo{
  final FirebaseAuth _firebaseAuth;
  final usersCollection = FirebaseFirestore.instance.collection('users');

  FirebaseUserRepo({
    FirebaseAuth? firebaseAuth,
  }): _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  @override
  // TODO: implement user
  Stream<MyUser?> get user{
    return _firebaseAuth.authStateChanges().flatMap((firebaseUser) async*{
      if(firebaseUser == null){
        yield MyUser.empty;
      }
      else{
        yield await usersCollection
          .doc(firebaseUser.uid)
          .get()
          .then((value)=> MyUser.fromEntity(MyUserEntity.fromDocument(value.data()!)));
      }
    });
  }

  @override
  Future<void> singIn(String email, String password)  async{
    // TODO: implement singIn
    try{
      await _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
    }catch(e){
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<MyUser> singUp(MyUser myUser, String password) async {
    // TODO: implement singUp
    try{
       UserCredential user = await _firebaseAuth.createUserWithEmailAndPassword(
          email: myUser.email, 
          password: password,
        );
        myUser.userId = user.user!.uid;
        return myUser;
    }catch(e){
      log(e.toString());
      rethrow;
    }
  }
  @override
  Future<void> logOut() async {
    // TODO: implement logOut
    await _firebaseAuth.signOut();
  }

  @override
  Future<void> setUserData(MyUser myUser) async{
    // TODO: implement setUserData
    try{
      await usersCollection
        .doc(myUser.userId)
        .set(myUser.toEntity().toDocument());

    }catch(e){
      log(e.toString());
      rethrow;
    }
  }
  @override
  Future<CalendarDataSource> getUserCalendarDataSource() async {
  final currentUser = _firebaseAuth.currentUser;
  if (currentUser == null) {
    return MeetingDataSource([]); // vacío si no hay usuario
  }

  final snapshot = await FirebaseFirestore.instance
      .collection('users')
      .doc(currentUser.uid)
      .collection('events')
      .get();

  final appointments = snapshot.docs.map((doc) {
    final data = doc.data();
    return Appointment(
      startTime: data['start'].toDate(),
      endTime: data['end'].toDate(),
      subject: data['title'] ?? 'Sin título',
      color: const Color(0xFF60A5FA),
    );
  }).toList();

  return MeetingDataSource(appointments);
}
}