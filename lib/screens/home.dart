import 'package:flutter/material.dart';
import 'package:w_mony/models/expense.dart';
import 'package:w_mony/settings/app_colors.dart';
import 'package:w_mony/settings/theme_chinger.dart';
import 'package:w_mony/widgets/chart/box.dart';
import 'package:w_mony/widgets/empty_list_message.dart';
import 'package:w_mony/widgets/expenses/form.dart';
import 'package:w_mony/widgets/expenses/list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onChangTheme,
    required this.themeChinder,
  });

  final Function(bool isLightTheme) onChangTheme;
  final ThemeChinder themeChinder;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Expense> _registeredExpenses = [];

  void _openAddExpenseWindow() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => ExpenseForm(onAddExpense: _addNewExpense),
    );
  }

  void _addNewExpense(Expense newExpense) {
    setState(() {
      _registeredExpenses.add(newExpense);
    });
  }

  void _removeExpense(Expense expense) {
    final int expenseIndex = _registeredExpenses.indexOf(expense);
    String message = '';

    setState(() {
      final isRemoved = _registeredExpenses.remove(expense);
      message = isRemoved
          ? 'تم حذف "${expense.title}"'
          : 'فشل في حذف "${expense.title}"';
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 4),
        content: Text(
          message,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          textDirection: TextDirection.rtl,
        ),

        action: SnackBarAction(
          label: 'تراجع',
          onPressed: () => setState(() {
            _registeredExpenses.insert(expenseIndex, expense);
          }),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    List<Widget> bodyContents = [
      ChartBox(expenses: _registeredExpenses),
      ExpensesList(expenses: _registeredExpenses, onRemove: _removeExpense),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'إنفق بقدر الحاجة',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Colors.white70,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
                blurRadius: 5,
              ),
              Shadow(
                color: Theme.of(context).colorScheme.secondaryContainer,
                blurRadius: 10,
              ),
            ],
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: _openAddExpenseWindow,
          icon: Icon(Icons.add),
          iconSize: 28,
        ),
        actions: [
          Switch.adaptive(
            thumbIcon: WidgetStateProperty.all(Icon(Icons.sunny)),
            value: Theme.of(context).brightness == Brightness.light,
            onChanged: (value) => setState(() {
              widget.onChangTheme(value);
            }),
          ),
          PopupMenuButton(
            icon: Icon(Icons.color_lens),
            itemBuilder: (context) => appColors.entries
                .map(
                  (entry) => PopupMenuItem(
                    value: entry.key,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(arColors[entry.key]!),
                        Spacer(),
                        Icon(Icons.color_lens, color: entry.value),
                      ],
                    ),
                  ),
                )
                .toList(),
            onSelected: (value) => widget.themeChinder.changeColor(value),
          ),
        ],
      ),
      body: _registeredExpenses.isEmpty
          ? const EmptyListMessage()
          : screenWidth <= 720
          ? Column(children: bodyContents)
          : Row(children: bodyContents),
    );
  }
}
