import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/gst_model.dart';
import '../theme/app_theme.dart';
import '../utils/gst_calculator.dart';
import '../utils/history_manager.dart';
import '../widgets/gst_rate_selector.dart';
import '../widgets/result_card.dart';
import '../widgets/banner_ad_widget.dart'; // ✅ AdMob

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen>
    with TickerProviderStateMixin {
  final _amountController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late AnimationController _pulseController;

  double _selectedRate = 18;
  bool _isInclusive = false;
  bool _isInterState = false;
  GstResult? _result;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;
    final amount = double.tryParse(_amountController.text) ?? 0;

    HapticFeedback.mediumImpact();

    setState(() {
      _result = _isInclusive
          ? GstCalculator.calculateInclusive(
        totalAmount: amount,
        gstRate: _selectedRate,
        isInterState: _isInterState,
      )
          : GstCalculator.calculateExclusive(
        amount: amount,
        gstRate: _selectedRate,
        isInterState: _isInterState,
      );
    });

    if (_result != null) {
      HistoryManager.saveResult(_result!);
    }

    _pulseController.forward(from: 0);
  }

  void _reset() {
    HapticFeedback.lightImpact();
    setState(() {
      _amountController.clear();
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 120,
            pinned: true,
            backgroundColor: AppTheme.primary,
            flexibleSpace: FlexibleSpaceBar(
              title: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppTheme.accent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.calculate_rounded,
                      color: AppTheme.primary,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'GST Calculator',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              titlePadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh_rounded,
                    color: AppTheme.textSecondary),
                onPressed: _reset,
                tooltip: 'Reset',
              ),
            ],
          ),

          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Amount Input
                      _buildAmountInput(),
                      const SizedBox(height: 28),

                      // GST Type Toggle
                      _buildTypeToggle(),
                      const SizedBox(height: 28),

                      // Transaction Type Toggle
                      _buildTransactionToggle(),
                      const SizedBox(height: 28),

                      // Rate Selector
                      GstRateSelector(
                        selectedRate: _selectedRate,
                        onRateSelected: (rate) =>
                            setState(() => _selectedRate = rate),
                      ),
                      const SizedBox(height: 32),

                      // Calculate Button
                      _buildCalculateButton(),
                      const SizedBox(height: 20),

                      // ✅ Banner Ad — above result
                      const Center(child: BannerAdWidget()),
                      const SizedBox(height: 20),

                      // Result
                      if (_result != null) ...[
                        ResultCard(result: _result!)
                            .animate()
                            .fadeIn(duration: const Duration(milliseconds: 400))
                            .slideY(
                            begin: 0.3,
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutCubic),
                        const SizedBox(height: 80),
                      ],
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'AMOUNT',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppTheme.textSecondary,
            letterSpacing: 2,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _amountController,
          keyboardType:
          const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
          ],
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            letterSpacing: -1,
          ),
          decoration: InputDecoration(
            hintText: '0.00',
            prefixText: '₹  ',
            prefixStyle: const TextStyle(
              color: AppTheme.accent,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
            suffixIcon: _amountController.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.clear_rounded,
                  color: AppTheme.textMuted),
              onPressed: () {
                setState(() => _amountController.clear());
              },
            )
                : null,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter an amount';
            }
            if (double.tryParse(value) == null) {
              return 'Please enter a valid amount';
            }
            if (double.parse(value) <= 0) {
              return 'Amount must be greater than 0';
            }
            return null;
          },
          onChanged: (v) => setState(() {}),
        ),
      ],
    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildTypeToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'GST TYPE',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppTheme.textSecondary,
            letterSpacing: 2,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.divider),
          ),
          child: Row(
            children: [
              _buildToggleOption(
                label: 'Exclusive',
                subtitle: 'Add GST on top',
                isSelected: !_isInclusive,
                onTap: () => setState(() => _isInclusive = false),
                icon: Icons.add_circle_outline_rounded,
              ),
              _buildToggleOption(
                label: 'Inclusive',
                subtitle: 'GST included',
                isSelected: _isInclusive,
                onTap: () => setState(() => _isInclusive = true),
                icon: Icons.check_circle_outline_rounded,
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(delay: 150.ms).slideX(begin: -0.1);
  }

  Widget _buildTransactionToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TRANSACTION TYPE',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppTheme.textSecondary,
            letterSpacing: 2,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.divider),
          ),
          child: Row(
            children: [
              _buildToggleOption(
                label: 'Intra-State',
                subtitle: 'CGST + SGST',
                isSelected: !_isInterState,
                onTap: () => setState(() => _isInterState = false),
                icon: Icons.location_city_rounded,
              ),
              _buildToggleOption(
                label: 'Inter-State',
                subtitle: 'IGST only',
                isSelected: _isInterState,
                onTap: () => setState(() => _isInterState = true),
                icon: Icons.flight_rounded,
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1);
  }

  Widget _buildToggleOption({
    required String label,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.accent.withOpacity(0.15)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? Border.all(color: AppTheme.accent.withOpacity(0.5))
                : null,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? AppTheme.accent : AppTheme.textMuted,
                size: 20,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? AppTheme.textPrimary
                      : AppTheme.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  color: isSelected
                      ? AppTheme.accent.withOpacity(0.7)
                      : AppTheme.textMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalculateButton() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: _calculate,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.accent,
          foregroundColor: AppTheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: 0,
          shadowColor: AppTheme.accent.withOpacity(0.4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.calculate_rounded, size: 22),
            const SizedBox(width: 10),
            Text(
              'CALCULATE GST',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.primary,
                fontSize: 15,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 300.ms)
        .slideY(begin: 0.2, duration: const Duration(milliseconds: 400));
  }
}
