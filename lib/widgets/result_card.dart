import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/gst_model.dart';
import '../theme/app_theme.dart';
import '../utils/gst_calculator.dart';

class ResultCard extends StatelessWidget {
  final GstResult result;

  const ResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.accent.withOpacity(0.12),
            AppTheme.surface.withOpacity(0.6),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.accent.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.accent.withOpacity(0.2),
                  AppTheme.accent.withOpacity(0.05),
                ],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              children: [
                Text(
                  result.isInclusive ? 'BASE AMOUNT' : 'TOTAL PAYABLE',
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onLongPress: () {
                    final amount = result.isInclusive ? result.originalAmount : result.totalAmount;
                    Clipboard.setData(ClipboardData(text: GstCalculator.formatCurrency(amount)));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Amount copied!'),
                        backgroundColor: AppTheme.accent,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    );
                  },
                  child: Text(
                    result.isInclusive
                        ? GstCalculator.formatCurrency(result.originalAmount)
                        : GstCalculator.formatCurrency(result.totalAmount),
                    style: const TextStyle(
                      color: AppTheme.accentLight,
                      fontSize: 42,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -2,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text('Hold to copy', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
              ],
            ),
          ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildRow(
                  context,
                  label: result.isInclusive ? 'Total Amount' : 'Original Amount',
                  value: GstCalculator.formatCurrency(
                    result.isInclusive ? result.totalAmount : result.originalAmount,
                  ),
                ),
                const SizedBox(height: 4),
                _buildDivider(),
                const SizedBox(height: 12),
                _buildRow(
                  context,
                  label: 'GST (${result.gstRate.toStringAsFixed(0)}%)',
                  value: GstCalculator.formatCurrency(result.gstAmount),
                  valueColor: AppTheme.accent,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.divider),
                  ),
                  child: result.igst > 0
                      ? _buildRow(context, label: 'IGST (Inter-State)', value: GstCalculator.formatCurrency(result.igst), valueColor: AppTheme.gst28)
                      : Column(
                    children: [
                      _buildRow(
                        context,
                        label: 'CGST (${(result.gstRate / 2).toStringAsFixed(1)}%)',
                        value: GstCalculator.formatCurrency(result.cgst),
                        valueColor: AppTheme.gst12,
                      ),
                      const SizedBox(height: 8),
                      _buildRow(
                        context,
                        label: 'SGST (${(result.gstRate / 2).toStringAsFixed(1)}%)',
                        value: GstCalculator.formatCurrency(result.sgst),
                        valueColor: AppTheme.gst18,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, {required String label, required String value, Color? valueColor, bool isHighlighted = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14, fontWeight: FontWeight.w500)),
        Text(value, style: TextStyle(color: valueColor ?? AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: -0.5)),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Colors.transparent, AppTheme.divider, Colors.transparent]),
      ),
    );
  }
}
