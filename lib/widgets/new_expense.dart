import 'package:flutter/material.dart';

import 'package:test_dart/models/expense.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;

  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense> {
  final _keyForm = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  Category _selectedCategory = Category.leisure;

  void _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: now,
    );
    if(pickedDate != null){
      setState(() {
        _selectedDate = pickedDate;
      });
    }
    
  }

  void _submitExpenseData() {
    final enteredAmount = double.tryParse(_amountController
        .text); // tryParse('Hello') => null, tryParse('1.12') => 1.12
    if (enteredAmount == null || enteredAmount <= 0) {
      // Show an error message or return early
      return;
    }
    if (_keyForm.currentState?.validate() ?? false) {
      
      widget.onAddExpense(
        Expense(
          title: _titleController.text,
          amount: enteredAmount,
          date: _selectedDate,
          category: _selectedCategory,
        ),
      );
      _titleController.clear();
      _amountController.clear();
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enteredAmount = double.tryParse(_amountController
        .text); // tryParse('Hello') => null, tryParse('1.12') => 1.12
    return Padding(
        padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
        child: Form(
            key: _keyForm,
            autovalidateMode: AutovalidateMode.always,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  maxLength: 50,
                  decoration: const InputDecoration(
                    label: Text('Title'),
                  ),
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'You have to insert Description of you Expense';
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          prefixText: '\$ ',
                          label: Text('Amount'),
                        ),
                        validator: (value) {
                          final enteredAmount = double.tryParse(value ?? '');
                          if (enteredAmount == null || enteredAmount <= 0) {
                            return 'Please enter a valid amount';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            _selectedDate == null
                                ? 'No date selected'
                                : formatter.format(_selectedDate!),
                          ),
                          IconButton(
                            onPressed: _presentDatePicker,
                            icon: const Icon(
                              Icons.calendar_month,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    DropdownButton(
                      value: _selectedCategory,
                      items: Category.values
                          .map(
                            (category) => DropdownMenuItem(
                              value: category,
                              child: Text(
                                category.name.toUpperCase(),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          _selectedCategory = value;
                        });
                      },
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: _submitExpenseData,
                      child: const Text('Save Expense'),
                    ),
                  ],
                ),
              ],
            ))
        // Column(
        //   children: [
        //     TextField(
        //       controller: _titleController,
        //       maxLength: 50,
        //       decoration: const InputDecoration(
        //         label: Text('Title'),
        //       ),
        //     ),
        //     Row(
        //       children: [
        //         Expanded(
        //           child: TextField(
        //             controller: _amountController,
        //             keyboardType: TextInputType.number,
        //             decoration: const InputDecoration(
        //               prefixText: '\$ ',
        //               label: Text('Amount'),
        //             ),
        //           ),
        //         ),
        //         const SizedBox(width: 16),
        //         Expanded(
        //           child: Row(
        //             mainAxisAlignment: MainAxisAlignment.end,
        //             crossAxisAlignment: CrossAxisAlignment.center,
        //             children: [
        //               Text(
        //                 _selectedDate == null
        //                     ? 'No date selected'
        //                     : formatter.format(_selectedDate!),
        //               ),
        //               IconButton(
        //                 onPressed: _presentDatePicker,
        //                 icon: const Icon(
        //                   Icons.calendar_month,
        //                 ),
        //               ),
        //             ],
        //           ),
        //         ),
        //       ],
        //     ),
        //     const SizedBox(height: 16),
        //     Row(
        //       children: [
        //         DropdownButton(
        //           value: _selectedCategory,
        //           items: Category.values
        //               .map(
        //                 (category) => DropdownMenuItem(
        //                   value: category,
        //                   child: Text(
        //                     category.name.toUpperCase(),
        //                   ),
        //                 ),
        //               )
        //               .toList(),
        //           onChanged: (value) {
        //             if (value == null) {
        //               return;
        //             }
        //             setState(() {
        //               _selectedCategory = value;
        //             });
        //           },
        //         ),
        //         const Spacer(),
        //         TextButton(
        //           onPressed: () {
        //             Navigator.pop(context);
        //           },
        //           child: const Text('Cancel'),
        //         ),
        //         ElevatedButton(
        //           onPressed: _submitExpenseData,
        //           child: const Text('Save Expense'),
        //         ),
        //       ],
        //     ),
        //   ],
        // ),
        );
  }
}
