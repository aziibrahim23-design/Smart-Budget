import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../domain/entities/transaction_entity.dart';
import '../providers/budget_provider.dart';
import 'category_style.dart';

/// Ringkasan pengeluaran per kategori. Tap untuk memfilter daftar transaksi.
class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<BudgetProvider>();
    final cats = TxCategory.values.where((c) => !c.isIncome).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: cats.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.05,
        ),
        itemBuilder: (_, i) {
          final c = cats[i];
          final selected = p.selectedCategory == c;
          return GestureDetector(
            onTap: () => p.selectCategory(c),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: selected ? c.color : AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                    color: selected ? c.color : Colors.transparent, width: 1.5),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 3)),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: selected
                          ? Colors.white.withOpacity(0.25)
                          : c.color.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(c.icon,
                        size: 20, color: selected ? Colors.white : c.color),
                  ),
                  const SizedBox(height: 6),
                  Text(c.label,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color:
                              selected ? Colors.white : AppColors.textPrimary)),
                  const SizedBox(height: 2),
                  FittedBox(
                    child: Text(Formatters.rupiah(p.spentOn(c)),
                        style: TextStyle(
                            fontSize: 11,
                            color: selected
                                ? Colors.white70
                                : AppColors.textSecondary)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
