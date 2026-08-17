import 'package:flutter/material.dart';

import '../widgets/daily_expense_card.dart';

class DailyExpensesScreen extends StatefulWidget {
  const DailyExpensesScreen({super.key});

  @override
  State<DailyExpensesScreen> createState() => _DailyExpensesScreenState();
}

class _DailyExpensesScreenState extends State<DailyExpensesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Text(
              'Today\'s Expenses',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(height: 10),

          // Expanded(
          //   child: ListView.builder(
          //     padding: const EdgeInsets.all(16),
          //     itemCount: 10,
          //     itemBuilder: (BuildContext context, int index) {
          //       return const DailyExpenseCard(expense: null,);
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }
}
