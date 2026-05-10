import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Colors
final bgColor = Colors.grey[300];
const light = Colors.white;
const dark = Colors.black;
const pink = Colors.pinkAccent;
const grey = Colors.grey;

// TextStyle
final abeezee = GoogleFonts.aBeeZee();
const bold = FontWeight.bold;

// Assets
const user = 'assets/user.png';
const lock = 'assets/lock.png';
const eye = 'assets/eye.png';
const logout = 'assets/logout.png';
const hidden = 'assets/hidden.png';

// open dialog
void openDialog(BuildContext context, String message) => showDialog(
  context: context,
  builder: (context) => AlertDialog(
    elevation: 0,
    content: Text(message, style: abeezee.copyWith(fontSize: 16, color: pink)),
  ),
);
