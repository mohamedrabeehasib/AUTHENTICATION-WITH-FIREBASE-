import 'package:firebase_authentication/auth/register_page.dart';
import 'package:firebase_authentication/auth/auth_services.dart';
import 'package:firebase_authentication/cores.dart';
import 'package:firebase_authentication/extension/toggle.dart';
import 'package:firebase_authentication/home_page.dart';
import 'package:firebase_authentication/widgets/fav_button.dart';
import 'package:firebase_authentication/widgets/fav_field.dart';
import 'package:firebase_authentication/widgets/fav_text_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _key = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscure = true;
  AuthServices services = AuthServices();

  // login
  void login() async {
    try {
      await services.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      context.toggle(true, HomePage());
    } catch (e) {
      openDialog(context, e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _key,
          child: Center(
            child: Column(
              children: [
                Spacer(),
                Image.asset(lock, height: 130, color: pink),
                Gap(20),
                Text(
                  'nice to see you again',
                  textAlign: TextAlign.center,
                  style: abeezee.copyWith(fontSize: 22, color: pink),
                ),
                Gap(20),

                // email
                FavField(
                  hint: 'email',
                  prefix: user,
                  controller: emailController,
                ),
                Gap(10),

                // password
                FavField(
                  hint: 'password',
                  prefix: lock,
                  controller: passwordController,
                  obscure: obscure,
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => obscure = !obscure),
                    icon: obscure
                        ? Image.asset(eye, height: 21)
                        : Image.asset(hidden, height: 21),
                  ),
                ),
                Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: FavTextButton(pressed: () {}, text: 'forget password'),
                ),
                Gap(20),

                // login
                FavButton(
                  tapped: () => _key.currentState!.validate() ? login() : null,
                  text: 'Login',
                ),
                Spacer(),
                FavTextButton(
                  pressed: () => context.toggle(true, RegisterPage()),
                  text: 'Not a member register now',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
