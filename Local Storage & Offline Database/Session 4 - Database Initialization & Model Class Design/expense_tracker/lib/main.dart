import 'package:flutter/material.dart';
import 'database/database_helper.dart';
import 'models/expense.dart';
import 'schema_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Task 4.1 Requirement: Build an Expense for 'Auto fare', ₹85, 'Travel', convert to Map and back, print to Debug Console
  final expense = Expense(
    title: 'Auto fare',
    amount: 85.0,
    category: 'Travel',
    date: '2026-11-02',
  );

  final map = expense.toMap();
  debugPrint('Expense toMap: $map');

  final reconstructed = Expense.fromMap(map);
  debugPrint('Expense fromMap: ${reconstructed.title}, ₹${reconstructed.amount}, ${reconstructed.category}, ${reconstructed.date}');

  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    _initDB();
  }

  Future<void> _initDB() async {
    await DatabaseHelper.instance.database;
    if (mounted) {
      setState(() {
        _isReady = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.schema),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SchemaScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: _isReady
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, color: Colors.green, size: 60),
                  SizedBox(height: 10),
                  Text(
                    'Database ready (v2)',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
