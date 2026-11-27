import '../../domain/entities/transaction_entity.dart';

/// Sumber data dummy (pengganti API / database).
class DummyDataSource {
  static const double monthlyBudget = 5000000;

  List<TransactionEntity> fetch() {
    const e = TransactionType.expense;
    const i = TransactionType.income;
    DateTime d(int day) => DateTime(2026, 11, day);

    return [
      TransactionEntity(id: 1, title: 'Gaji Bulanan', category: TxCategory.salary, amount: 8500000, date: d(25), type: i),
      TransactionEntity(id: 2, title: 'Proyek Desain Logo', category: TxCategory.freelance, amount: 1500000, date: d(20), type: i, isFavorite: true),
      TransactionEntity(id: 3, title: 'Makan Siang Warteg', category: TxCategory.food, amount: 28000, date: d(27), type: e),
      TransactionEntity(id: 4, title: 'Kopi & Roti Pagi', category: TxCategory.food, amount: 45000, date: d(26), type: e),
      TransactionEntity(id: 5, title: 'Belanja Bulanan Supermarket', category: TxCategory.shopping, amount: 650000, date: d(24), type: e, isFavorite: true),
      TransactionEntity(id: 6, title: 'Tagihan Listrik', category: TxCategory.bills, amount: 420000, date: d(23), type: e),
      TransactionEntity(id: 7, title: 'Internet Rumah', category: TxCategory.bills, amount: 350000, date: d(22), type: e),
      TransactionEntity(id: 8, title: 'Isi Bensin', category: TxCategory.transport, amount: 150000, date: d(21), type: e),
      TransactionEntity(id: 9, title: 'Tiket Kereta', category: TxCategory.transport, amount: 275000, date: d(18), type: e),
      TransactionEntity(id: 10, title: 'Langganan Streaming', category: TxCategory.entertainment, amount: 54000, date: d(17), type: e),
      TransactionEntity(id: 11, title: 'Nonton Bioskop', category: TxCategory.entertainment, amount: 120000, date: d(15), type: e),
      TransactionEntity(id: 12, title: 'Vitamin & Obat', category: TxCategory.health, amount: 180000, date: d(14), type: e),
      TransactionEntity(id: 13, title: 'Sepatu Lari', category: TxCategory.shopping, amount: 899000, date: d(12), type: e),
      TransactionEntity(id: 14, title: 'Makan Malam Keluarga', category: TxCategory.food, amount: 385000, date: d(10), type: e),
      TransactionEntity(id: 15, title: 'Cek Kesehatan Rutin', category: TxCategory.health, amount: 350000, date: d(6), type: e),
    ];
  }
}
