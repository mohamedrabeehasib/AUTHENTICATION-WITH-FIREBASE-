import 'package:firebase_authentication/cores.dart';
import 'package:flutter/material.dart';

class FavButton extends StatelessWidget {
  const FavButton({super.key, required this.text, this.tapped});
  final String text;
  final void Function()? tapped;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: tapped,
      child: Container(
        padding: EdgeInsets.all(10),
        width: double.infinity,
        decoration: BoxDecoration(
          color: light,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            text,
            style: abeezee.copyWith(
              fontSize: 21,
              color: dark,
              fontWeight: bold,
            ),
          ),
        ),
      ),
    );
  }
}
