import 'package:flutter/material.dart';
import '../models/gst_model.dart';
import '../theme/app_theme.dart';
import '../utils/gst_calculator.dart';

class HistoryTile extends StatelessWidget {
  final GstResult result;
  final VoidCallback? onTap;

  const HistoryTile({super.key, required this.result, this.onTap});

  Color _getRateColor(double rate) {
    if (rate <= 5) return AppTheme.gst5;
    if (rate <= 12) return AppTheme.gst12;
    if (rate <= 18) return AppTheme.gst18;
    return AppTheme.gst28;
  }

  @override
  Widget build(BuildContext context) {
    final rateColor = _getRateColor(result.gstRate);
    final timeAgo = _timeAgo(result.calculatedAt);

    return Dismissible(
      key: Key(result.calculatedAt.toIso8601String()),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onTap?.call(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
          color: AppTheme.error.withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.error.withOpacity(0.4)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.delete_outline_rounded, color: AppTheme.error, size: 26),
            SizedBox(height: 4),
            Text('Delete', style: TextStyle(color: AppTheme.error, fontSize: 11, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.divider),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: rateColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: rateColor.withOpacity(0.3)),
              ),
              child: Center(
                child: Text(
                  '${result.gstRate.toStringAsFixed(0)}%',
                  style: TextStyle(color: rateColor, fontSize: 14, fontWeight: FontWeight.w800),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        GstCalculator.formatCurrency(result.originalAmount),
                        style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: result.isInclusive ? AppTheme.gst12.withOpacity(0.15) : AppTheme.gst18.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          result.isInclusive ? 'INCL' : 'EXCL',
                          style: TextStyle(
                            color: result.isInclusive ? AppTheme.gst12 : AppTheme.gst18,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('GST: ${GstCalculator.formatCurrency(result.gstAmount)}',
                          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
                      const Spacer(),
                      Text(timeAgo, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.swipe_left_rounded, color: AppTheme.textMuted, size: 16),
          ],
        ),
      ),
    );
  }

  String _timeAgo(DateTime dateTime) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
