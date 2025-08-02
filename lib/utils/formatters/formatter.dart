import 'package:intl/intl.dart';

class TFormatter {
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date); // Customize the date format as needed
  }

  // static String formatCurrency(double amount) {
  //   return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(amount); // Customize the currency locale and symbol as needed
  // }
  static String formatCurrency(double amount) {
  return NumberFormat.currency(locale: 'en_NG', symbol: '₦').format(amount);
}

  // static String formatPhoneNumber(String phoneNumber) {
  //   // Assuming a 10-digit US phone number format: (123) 456-7890
  //   if (phoneNumber.length == 10) {
  //     return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}';
  //   } else if (phoneNumber.length == 11) {
  //     return '(${phoneNumber.substring(0, 4)}) ${phoneNumber.substring(4, 7)} ${phoneNumber.substring(7)}';
  //   }
  //   // Add more custom phone number formatting logic for different formats if needed.
  //   return phoneNumber;
  // }
  
  static String formatPhoneNumber(String phoneNumber) {
  String cleanNumber = phoneNumber.replaceAll(RegExp(r'\D'), ''); // Remove non-digits

  // Handle numbers starting with '0' (e.g. 08012345678)
  if (cleanNumber.length == 11 && cleanNumber.startsWith('0')) {
    return '${cleanNumber.substring(0, 4)} ${cleanNumber.substring(4, 7)} ${cleanNumber.substring(7)}';
  }

  // Handle numbers starting with '234' (e.g. 2348012345678)
  if (cleanNumber.length == 13 && cleanNumber.startsWith('234')) {
    return '+234 ${cleanNumber.substring(3, 6)} ${cleanNumber.substring(6, 9)} ${cleanNumber.substring(9)}';
  }

  // Handle international format starting with '+234'
  if (phoneNumber.startsWith('+234') && cleanNumber.length == 13) {
    return '+234 ${cleanNumber.substring(3, 6)} ${cleanNumber.substring(6, 9)} ${cleanNumber.substring(9)}';
  }

  // Return unformatted if doesn't match expected lengths
  return phoneNumber;
}



  // Not fully tested.
  static String internationalFormatPhoneNumber(String phoneNumber) {
    // Remove any non-digit characters from the phone number
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    // Extract the country code from the digitsOnly
    String countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);

    // Add the remaining digits with proper formatting
    final formattedNumber = StringBuffer();
    formattedNumber.write('($countryCode) ');

    int i = 0;
    while (i < digitsOnly.length) {
      int groupLength = 2;
      if (i == 0 && countryCode == '+1') {
        groupLength = 3;
      }

      int end = i + groupLength;
      formattedNumber.write(digitsOnly.substring(i, end));

      if (end < digitsOnly.length) {
        formattedNumber.write(' ');
      }
      i = end;
    }

    return formattedNumber.toString();
  }




}


/*
*
*
* */
