abstract final class NumberFormatUtil {
  static String display(double value, int precision) {
    if (!value.isFinite) return 'Out of range';
    if (value == 0) return '0';
    final magnitude = value.abs();
    if (magnitude >= 1e12 || magnitude < 1 / _power10(precision)) {
      return value.toStringAsExponential(precision);
    }
    var result = value.toStringAsFixed(precision);
    if (result.contains('.')) {
      result = result.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
    }
    return result == '-0' ? '0' : result;
  }

  static double _power10(int precision) {
    var result = 1.0;
    for (var i = 0; i < precision; i++) {
      result *= 10;
    }
    return result;
  }
}
