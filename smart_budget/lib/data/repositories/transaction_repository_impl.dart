import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/dummy_data_source.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final DummyDataSource dataSource;
  const TransactionRepositoryImpl(this.dataSource);

  @override
  Future<List<TransactionEntity>> getTransactions() async {
    await Future.delayed(const Duration(milliseconds: 600)); // simulasi loading
    return dataSource.fetch();
  }

  @override
  double getMonthlyBudget() => DummyDataSource.monthlyBudget;
}
