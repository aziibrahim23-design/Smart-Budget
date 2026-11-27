import 'package:flutter/foundation.dart';

import '../../domain/entities/transaction_entity.dart';
import '../../domain/usecases/get_transactions.dart';

enum TypeFilter { all, income, expense }

class BudgetProvider extends ChangeNotifier {
  final GetTransactionsUseCase getTransactions;
  final double monthlyBudget;

  BudgetProvider({required this.getTransactions, required this.monthlyBudget});

  List<TransactionEntity> _all = [];
  bool _loading = true;
  String _query = '';
  TxCategory? _category;
  TypeFilter _typeFilter = TypeFilter.all;
  bool _onlyFavorites = false;

  bool get isLoading => _loading;
  String get query => _query;
  TxCategory? get selectedCategory => _category;
  TypeFilter get typeFilter => _typeFilter;
  bool get onlyFavorites => _onlyFavorites;

  double get totalIncome => _sum(TransactionType.income);
  double get totalExpense => _sum(TransactionType.expense);
  double get balance => totalIncome - totalExpense;
  double get budgetUsed => (totalExpense / monthlyBudget).clamp(0.0, 1.0);
  double get budgetRemaining => monthlyBudget - totalExpense;

  double _sum(TransactionType t) =>
      _all.where((x) => x.type == t).fold(0.0, (s, x) => s + x.amount);

  double spentOn(TxCategory c) =>
      _all.where((x) => x.category == c).fold(0.0, (s, x) => s + x.amount);

  List<TransactionEntity> get filtered {
    final q = _query.trim().toLowerCase();
    return _all.where((t) {
      final matchQuery = q.isEmpty ||
          t.title.toLowerCase().contains(q) ||
          t.category.label.toLowerCase().contains(q);
      final matchCategory = _category == null || t.category == _category;
      final matchType = switch (_typeFilter) {
        TypeFilter.all => true,
        TypeFilter.income => t.type == TransactionType.income,
        TypeFilter.expense => t.type == TransactionType.expense,
      };
      final matchFav = !_onlyFavorites || t.isFavorite;
      return matchQuery && matchCategory && matchType && matchFav;
    }).toList();
  }

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    _all = await getTransactions();
    _loading = false;
    notifyListeners();
  }

  void setQuery(String v) {
    _query = v;
    notifyListeners();
  }

  void selectCategory(TxCategory? c) {
    _category = (_category == c) ? null : c; // tap lagi = batal pilih
    notifyListeners();
  }

  void setTypeFilter(TypeFilter f) {
    _typeFilter = f;
    notifyListeners();
  }

  void toggleOnlyFavorites() {
    _onlyFavorites = !_onlyFavorites;
    notifyListeners();
  }

  void toggleFavorite(int id) {
    _all = _all
        .map((t) => t.id == id ? t.copyWith(isFavorite: !t.isFavorite) : t)
        .toList();
    notifyListeners();
  }

  void resetFilters() {
    _query = '';
    _category = null;
    _typeFilter = TypeFilter.all;
    _onlyFavorites = false;
    notifyListeners();
  }
}
