import 'package:expense_tracker/presentation/features/expense_tracker/screens/tabs/tabs/daily/bloc/daily_expenses_bloc.dart';
import 'package:expense_tracker/presentation/features/expense_tracker/screens/tabs/tabs/daily/screens/daily_expenses_screen.dart';
import 'package:expense_tracker/presentation/features/expense_tracker/screens/tabs/tabs/weekly/bloc/weekly_expenses_bloc.dart';
import 'package:expense_tracker/presentation/features/expense_tracker/screens/tabs/tabs/weekly/screens/weekly_expenses_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../add_expense/screens/add_expense_screen.dart';
import 'tabs/tabs/monthly/bloc/monthly_expenses_bloc.dart';
import 'tabs/tabs/monthly/screens/monthly_expenses_screen.dart';
import 'tabs/tabs/yearly/bloc/yearly_expenses_bloc.dart';
import 'tabs/tabs/yearly/screens/yearly_expenses_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  static const List<String> tabs = ['Daily', 'Weekly', 'Monthly', 'Yearly'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Expense Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12.0, right: 12.0),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.95,
              height: 150,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.deepPurple,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '0',
                        style: const TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      Text(
                        'Total Expenses',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),
                  const Icon(Icons.attach_money, size: 60, color: Colors.white),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: Text(
              'Expenses List',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      dividerColor: Colors.transparent,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.grey,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorPadding: const EdgeInsets.symmetric(
                        horizontal: 4.0,
                        vertical: 6.0,
                      ),
                      indicator: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      tabs: tabs
                          .map((String label) => Tab(text: label))
                          .toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: <Widget>[
                      BlocProvider<DailyExpensesBloc>(
                        create: (BuildContext context) => DailyExpensesBloc(),
                        child: const DailyExpensesScreen(),
                      ),
                      BlocProvider<WeeklyExpensesBloc>(
                        create: (BuildContext context) => WeeklyExpensesBloc(),
                        child: const WeeklyExpensesScreen(),
                      ),
                      BlocProvider<MonthlyExpensesBloc>(
                        create: (BuildContext context) => MonthlyExpensesBloc(),
                        child: const MonthlyExpensesScreen(),
                      ),
                      BlocProvider<YearlyExpensesBloc>(
                        create: (BuildContext context) => YearlyExpensesBloc(),
                        child: const YearlyExpensesScreen(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 4,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
          );
        },
      ),
    );
  }
}
