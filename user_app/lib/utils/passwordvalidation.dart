String? isValidPassword(String password) {
  password = password.trim();

  if (password.isEmpty) {
    return "Password is required";
  }

  if (password.length < 8) {
    return "Password must be at least 8 characters";
  }

  final specialChar = RegExp(r'[@#$%&!]');
  if (!specialChar.hasMatch(password)) {
    return "Password must contain at least one special character (@ # \$ % & !)";
  }

  final notAllowed = RegExp(r'[.,;]');
  if (notAllowed.hasMatch(password)) {
    return "Password must not contain , . or ;";
  }

  return null;
}
