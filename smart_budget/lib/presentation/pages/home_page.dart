import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../providers/budget_provider.dart';
import '../widgets/budget_progress_card.dart';
import '../widgets/category_grid.dart';
import '../widgets/header_section.dart';
import '../widgets/search_filter_bar.dart';
import '../widgets/transaction_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<BudgetProvider>();

    if (p.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
      );
    }

    final items = p.filtered;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: HeaderSection()),
          const SliverToBoxAdapter(child: BudgetProgressCard()),
          const SliverToBoxAdapter(
              child: _SectionTitle('Pengeluaran per Kategori',
                  hint: 'Tap untuk filter')),
          const SliverToBoxAdapter(child: CategoryGrid()),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),
          const SliverToBoxAdapter(child: _SectionTitle('Riwayat Transaksi')),
          const SliverToBoxAdapter(child: SearchFilterBar()),
          const SliverToBoxAdapter(child: SizedBox(height: 14)),
          if (items.isEmpty)
            const SliverToBoxAdapter(child: _EmptyState())
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverList.builder(
                itemCount: items.length,
                itemBuilder: (_, i) => TransactionTile(
                  item: items[i],
                  onFavorite: () => p.toggleFavorite(items[i].id),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String? hint;
  const _SectionTitle(this.title, {this.hint});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary)),
          ),
          if (hint != null)
            Text(hint!,
                style: const TextStyle(
                    fontSize: 11, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Icon(Icons.search_off_rounded, size: 56, color: AppColors.textSecondary),
          SizedBox(height: 8),
          Text('Transaksi tidak ditemukan',
              style: TextStyle(
                  fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
          SizedBox(height: 4),
          Text('Coba ubah kata kunci atau filter',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
