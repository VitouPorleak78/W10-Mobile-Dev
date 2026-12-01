import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model/expense.dart';
import '../model/expensetype.dart';

final formatter = DateFormat.yMd();

const categoryIcons = {
  Expensetype.food: Icons.lunch_dining,
  Expensetype.travel: Icons.flight_takeoff,
  Expensetype.leisure: Icons.movie,
  Expensetype.work: Icons.work,
};

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({
    super.key,
    required this.expense,
  });

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(
              categoryIcons[expense.category],
              size: 28,
              color: Colors.black87,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  formatter.format(expense.date),
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              '${expense.amount.toStringAsFixed(2)} \$',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}