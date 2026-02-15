class Validators {
  // Email validator
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    // Basic email regex pattern
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }

    return null;
  }

  // Password validator
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  // Required field validator
  static String? Function(String?) required(String fieldName) {
    return (String? value) {
      if (value == null || value.trim().isEmpty) {
        return '$fieldName is required';
      }
      return null;
    };
  }

  // Min length validator
  static String? Function(String?) minLength(int length, String fieldName) {
    return (String? value) {
      if (value == null || value.isEmpty) {
        return '$fieldName is required';
      }

      if (value.length < length) {
        return '$fieldName must be at least $length characters';
      }

      return null;
    };
  }

  // Max length validator
  static String? Function(String?) maxLength(int length, String fieldName) {
    return (String? value) {
      if (value != null && value.length > length) {
        return '$fieldName must not exceed $length characters';
      }

      return null;
    };
  }
}