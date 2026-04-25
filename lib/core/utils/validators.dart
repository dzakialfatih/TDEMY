class Validators {
  Validators._();

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String Function(String?) minLength(int min) {
    return (String? value) {
      if (value == null || value.trim().length < min) {
        return 'Minimum $min characters';
      }
      return '';
    };
  }

  static String Function(String?) confirmPassword(String original) {
    return (String? value) {
      if (value == null || value != original) {
        return 'Passwords do not match';
      }
      return '';
    };
  }
}
