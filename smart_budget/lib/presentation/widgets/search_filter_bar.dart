import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../providers/budget_provider.dart';

class SearchFilterBar extends StatefulWidget {
  const SearchFilterBar({super.key});

  @override
  State<SearchFilterBar> createState() => _SearchFilterBarState();
}

class _SearchFilterBarState extends State<SearchFilterBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<BudgetProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  onChanged: p.setQuery,
                  decoration: InputDecoration(
                    hintText: 'Cari transaksi atau kategori...',
                    hintStyle: const TextStyle(
                        fontSize: 13, color: AppColors.textSecondary),
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: AppColors.textSecondary),
                    suffixIcon: p.query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: () {
                              _controller.clear();
                              p.setQuery('');
                            },
                          ),
                    filled: true,
                    fillColor: AppColors.surface,
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: p.toggleOnlyFavorites,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: p.onlyFavorites ? AppColors.accent : AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    p.onlyFavorites
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: p.onlyFavorites
                        ? Colors.white
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _chip('Semua', p.typeFilter == TypeFilter.all,
                    () => p.setTypeFilter(TypeFilter.all)),
                _chip('Pemasukan', p.typeFilter == TypeFilter.income,
                    () => p.setTypeFilter(TypeFilter.income)),
                _chip('Pengeluaran', p.typeFilter == TypeFilter.expense,
                    () => p.setTypeFilter(TypeFilter.expense)),
                if (p.query.isNotEmpty ||
                    p.selectedCategory != null ||
                    p.typeFilter != TypeFilter.all ||
                    p.onlyFavorites)
                  ActionChip(
                    avatar: const Icon(Icons.refresh_rounded, size: 16),
                    label: const Text('Reset'),
                    onPressed: () {
                      _controller.clear();
                      p.resetFilters();
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        showCheckmark: false,
        selectedColor: AppColors.primary,
        backgroundColor: AppColors.surface,
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : AppColors.textPrimary,
        ),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
