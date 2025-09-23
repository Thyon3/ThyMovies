class NumberString {
  // Function to format number based on magnitude
  static String formatNumber(int number) {
    if (number < 1000) return number.toString();
    if (number < 1000000) return '${(number / 1000).toStringAsFixed(1)}k';
    if (number < 1000000000) return '${(number / 1000000).toStringAsFixed(1)}m';
    return '${(number / 1000000000).toStringAsFixed(1)}b';
  }
}
