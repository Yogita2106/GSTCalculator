import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/banner_ad_widget.dart'; // ✅ AdMob

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text(
          'GST Reference',
          style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        children: [
          // ✅ Banner Ad at top
          const Center(child: BannerAdWidget()),
          const SizedBox(height: 16),

          _buildInfoCard(
            context,
            title: 'What is GST?',
            content:
            'Goods and Services Tax (GST) is a comprehensive, multi-stage, destination-based tax levied on every value addition in India. It replaced multiple indirect taxes including VAT, service tax, excise duty, and others.',
            icon: Icons.info_outline_rounded,
            color: AppTheme.accent,
          ).animate().fadeIn(delay: 50.ms).slideY(begin: 0.2),
          const SizedBox(height: 14),

          _buildSlabCard(context).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
          const SizedBox(height: 14),

          _buildInfoCard(
            context,
            title: 'CGST vs SGST vs IGST',
            content:
            '• CGST (Central GST): Collected by Central Government for intra-state transactions\n• SGST (State GST): Collected by State Government for intra-state transactions\n• IGST (Integrated GST): Collected by Central Government for inter-state transactions\n\nFor intra-state: CGST + SGST = Total GST Rate\nFor inter-state: IGST = Total GST Rate',
            icon: Icons.account_balance_rounded,
            color: AppTheme.gst12,
          ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.2),
          const SizedBox(height: 14),

          _buildInfoCard(
            context,
            title: 'Inclusive vs Exclusive',
            content:
            '• Exclusive: GST is calculated on top of the base price. Total = Price + GST\n• Inclusive: The price already includes GST. GST = Price × Rate ÷ (100 + Rate)',
            icon: Icons.compare_arrows_rounded,
            color: AppTheme.gst18,
          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, {required String title, required String content, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(child: Text(title, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700))),
            ],
          ),
          const SizedBox(height: 14),
          Text(content, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }

  Widget _buildSlabCard(BuildContext context) {
    final slabs = [
      {'rate': '0%', 'desc': 'Essential items - milk, eggs, fresh vegetables, salt', 'color': AppTheme.gst5},
      {'rate': '3%', 'desc': 'Gold, silver, and precious metals', 'color': AppTheme.gst5},
      {'rate': '5%', 'desc': 'Household necessities - sugar, tea, coffee, edible oil', 'color': AppTheme.gst5},
      {'rate': '12%', 'desc': 'Processed food, computers, mobile phones', 'color': AppTheme.gst12},
      {'rate': '18%', 'desc': 'Most goods & services - hair oil, soap, pasta, restaurants', 'color': AppTheme.gst18},
      {'rate': '28%', 'desc': 'Luxury goods - cars, motorcycles, tobacco, aerated drinks', 'color': AppTheme.gst28},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: AppTheme.gst28.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.layers_rounded, color: AppTheme.gst28, size: 20),
              ),
              const SizedBox(width: 14),
              const Text('GST Slabs', style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 16),
          ...slabs.map((slab) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(color: (slab['color'] as Color).withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                  child: Center(
                    child: Text(slab['rate'] as String, style: TextStyle(color: slab['color'] as Color, fontSize: 12, fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(slab['desc'] as String, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.5))),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
