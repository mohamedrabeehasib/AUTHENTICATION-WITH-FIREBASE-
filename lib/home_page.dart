import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_authentication/auth/auth_services.dart';
import 'package:firebase_authentication/auth/login_page.dart';
import 'package:firebase_authentication/cores.dart';
import 'package:firebase_authentication/extension/toggle.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'HomePage',
          style: abeezee.copyWith(fontSize: 22, color: pink),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              FirebaseAuth.instance.currentUser!.email.toString(),
              style: abeezee.copyWith(fontSize: 30, color: pink),
            ),
            Gap(50),
            TextButton(
              onPressed: () => {
                AuthServices().logut(),
                context.toggle(true, LoginPage()),
              },
              child: Text(
                'log out',
                style: abeezee.copyWith(fontSize: 30, color: grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
