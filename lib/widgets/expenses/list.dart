import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:w_mony/models/expense.dart';
import 'package:w_mony/widgets/expenses/item.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.expenses,
    required this.onRemove,
  });
  final List<Expense> expenses;
  final Function(Expense expense) onRemove;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: expenses.length,
        itemBuilder: (context, index) => Dismissible(
          key: ValueKey(expenses[index]),
          background: Container(
            margin: Theme.of(context).cardTheme.margin,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.error,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              CupertinoIcons.trash,
              color: Theme.of(context).colorScheme.errorContainer,
            ),
          ),
          child: ExpensesItem(expense: expenses[index]),
          onDismissed: (direction) {
            onRemove(expenses[index]);
          },
        ),
      ),
    );
  }
}
