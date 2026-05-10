import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_authentication/auth/auth_services.dart';
import 'package:firebase_authentication/auth/login_page.dart';
import 'package:firebase_authentication/home_page.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  AuthGate({super.key});
  final AuthServices services = AuthServices();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.userChanges(),
      builder: (context, snapshot) =>
          snapshot.hasData ? HomePage() : LoginPage(),
    );
  }
}
