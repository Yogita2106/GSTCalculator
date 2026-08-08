import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/gst_model.dart';
import '../theme/app_theme.dart';

class GstRateSelector extends StatelessWidget {
  final double selectedRate;
  final ValueChanged<double> onRateSelected;

  const GstRateSelector({
    super.key,
    required this.selectedRate,
    required this.onRateSelected,
  });

  Color _getRateColor(double rate) {
    if (rate <= 5) return AppTheme.gst5;
    if (rate <= 12) return AppTheme.gst12;
    if (rate <= 18) return AppTheme.gst18;
    return AppTheme.gst28;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'GST RATE',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppTheme.textSecondary,
            letterSpacing: 2,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: GstRate.allRates.asMap().entries.map((entry) {
            final index = entry.key;
            final rate = entry.value;
            final isSelected = selectedRate == rate.rate;
            final rateColor = _getRateColor(rate.rate);

            return GestureDetector(
              onTap: () => onRateSelected(rate.rate),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? rateColor.withOpacity(0.15) : AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? rateColor : AppTheme.divider,
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: isSelected
                      ? [BoxShadow(color: rateColor.withOpacity(0.2), blurRadius: 12, spreadRadius: 0)]
                      : [],
                ),
                child: Column(
                  children: [
                    Text(
                      rate.label,
                      style: TextStyle(
                        color: isSelected ? rateColor : AppTheme.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      rate.description,
                      style: TextStyle(
                        color: isSelected ? rateColor.withOpacity(0.8) : AppTheme.textMuted,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ).animate(delay: Duration(milliseconds: index * 50)).fadeIn(duration: const Duration(milliseconds: 400)).slideY(begin: 0.2, end: 0);
          }).toList(),
        ),
      ],
    );
  }
}
