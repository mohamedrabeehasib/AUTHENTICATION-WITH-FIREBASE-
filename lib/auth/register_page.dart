import 'package:firebase_authentication/auth/login_page.dart';
import 'package:firebase_authentication/auth/auth_services.dart';
import 'package:firebase_authentication/cores.dart';
import 'package:firebase_authentication/extension/toggle.dart';
import 'package:firebase_authentication/extension/validate.dart';
import 'package:firebase_authentication/home_page.dart';
import 'package:firebase_authentication/widgets/fav_button.dart';
import 'package:firebase_authentication/widgets/fav_field.dart';
import 'package:firebase_authentication/widgets/fav_text_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _key = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscure = true;
  AuthServices services = AuthServices();

  // register
  void register() async {
    try {
      await services.register(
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
                Image.asset(user, height: 130, color: pink),
                Gap(20),
                Text(
                  'Let\'s create an account for you',
                  textAlign: TextAlign.center,
                  style: abeezee.copyWith(fontSize: 22, color: pink),
                ),
                Gap(20),

                // username
                FavField(
                  hint: 'username',
                  prefix: user,
                  controller: usernameController,
                  validator: (input) =>
                      input!.isNotEmpty ? null : 'check username',
                ),
                Gap(10),

                // email
                FavField(
                  hint: 'email',
                  prefix: user,
                  controller: emailController,
                  validator: (input) =>
                      input!.isValidEmail() ? null : 'check email',
                ),
                Gap(10),

                // password
                FavField(
                  hint: 'password',
                  prefix: lock,
                  controller: passwordController,
                  obscure: obscure,
                  validator: (input) =>
                      input!.isValidPassword() ? null : 'check password',
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => obscure = !obscure),
                    icon: obscure
                        ? Image.asset(eye, height: 21)
                        : Image.asset(hidden, height: 21),
                  ),
                ),
                Gap(10),

                // confirm password
                FavField(
                  hint: 'confirm password',
                  prefix: lock,
                  validator: (input) => input == passwordController.text
                      ? null
                      : 'must be same password',
                ),
                Gap(20),

                // register
                FavButton(
                  tapped: () =>
                      _key.currentState!.validate() ? register() : null,
                  text: 'Register',
                ),
                Spacer(),
                FavTextButton(
                  pressed: () => context.toggle(false, LoginPage()),
                  text: 'Already have account login',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
