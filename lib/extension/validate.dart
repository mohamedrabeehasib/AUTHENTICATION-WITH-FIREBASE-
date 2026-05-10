// email validator
extension EmailValidator on String {
  bool isValidEmail() => RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  ).hasMatch(this);
}

//  passwprd validator
extension PasswordValidator on String {
  bool isValidPassword() => RegExp(
        r'^(?=.*?[a-z])(?=.*?[0-9]).{8,}$',
      ).hasMatch(this);
}
