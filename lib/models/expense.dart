import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();
final formatter = DateFormat.yMd();

enum Category {
  food,
  travel,
  health,
  education,
  shopping,
  bills,
  leisure,
  others,
}

const categoriesIcons = {
  Category.food: Icons.fastfood,
  Category.travel: Icons.flight,
  Category.education: Icons.school,
  Category.health: Icons.medication_liquid_rounded,
  Category.shopping: Icons.shopping_cart,
  Category.bills: Icons.feed,
  Category.leisure: Icons.movie,
  Category.others: Icons.paid,
};

const categoriesNames = {
  Category.food: 'طعام',
  Category.travel: 'سفر',
  Category.education: 'تعليم',
  Category.health: 'صحة',
  Category.shopping: 'تسوق',
  Category.bills: 'فواتير',
  Category.leisure: 'ترفيه',
  Category.others: 'اخرى',
};

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  }) : id = uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  String get formattedDate {
    return formatter.format(date);
  }
}

class ExpenseBucket {
  ExpenseBucket({required this.category, required this.expenses});
  ExpenseBucket.forCategory(List<Expense> categoryExpenses, this.category)
    : expenses = categoryExpenses
          .where((expense) => expense.category == category)
          .toList();

  final Category category;
  final List<Expense> expenses;

  double get totalExpenses {
    double sum = 0;

    for (final expense in expenses) {
      sum += expense.amount;
    }

    return sum;
  }
}
