import 'package:uuid/uuid.dart';
import 'expensetype.dart';

Uuid idGenerator = Uuid();

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Expensetype category;

  Expense ({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = idGenerator.v4();
}
