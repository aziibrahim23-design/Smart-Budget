import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

class GetTransactionsUseCase {
  final TransactionRepository repository;
  const GetTransactionsUseCase(this.repository);

  Future<List<TransactionEntity>> call() async {
    final list = await repository.getTransactions();
    list.sort((a, b) => b.date.compareTo(a.date)); // terbaru dulu
    return list;
  }
}
