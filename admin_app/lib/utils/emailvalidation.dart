String? isvalidEmail(String email) {
  email = email.trim();

  // empty check
  if (email.isEmpty) {
    return "Email is required";
  }

  // allow only a-z 0-9 and @
  final allow = RegExp(r"^[a-z0-9.@]+$");
  if (!allow.hasMatch(email)) {
    return "only lowercase and numbers,. and @ allowed";
  }

  return null;
}
