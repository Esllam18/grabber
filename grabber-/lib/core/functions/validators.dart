class Validators {
  /// ✅ Validate Name (First / Last)
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name cannot be empty';
    } else if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  /// ✅ Validate Email
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email cannot be empty';
    } else if (!RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$',
    ).hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  /// ✅ Validate Password (Upper + Lower + Number + Length >= 6)
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters';
    } else if (!RegExp(r'^(?=.*[A-Z])(?=.*[0-9])(?=.*[a-z])').hasMatch(value)) {
      return 'Password must contain upper, lower, and a number';
    }
    return null;
  }

  /// ✅ Validate Phone Number (10 digits+)
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number cannot be empty';
    } else if (!RegExp(r'^[0-9]{10,}$').hasMatch(value)) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  /// ✅ Validate Address
  static String? validateAddress(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Address cannot be empty';
    } else if (value.length < 5) {
      return 'Address must be at least 5 characters';
    }
    return null;
  }

  /// ✅ Generic Non-empty Validator
  static String? validateRequired(String? value, {String fieldName = "Field"}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName cannot be empty';
    }
    return null;
  }
}
