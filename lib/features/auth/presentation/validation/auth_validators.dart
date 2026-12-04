abstract final class AuthValidators {
  static String? notEmpty(
    String? value, [
    String message = 'This field is required.',
  ]) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  /// Validator that shows a message specific to one field.
  static String? Function(String?) requiredField(String message) =>
      (value) => notEmpty(value, message);

  static String? email(String? value) {
    final requiredError = notEmpty(value, 'Please enter your email address.');
    if (requiredError != null) return requiredError;
    final email = value!.trim();
    final isValid = RegExp(
      r"^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$",
    ).hasMatch(email);
    return isValid ? null : 'Enter a valid email address.';
  }

  static String? phone(String? value) {
    final requiredError = notEmpty(value, 'Please enter your phone number.');
    if (requiredError != null) return requiredError;
    final normalized = value!.replaceAll(RegExp(r'[\s()-]'), '');
    return RegExp(r'^\+?[0-9]{7,15}$').hasMatch(normalized)
        ? null
        : 'Enter a valid phone number.';
  }

  static String? password(String? value) {
    final requiredError = notEmpty(value, 'Please enter a password.');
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
