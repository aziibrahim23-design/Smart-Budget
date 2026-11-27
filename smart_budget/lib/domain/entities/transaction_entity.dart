enum TransactionType { income, expense }

enum TxCategory {
  food('Makanan', false),
  transport('Transport', false),
  shopping('Belanja', false),
  bills('Tagihan', false),
  entertainment('Hiburan', false),
  health('Kesehatan', false),
  salary('Gaji', true),
  freelance('Freelance', true);

  final String label;
  final bool isIncome;
  const TxCategory(this.label, this.isIncome);
}

class TransactionEntity {
  final int id;
  final String title;
  final TxCategory category;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final bool isFavorite;

  const TransactionEntity({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.type,
    this.isFavorite = false,
  });

  TransactionEntity copyWith({bool? isFavorite}) => TransactionEntity(
        id: id,
        title: title,
        category: category,
        amount: amount,
        date: date,
        type: type,
        isFavorite: isFavorite ?? this.isFavorite,
      );
}
