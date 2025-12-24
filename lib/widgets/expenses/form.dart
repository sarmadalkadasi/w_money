import 'package:flutter/material.dart';
import 'package:w_mony/models/expense.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key, required this.onAddExpense});
  final Function(Expense expense) onAddExpense;

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  Category _selectedCategory = Category.food;
  DateTime? _selectedDate;
  final _titleController = TextEditingController(),
      _amountController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _onSave() {
    final enterdAmount = double.tryParse(_amountController.text.trim());
    final enterdTitle = _titleController.text.trim();
    final bool amountIsInvalid = enterdAmount == null || enterdAmount <= 0;
    if (enterdTitle.isEmpty || amountIsInvalid || _selectedDate == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('خطاء بالمدخلات'),
          content: const Text('رجاءً تأكد من إدخال كل الحقول بشكل صحيح'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('حسناً'),
            ),
          ],
        ),
      );
      return;
    }
    widget.onAddExpense(
      Expense(
        title: enterdTitle,
        amount: enterdAmount,
        category: _selectedCategory,
        date: _selectedDate!,
      ),
    );
    Navigator.pop(context);
  }

  void _presentDatePicker() async {
    final DateTime now = DateTime.now();
    final DateTime firstDate = DateTime(now.year - 1, now.month, now.day);

    final pickedDate = await showDatePicker(
      context: context,
      firstDate: firstDate,
      lastDate: now,
      initialDate: now,
    );
    setState(() {
      _selectedDate = pickedDate;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
      child: Column(
        children: [
          TextField(
            textDirection: TextDirection.rtl,
            maxLength: 50,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(label: const Text('العنوان')),
            controller: _titleController,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField(
            initialValue: _selectedCategory,
            items: Category.values
                .map(
                  (category) => DropdownMenuItem(
                    alignment: Alignment.center,
                    value: category,
                    child: Text(categoriesNames[category]!),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() {
              _selectedCategory = value!;
            }),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  maxLength: 10,
                  keyboardType: TextInputType.number,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    label: const Text('المبلغ'),
                    suffix: const Text(' ريال'),
                  ),
                  controller: _amountController,
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: _presentDatePicker,
                  label: Text(
                    _selectedDate == null
                        ? 'الزمن'
                        : formatter.format(_selectedDate!),
                  ),
                  icon: const Icon(Icons.calendar_month),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                child: const Text('إلغاء'),
              ),
              const Spacer(),
              ElevatedButton(onPressed: _onSave, child: const Text('حفظ')),
            ],
          ),
        ],
      ),
    );
  }
}
