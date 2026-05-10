import 'package:firebase_authentication/cores.dart';
import 'package:flutter/material.dart';


class FavTextButton extends StatelessWidget {
  const FavTextButton({super.key, required this.pressed, required this.text});
  final void Function() pressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: pressed,
      child: Text(text, style: abeezee.copyWith(color: pink)),
    );
  }
}
