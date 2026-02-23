/// Helper class for currency-related operations
class CurrencyHelper {
  CurrencyHelper._();

  /// Get currency symbol from currency code
  static String getCurrencySymbol(String? currencyCode) {
    if (currencyCode == null || currencyCode.isEmpty) {
      return '\u20A6'; // Default to Naira for backward compatibility
    }

    switch (currencyCode.toUpperCase()) {
      case 'NGN':
        return '\u20A6'; // ₦
      case 'USD':
        return r'$';
      case 'GBP':
        return '\u00A3'; // £
      case 'EUR':
        return '\u20AC'; // €
      case 'GHS':
        return '\u20B5'; // ₵
      case 'KES':
        return 'KSh';
      case 'ZAR':
        return 'R';
      default:
        return currencyCode; // Return currency code if symbol not found
    }
  }

  /// Format amount with currency symbol
  static String formatAmount(double amount, {String? currency, int decimalDigits = 2}) {
    final String symbol = getCurrencySymbol(currency);
    final String formattedAmount = amount
        .toStringAsFixed(decimalDigits)
        .replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
    return '$symbol$formattedAmount';
  }

  /// Format amount without symbol (for input fields)
  static String formatAmountWithoutSymbol(double amount, {int decimalDigits = 0}) {
    return amount.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
