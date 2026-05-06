String? emailValidator(emailInput) {
  RegExp regexEmail = RegExp(r'^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$');

  if (emailInput != null ) {
    if (!regexEmail.hasMatch(emailInput)) {
      return "The email pattern is incorrect";
    } else {
      return null;
    }
  } else {
    return "Email should not be empty";
  }
}

String? passwordValidator(passwordInput) {
  RegExp regexEmail = RegExp(r'^(?=.*\d)(?=.*[a-z])(?=.*[A-Z]).{6,20}$');
  if (passwordInput != null) {
    if (!regexEmail.hasMatch(passwordInput)) {
      return "The password pattern is incorrect";
    } else {
      return null;
    }
  } else {
    return "Password should not be empty";
  }
}
