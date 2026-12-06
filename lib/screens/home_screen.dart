import 'package:flutter/material.dart';
import 'add_plant_screen.dart';
import 'plant_list_screen.dart';
import '../database/database_helper.dart';
import 'add_expense_screen.dart';
import 'zone_list_screen.dart';
import 'backup_screen.dart';
import 'expense_history_screen.dart';
import 'plant_detail_screen.dart';
import '../widgets/quick_actions_card.dart';
import '../widgets/farm_alerts_card.dart';
import '../widgets/today_tasks_card.dart';
import '../widgets/expense_categories_card.dart';
import '../widgets/plant_status_card.dart';
import '../widgets/zone_summary_card.dart';
import '../widgets/dashboard_stat_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<int> _plantCount;
  late Future<int> _activityCount;
  late Future<double> _expenseTotal;
  late Future<int> _expenseCount;
  late Future<List<Map<String, dynamic>>> _zoneCounts;
  late Future<List<Map<String, dynamic>>> _statusCounts;
  late Future<List<Map<String, dynamic>>> _expenseCategories;
  late Future<int> _overdueReminderCount;
  late Future<int> _damagedPlantCount;
  late Future<List<Map<String, dynamic>>>
    _todayTasks;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  void _loadStats() {
    _plantCount =
        DatabaseHelper.instance.getPlantCount();

    _activityCount =
        DatabaseHelper.instance.getActivityCount();

    _zoneCounts =
        DatabaseHelper.instance.getZoneCounts();

    _expenseTotal =
        DatabaseHelper.instance.getTotalExpenses();

    _expenseCount =
    DatabaseHelper.instance.getExpenseCount();

    _statusCounts =
    DatabaseHelper.instance.getPlantStatusCounts();

    _expenseCategories =
    DatabaseHelper.instance.getExpenseCategoryTotals();
    
    _overdueReminderCount =
    DatabaseHelper.instance.getOverdueReminderCount();

_damagedPlantCount =
    DatabaseHelper.instance.getDamagedPlantCount();

        _todayTasks =
    DatabaseHelper.instance.getTodayReminders();
  }

    Future<void> _refresh() async {

  setState(() {
    _loadStats();
  });

  await Future.delayed(
    const Duration(
      milliseconds: 500,
    ),
  );
}
  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Farm Journal"),
      ),
      body: RefreshIndicator(
  onRefresh: _refresh,

  child: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          physics:
    const AlwaysScrollableScrollPhysics(),
          children: [

           FarmAlertsCard(
          overdueReminderCount:
          _overdueReminderCount,
          damagedPlantCount:
          _damagedPlantCount,
),


        TodayTasksCard(
        todayTasks: _todayTasks,
        onRefresh: () {
         setState(() {
          _loadStats();
    });
  },
),


const QuickActionsCard(),



           FutureBuilder<int>(
  future: _plantCount,
  builder: (context, snapshot) {

    return DashboardStatCard(
      icon: Icons.eco,
      title: 'Total Plants',
      value:
          '${snapshot.data ?? 0}',
    );
  },
),

FutureBuilder<int>(
  future: _activityCount,
  builder: (context, snapshot) {

    return DashboardStatCard(
      icon: Icons.event_note,
      title: 'Total Activities',
      value:
          '${snapshot.data ?? 0}',
    );
  },
),

 FutureBuilder<int>(
  future: _expenseCount,
  builder: (context, snapshot) {

    return DashboardStatCard(
      icon:
          Icons.receipt_long,
      title:
          'Expense Entries',
      value:
          '${snapshot.data ?? 0}',
    );
  },
),

FutureBuilder<double>(
  future: _expenseTotal,
  builder: (context, snapshot) {

    return DashboardStatCard(
      icon:
          Icons.currency_rupee,
      title:
          'Total Expenses',
      value:
          '₹${(snapshot.data ?? 0).toStringAsFixed(0)}',
    );
  },
),

ExpenseCategoriesCard(
  expenseCategories:
      _expenseCategories,
),

PlantStatusCard(
  statusCounts:
      _statusCounts,
),

            ZoneSummaryCard(
  zoneCounts: _zoneCounts,
),

],
        ),
      ),
      ),
      
    );
  }
}