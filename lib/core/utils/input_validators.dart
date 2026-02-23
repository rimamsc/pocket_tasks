import 'currency_helper.dart';

/// Static utility class for input validation.
///
/// Each validator returns `null` when valid or an error message `String` when invalid.
/// This follows the pattern expected by Flutter's TextFormField validator.
class InputValidators {
  InputValidators._();

  /// Returns null for any input - useful for optional fields
  static String? empty(String? _) => null;

  /// Validates email address format
  static String? validateEmailAddress(String? input) {
    if (input == null || input.trim().isEmpty) {
      return 'Email is required';
    }
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(input.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validates password strength
  /// Requirements: Min 8 chars, must contain uppercase, lowercase, number, and special char
  static String? validatePassword(String? input) {
    if (input == null || input.isEmpty) {
      return 'Password is required';
    }
    if (input.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!input.contains(RegExp('[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!input.contains(RegExp('[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!input.contains(RegExp('[0-9]'))) {
      return 'Password must contain at least one number';
    }
    if (!input.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  /// Validates password for login (less strict - just checks not empty and min length)
  static String? validateLoginPassword(String? input) {
    if (input == null || input.isEmpty) {
      return 'Password is required';
    }
    if (input.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  /// Validates that two passwords match
  static String? validatePasswordMatch(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }
    if (password != confirmPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  /// Validates PIN/OTP (6 digits)
  static String? validatePin(String? input) {
    if (input == null || input.isEmpty) {
      return 'PIN is required';
    }
    if (!RegExp(r'^\d+$').hasMatch(input)) {
      return 'PIN must contain only numbers';
    }
    if (input.length != 6) {
      return 'PIN must be exactly 6 digits';
    }
    return null;
  }

  /// Validates OTP code (6 digits)
  static String? validateOtp(String? input) {
    if (input == null || input.isEmpty) {
      return 'OTP is required';
    }
    if (!RegExp(r'^\d+$').hasMatch(input)) {
      return 'OTP must contain only numbers';
    }
    if (input.length != 6) {
      return 'OTP must be exactly 6 digits';
    }
    return null;
  }

  /// Validates phone number (Nigerian format, without leading zero)
  static String? validatePhoneNumber(String? input) {
    if (input == null || input.isEmpty) {
      return 'Phone number is required';
    }
    if (input.startsWith('0')) {
      return 'Phone number should not start with 0';
    }
    if (input.length < 10) {
      return 'Please enter a valid phone number';
    }
    if (!RegExp(r'^\d+$').hasMatch(input)) {
      return 'Phone number must contain only digits';
    }
    return null;
  }

  /// Validates BVN (exactly 11 digits)
  static String? validateBvn(String? input) {
    if (input == null || input.isEmpty) {
      return 'BVN is required';
    }
    if (!RegExp(r'^\d+$').hasMatch(input)) {
      return 'BVN must contain only numbers';
    }
    if (input.length != 11) {
      return 'BVN must be exactly 11 digits';
    }
    return null;
  }

  /// Validates customer ID
  static String? validateCustomerId(String? input) {
    if (input == null || input.trim().isEmpty) {
      return 'Customer ID is required';
    }
    return null;
  }

  /// Validates login identifier (email address or customer ID)
  /// Returns null when valid or an error message when invalid
  static String? validateLoginIdentifier(String? input) {
    if (input == null || input.trim().isEmpty) {
      return 'Email or Customer ID is required';
    }
    // Check if it looks like an email
    final String trimmed = input.trim();
    if (trimmed.contains('@')) {
      // Validate as email
      final RegExp emailRegex = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      );
      if (!emailRegex.hasMatch(trimmed)) {
        return 'Please enter a valid email address';
      }
    }
    // If it doesn't contain @, treat it as a customer ID (no specific format validation)
    return null;
  }

  /// Checks if a string is a valid email format
  static bool isEmail(String? input) {
    if (input == null || input.trim().isEmpty) {
      return false;
    }
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(input.trim());
  }

  /// Validates name (minimum 2 characters)
  static String? validateName(String? input, {String? fieldName}) {
    final String field = fieldName ?? 'Name';
    if (input == null || input.trim().isEmpty) {
      return '$field is required';
    }
    if (input.trim().length < 2) {
      return '$field must be at least 2 characters';
    }
    if (!RegExp(r"^[a-zA-Z\s\-']+$").hasMatch(input.trim())) {
      return '$field can only contain letters, spaces, hyphens, and apostrophes';
    }
    return null;
  }

  /// Validates first name
  static String? validateFirstName(String? input) {
    return validateName(input, fieldName: 'First name');
  }

  /// Validates last name
  static String? validateLastName(String? input) {
    return validateName(input, fieldName: 'Last name');
  }

  /// Validates middle name (optional but if provided, must be valid)
  static String? validateMiddleName(String? input) {
    if (input == null || input.trim().isEmpty) {
      return null; // Optional field
    }
    return validateName(input, fieldName: 'Middle name');
  }

  /// Generic required field validation
  static String? isRequired(String? input, {String message = 'This field is required'}) {
    if (input == null || input.trim().isEmpty) {
      return message;
    }
    return null;
  }

  /// Validates amount (must be a positive number)
  static String? validateAmount(String? input, {double? minimum, double? maximum, String? currency}) {
    if (input == null || input.isEmpty) {
      return 'Amount is required';
    }
    final double? amount = double.tryParse(input.replaceAll(',', ''));
    if (amount == null) {
      return 'Please enter a valid amount';
    }
    if (amount <= 0) {
      return 'Amount must be greater than zero';
    }
    if (minimum != null && amount < minimum) {
      return 'Minimum amount is ${CurrencyHelper.formatAmount(minimum, currency: currency)}';
    }
    if (maximum != null && amount > maximum) {
      return 'Maximum amount is ${CurrencyHelper.formatAmount(maximum, currency: currency)}';
    }
    return null;
  }

  /// Validates investment amount with specific product constraints
  static String? validateInvestmentAmount(
    String? input, {
    required double minimumInvestment,
    double? maximumInvestment,
    String? currency,
  }) {
    if (input == null || input.isEmpty) {
      return 'Please enter an investment amount';
    }
    final double? amount = double.tryParse(input.replaceAll(',', ''));
    if (amount == null) {
      return 'Please enter a valid amount';
    }
    if (amount < minimumInvestment) {
      return 'Minimum investment is ${CurrencyHelper.formatAmount(minimumInvestment, currency: currency)}';
    }
    if (maximumInvestment != null && amount > maximumInvestment) {
      return 'Maximum investment is ${CurrencyHelper.formatAmount(maximumInvestment, currency: currency)}';
    }
    return null;
  }

  /// Validates redemption amount
  static String? validateRedemptionAmount(
    String? input, {
    required double availableBalance,
    double? minimumRedemption,
    String? currency,
  }) {
    if (input == null || input.isEmpty) {
      return 'Please enter a redemption amount';
    }
    final double? amount = double.tryParse(input.replaceAll(',', ''));
    if (amount == null) {
      return 'Please enter a valid amount';
    }
    if (amount <= 0) {
      return 'Amount must be greater than zero';
    }
    if (minimumRedemption != null && amount < minimumRedemption) {
      return 'Minimum redemption is ${CurrencyHelper.formatAmount(minimumRedemption, currency: currency)}';
    }
    if (amount > availableBalance) {
      return 'Amount exceeds available balance';
    }
    return null;
  }

  /// Validates subject field for support tickets
  static String? validateSubject(String? input) {
    if (input == null || input.trim().isEmpty) {
      return 'Subject is required';
    }
    if (input.trim().length < 5) {
      return 'Subject must be at least 5 characters';
    }
    if (input.trim().length > 255) {
      return 'Subject must be less than 255 characters';
    }
    return null;
  }

  /// Validates message/description field
  static String? validateMessage(String? input, {int minLength = 10}) {
    if (input == null || input.trim().isEmpty) {
      return 'Message is required';
    }
    if (input.trim().length < minLength) {
      return 'Please provide more details (at least $minLength characters)';
    }
    return null;
  }

  /// Validates date of birth (must be 18+ years old)
  static String? validateDateOfBirth(DateTime? date) {
    if (date == null) {
      return 'Date of birth is required';
    }
    final DateTime now = DateTime.now();
    final int age = now.year - date.year;
    if (age < 18 || (age == 18 && now.isBefore(DateTime(now.year, date.month, date.day)))) {
      return 'You must be at least 18 years old';
    }
    if (age > 120) {
      return 'Please enter a valid date of birth';
    }
    return null;
  }

}
