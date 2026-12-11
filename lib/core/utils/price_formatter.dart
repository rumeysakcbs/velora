class PriceFormatter {
  PriceFormatter._();

  static String format(double price) {
    final parts = price.toStringAsFixed(2).split('.');

    final integerPart = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );

    return '₺$integerPart,${parts[1]}';
  }
}
