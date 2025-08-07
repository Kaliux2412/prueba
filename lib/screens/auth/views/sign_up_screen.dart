import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:prueba/componentes/my_TextField.dart';
import 'package:prueba/screens/auth/blocs/sign_up_bloc/sign_up_bloc.dart';
import 'package:user_repository/user_repository.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>{
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final _formKey =  GlobalKey<FormState>();
  IconData iconPassword = CupertinoIcons.eye_fill;
  bool obscurePassword = true;
  bool signUpRequired = false;
  bool containsUpperCase = false;
  bool containsLowerCase = false;
  bool containsSpecialChar = false;
  bool contains8Lengh = false;

  @override
  Widget build(BuildContext context){
    return BlocListener<SignUpBloc, SignUpState>(
      listener: (context, state){
        if(state is SignUpSuccess){
          setState(() {
            signUpRequired = false;
          });
        }else if(state is SignUpFailure){
          return;
        }else if(state is SignUpProcess){
          setState(() {
            signUpRequired = true;
          });
        }
      },
      child: Form(
        key: _formKey,
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20,),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: MyTextField(
                  controller: emailController,
                  hintText: "Email",
                  obscureText: false,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(CupertinoIcons.mail_solid),
                  validator: (val){
                    if(val!.isEmpty){
                      return "Porfavor llena este campo";
                    }else if (!RegExp(r'^[\w-\.]+@([\w-]+.)+[\w-]{2,4}$').hasMatch(val)){
                      return 'Porfavor ingresa un email valido';
                    }
                    return null;
                }
                ),
              ),
              const SizedBox(height: 10,),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: MyTextField(
                  controller: passwordController,
                  hintText: "Contraseña",
                  obscureText: obscurePassword,
                  keyboardType: TextInputType.visiblePassword,
                  prefixIcon: const Icon(CupertinoIcons.lock_fill),
                  onChanged: (val){
                    if(val!.contains(RegExp(r'[A-Z]'))){
                      setState(() {
                        containsUpperCase = true;
                      });
                    }else{
                      setState(() {
                        containsUpperCase = false;
                      });
                    }
                    if(val.contains(RegExp(r'[a-z]'))){
                      containsLowerCase = true;
                    }else{
                      containsLowerCase = false;
                    }
                    // ignore: valid_regexps
                    if(val.contains(RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*()\-_=+{};:,<.>]).{8,}$'))){
                      setState(() {
                        containsSpecialChar = true;
                      });
                    }else{
                      containsSpecialChar = false;
                    }
                    if(val.length >=8){
                      setState(() {
                        contains8Lengh = true;
                      });
                    }else{
                      contains8Lengh = false;
                    }
                    return null;
                  },
                  suffixIcon: IconButton(
                  onPressed: (){
                    setState(() {
                      obscurePassword = !obscurePassword;
                      if(obscurePassword){
                        iconPassword = CupertinoIcons.eye_fill;
                      }else{
                        iconPassword = CupertinoIcons.eye_slash_fill;
                      }
                    });
                  },
                   icon: Icon(iconPassword),
                  ),
                  validator: (val){
                    if(val!.isEmpty){
                      return "Porfavor llena este campo";
                    // ignore: valid_regexps
                    }else if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#$%^&*()\-_=+[\]{}|;:",.<>/?]).{8,}$').hasMatch(val)){
                      return 'Porfavor ingresa una contraseña valida';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "- Uppercase",
                        style: TextStyle(
                          color: containsUpperCase
                          ? Colors.green
                          : Theme.of(context).colorScheme.onSurface
                        ),
                      ),
                      Text(
                        "- lowercase",
                        style: TextStyle(
                          color: containsLowerCase
                          ? Colors.green
                          : Theme.of(context).colorScheme.onSurface
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "- special Character",
                        style: TextStyle(
                          color: containsSpecialChar
                          ? Colors.green
                          : Theme.of(context).colorScheme.onSurface
                        ),
                      ),
                      Text(
                        "- minimum character",
                        style: TextStyle(
                          color: contains8Lengh
                          ? Colors.green
                          : Theme.of(context).colorScheme.onSurface
                        ),
                      )
                    ],
                  )
                ],

              ),
              const SizedBox(height: 10,),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: MyTextField(
                  controller: nameController,
                  hintText: "Nombre",
                  obscureText: false,
                  keyboardType: TextInputType.name,
                  prefixIcon: const Icon(CupertinoIcons.person_fill),
                  validator: (val){
                    if(val!.isEmpty){
                      return "Porfavor llena este campo";
                    }else if(val.length > 30){
                      return "El Nombre es muy largo";
                    }
                    return null;
                  }
                ),
              ),
              const SizedBox(height: 10,),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: MyTextField(
                  controller: ageController,
                  hintText: "Edad",
                  obscureText: false,
                  keyboardType: TextInputType.name,
                  prefixIcon: const Icon(CupertinoIcons.checkmark_shield_fill),
                  validator: (val){
                    if(val!.isEmpty){
                      return "Porfavor llena este campo";
                    }else if(val.length > 130){
                      return "Edad muy poco probable";
                    }
                    return null;
                  }
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02,),
              !signUpRequired
                ?SizedBox(
                  width: MediaQuery.of(context).size.width*0.5,
                  child: TextButton(
                    onPressed: (){
                      if(_formKey.currentState!.validate()){
                        MyUser myUser = MyUser.empty;
                        myUser.email = emailController.text;
                        myUser.name = nameController.text;
                        setState(() {
                          context.read<SignUpBloc>().add(
                            SignUpRequired(myUser, passwordController.text)
                          );
                        });
                      }
                    },
                    style: TextButton.styleFrom(
                      elevation: 3.0,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(60)
                      )
                    ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                    child: Text(
                      "Sign Up",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600
                      )
                      ),
                    ),
                  ),
                )
              : const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
      );
  }
}