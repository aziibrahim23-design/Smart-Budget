import 'package:flutter/material.dart';
import '../../domain/entities/transaction_entity.dart';

extension TxCategoryStyle on TxCategory {
  IconData get icon => switch (this) {
        TxCategory.food => Icons.restaurant_rounded,
        TxCategory.transport => Icons.directions_car_rounded,
        TxCategory.shopping => Icons.shopping_bag_rounded,
        TxCategory.bills => Icons.receipt_long_rounded,
        TxCategory.entertainment => Icons.movie_rounded,
        TxCategory.health => Icons.favorite_rounded,
        TxCategory.salary => Icons.account_balance_wallet_rounded,
        TxCategory.freelance => Icons.laptop_mac_rounded,
      };

  Color get color => switch (this) {
        TxCategory.food => const Color(0xFFF97316),
        TxCategory.transport => const Color(0xFF3B82F6),
        TxCategory.shopping => const Color(0xFFEC4899),
        TxCategory.bills => const Color(0xFF8B5CF6),
        TxCategory.entertainment => const Color(0xFFEAB308),
        TxCategory.health => const Color(0xFFEF4444),
        TxCategory.salary => const Color(0xFF16A34A),
        TxCategory.freelance => const Color(0xFF14B8A6),
      };
}
