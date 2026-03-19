import 'package:flutter/material.dart';
import 'package:test_dart/models/expense.dart';
import 'package:test_dart/widgets/expenses_list/expense_item.dart';
import 'package:test_dart/widgets/expenses_list/expenses_list.dart';

class GroupChart extends StatelessWidget {
  final List<Expense> registeredExpenses;
  final Map<Category, double> categoryTotal;

  const GroupChart(
      {super.key,
      required this.registeredExpenses,
      required this.categoryTotal});

  @override
  Widget build(BuildContext context) {
    if (registeredExpenses.isEmpty) {
      return Center(
        child: Text("No expenses visual to display"),
      );
    }

    final maxAmount = categoryTotal.isNotEmpty
        ? categoryTotal.values.reduce((a, b) => a > b ? a : b)
        : 1.0;
    final uniqueCategory =
        registeredExpenses.map((exp) => exp.category).toSet();
    return Container(
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.all(15),
      decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).canvasColor,
              Theme.of(context).highlightColor
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          //color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.3),
              offset: Offset(0, 4),
              blurRadius: 7,
              spreadRadius: 2,
            ),
          ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: uniqueCategory.map((exp) {
              double categoryTotalAmount = categoryTotal[exp] ?? 0.0;
              return Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  height: categoryTotalAmount / maxAmount * 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10)),
                    color:
                        Theme.of(context).colorScheme.primary.withOpacity(0.7),
                  ),
                  child: Center(
                      child: Text(
                    "\$${categoryTotalAmount.toStringAsFixed(2)}",
                    style: TextStyle(color: Colors.black.withOpacity(0.8)),
                  )),
                  //alignment: Alignment.bottomCenter,
                ),
              );
            }).toList(),
          ),
          Row(
            children: uniqueCategory.map((exp) {
              return Expanded(
                child: Icon(
                  categoryIcons[exp],
                  size: 30,
                  color: Theme.of(context).colorScheme.primary,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
