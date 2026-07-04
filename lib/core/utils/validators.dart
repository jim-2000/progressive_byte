class Validators {
  static String? required(String? value, {String field = 'This field'}) {
    if (value == null || value.trim().isEmpty) return '$field is required';
    return null;
  }

  static String? fullName(String? value) => required(value, field: 'Full name');

  static String? email(String? value) {
    final requiredError = required(value, field: 'Email');
    if (requiredError != null) return requiredError;
    final regex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,4}$');
    if (!regex.hasMatch(value!.trim())) return 'Enter a valid email';
    return null;
  }

  static String? password(String? value) {
    final requiredError = required(value, field: 'Password');
    if (requiredError != null) return requiredError;
    if (value!.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  static String? latitude(String? value) {
    final err = required(value, field: 'Latitude');
    if (err != null) return err;
    final d = double.tryParse(value!.trim());
    if (d == null || d < -90 || d > 90) return 'Must be between -90 and 90';
    return null;
  }

  static String? longitude(String? value) {
    final err = required(value, field: 'Longitude');
    if (err != null) return err;
    final d = double.tryParse(value!.trim());
    if (d == null || d < -180 || d > 180) return 'Must be between -180 and 180';
    return null;
  }
}
