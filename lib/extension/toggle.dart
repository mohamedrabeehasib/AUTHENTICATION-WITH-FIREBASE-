import 'package:flutter/material.dart';

extension Nav on BuildContext {
  void toggle(bool finished, page) => finished
      ? Navigator.pushReplacement(
          this,
          MaterialPageRoute(builder: (context) => page),
        )
      : Navigator.of(this).push(MaterialPageRoute(builder: (context) => page));
}
