import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../providers/budget_provider.dart';

class BudgetProgressCard extends StatelessWidget {
  const BudgetProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<BudgetProvider>();
    final used = p.budgetUsed;
    final Color barColor = used < 0.6
        ? AppColors.income
        : used < 0.85
            ? AppColors.accent
            : AppColors.expense;
    final message = used < 0.6
        ? 'Keuanganmu sehat, pertahankan! 🎉'
        : used < 0.85
            ? 'Hati-hati, anggaran mulai menipis ⚠️'
            : 'Anggaran hampir habis! 🚨';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        elevation: 0,
        color: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text('Anggaran Bulanan',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary)),
                  ),
                  Text('${(used * 100).toStringAsFixed(0)}%',
                      style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: barColor)),
                ],
              ),
              const SizedBox(height: 12),
              LayoutBuilder(builder: (context, c) {
                return Stack(
                  children: [
                    Container(
                      height: 12,
                      width: c.maxWidth,
                      decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutCubic,
                      height: 12,
                      width: c.maxWidth * used,
                      decoration: BoxDecoration(
                          color: barColor,
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Terpakai ${Formatters.rupiah(p.totalExpense)}',
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textSecondary)),
                  Text('Sisa ${Formatters.rupiah(p.budgetRemaining)}',
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary)),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: barColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(message,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: barColor == AppColors.accent
                            ? const Color(0xFF8A6100)
                            : barColor)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
