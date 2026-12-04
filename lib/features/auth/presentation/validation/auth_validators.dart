abstract final class AuthValidators {
  static String? notEmpty(String? value) {
    if (value == null || value.trim().isEmpty) return 'This field is required.';
    return null;
  }

  static String? email(String? value) {
    final requiredError = notEmpty(value);
    if (requiredError != null) return requiredError;
    final email = value!.trim();
    final isValid = RegExp(
      r"^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$",
    ).hasMatch(email);
    return isValid ? null : 'Enter a valid email address.';
  }

  static String? phone(String? value) {
    final requiredError = notEmpty(value);
    if (requiredError != null) return requiredError;
    final normalized = value!.replaceAll(RegExp(r'[\s()-]'), '');
    return RegExp(r'^\+?[0-9]{7,15}$').hasMatch(normalized)
        ? null
        : 'Enter a valid phone number.';
  }

  static String? password(String? value) {
    final requiredError = notEmpty(value);
    if (requiredError != null) return requiredError;
    if (value!.length < 8) return 'Use at least 8 characters.';
    if (!RegExp(r'[A-Za-z]').hasMatch(value) ||
        !RegExp(r'[0-9]').hasMatch(value)) {
      return 'Include at least one letter and one number.';
    }
    return null;
  }

  static String? matchesPassword(String? value, String password) {
    final requiredError = notEmpty(value);
    if (requiredError != null) return 'Please confirm your password.';
    return value == password ? null : 'Passwords do not match.';
  }
}
