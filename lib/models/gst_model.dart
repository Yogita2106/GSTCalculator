class GstResult {
  final double originalAmount;
  final double gstRate;
  final double gstAmount;
  final double totalAmount;
  final double cgst;
  final double sgst;
  final double igst;
  final bool isInclusive;
  final DateTime calculatedAt;

  GstResult({
    required this.originalAmount,
    required this.gstRate,
    required this.gstAmount,
    required this.totalAmount,
    required this.cgst,
    required this.sgst,
    required this.igst,
    required this.isInclusive,
    required this.calculatedAt,
  });

  Map<String, dynamic> toJson() => {
    'originalAmount': originalAmount,
    'gstRate': gstRate,
    'gstAmount': gstAmount,
    'totalAmount': totalAmount,
    'cgst': cgst,
    'sgst': sgst,
    'igst': igst,
    'isInclusive': isInclusive,
    'calculatedAt': calculatedAt.toIso8601String(),
  };

  factory GstResult.fromJson(Map<String, dynamic> json) => GstResult(
    originalAmount: json['originalAmount'],
    gstRate: json['gstRate'],
    gstAmount: json['gstAmount'],
    totalAmount: json['totalAmount'],
    cgst: json['cgst'],
    sgst: json['sgst'],
    igst: json['igst'],
    isInclusive: json['isInclusive'],
    calculatedAt: DateTime.parse(json['calculatedAt']),
  );
}

class GstRate {
  final double rate;
  final String label;
  final String description;

  const GstRate({
    required this.rate,
    required this.label,
    required this.description,
  });

  static const List<GstRate> allRates = [
    GstRate(rate: 0, label: '0%', description: 'Exempt'),
    GstRate(rate: 3, label: '3%', description: 'Gold & Silver'),
    GstRate(rate: 5, label: '5%', description: 'Essential Goods'),
    GstRate(rate: 12, label: '12%', description: 'Standard Goods'),
    GstRate(rate: 18, label: '18%', description: 'Most Services'),
    GstRate(rate: 28, label: '28%', description: 'Luxury Goods'),
  ];
}
