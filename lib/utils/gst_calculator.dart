import '../models/gst_model.dart';

class GstCalculator {
  static GstResult calculateExclusive({
    required double amount,
    required double gstRate,
    required bool isInterState,
  }) {
    final gstAmount = (amount * gstRate) / 100;
    final totalAmount = amount + gstAmount;
    final halfGst = gstAmount / 2;

    return GstResult(
      originalAmount: amount,
      gstRate: gstRate,
      gstAmount: gstAmount,
      totalAmount: totalAmount,
      cgst: isInterState ? 0 : halfGst,
      sgst: isInterState ? 0 : halfGst,
      igst: isInterState ? gstAmount : 0,
      isInclusive: false,
      calculatedAt: DateTime.now(),
    );
  }

  static GstResult calculateInclusive({
    required double totalAmount,
    required double gstRate,
    required bool isInterState,
  }) {
    final originalAmount = (totalAmount * 100) / (100 + gstRate);
    final gstAmount = totalAmount - originalAmount;
    final halfGst = gstAmount / 2;

    return GstResult(
      originalAmount: originalAmount,
      gstRate: gstRate,
      gstAmount: gstAmount,
      totalAmount: totalAmount,
      cgst: isInterState ? 0 : halfGst,
      sgst: isInterState ? 0 : halfGst,
      igst: isInterState ? gstAmount : 0,
      isInclusive: true,
      calculatedAt: DateTime.now(),
    );
  }

  static String formatCurrency(double amount) {
    if (amount >= 10000000) {
      return '₹${(amount / 10000000).toStringAsFixed(2)} Cr';
    } else if (amount >= 100000) {
      return '₹${(amount / 100000).toStringAsFixed(2)} L';
    } else if (amount >= 1000) {
      final formatted = amount.toStringAsFixed(2);
      final parts = formatted.split('.');
      final integer = parts[0];
      final decimal = parts[1];
      String result = '';
      int count = 0;
      for (int i = integer.length - 1; i >= 0; i--) {
        if (count == 3 || (count > 3 && (count - 3) % 2 == 0)) {
          result = ',$result';
        }
        result = integer[i] + result;
        count++;
      }
      return '₹$result.$decimal';
    }
    return '₹${amount.toStringAsFixed(2)}';
  }
}
