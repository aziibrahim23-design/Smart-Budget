import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/datasources/dummy_data_source.dart';
import 'data/repositories/transaction_repository_impl.dart';
import 'domain/usecases/get_transactions.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/providers/budget_provider.dart';

void main() {
  runApp(const SmartBudgetApp());
}

class SmartBudgetApp extends StatelessWidget {
  const SmartBudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency injection sederhana: DataSource -> Repository -> UseCase -> Provider
    final repository = TransactionRepositoryImpl(DummyDataSource());
    final getTransactions = GetTransactionsUseCase(repository);

    return ChangeNotifierProvider(
      create: (_) => BudgetProvider(
        getTransactions: getTransactions,
        monthlyBudget: repository.getMonthlyBudget(),
      )..load(),
      child: MaterialApp(
        title: 'Smart Budget',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const HomePage(),
      ),
    );
  }
}
