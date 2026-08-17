import 'package:expense_tracker/presentation/features/home/screens/tabs/daily/bloc/daily_expenses_bloc.dart';
import 'package:expense_tracker/presentation/features/home/screens/tabs/daily/screens/daily_expenses_screen.dart';
import 'package:expense_tracker/presentation/features/home/screens/tabs/weekly/bloc/weekly_expenses_bloc.dart';
import 'package:expense_tracker/presentation/features/home/screens/tabs/weekly/screens/weekly_expenses_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/app_router/app_routes.dart';
import 'tabs/monthly/bloc/monthly_expenses_bloc.dart';
import 'tabs/monthly/screens/monthly_expenses_screen.dart';
import 'tabs/yearly/bloc/yearly_expenses_bloc.dart';
import 'tabs/yearly/screens/yearly_expenses_screen.dart';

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
        title: Text(
          'Expense Tracker',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.95,
              height: 150,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Theme.of(context).colorScheme.primary,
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
            const SizedBox(height: 20),
            Text(
              'Expenses List',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            Expanded(
              child: Column(
                children: <Widget>[
                  Container(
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
                        color: const Color(0xFF673AB7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      tabs: tabs
                          .map((String label) => Tab(text: label))
                          .toList(),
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
                          create: (BuildContext context) =>
                              WeeklyExpensesBloc(),
                          child: const WeeklyExpensesScreen(),
                        ),
                        BlocProvider<MonthlyExpensesBloc>(
                          create: (BuildContext context) =>
                              MonthlyExpensesBloc(),
                          child: const MonthlyExpensesScreen(),
                        ),
                        BlocProvider<YearlyExpensesBloc>(
                          create: (BuildContext context) =>
                              YearlyExpensesBloc(),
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
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 4,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          context.push(AppRoutes.addExpense);
        },
      ),
    );
  }
}
