import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/expense_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() =>
      _HistoryScreenState();
}

class _HistoryScreenState
    extends State<HistoryScreen> {

  List<ExpenseModel> expenses = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  Future<void> loadExpenses() async {

    final prefs =
    await SharedPreferences.getInstance();

    String userEmail =
        prefs.getString("email") ?? "";

    final data =
    await DatabaseHelper.instance
        .getExpensesByUser(userEmail);

    setState(() {
      expenses = data;
      isLoading = false;
    });
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 20),

            const Center(
              child: Text(
                "Expense History",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Search Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search transactions",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.filter_list),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.only(top: 14),
                  ),
                ),
              ),
            ),

            Expanded(
              child: isLoading
                  ? const Center(
                child: CircularProgressIndicator(),
              )
                  : expenses.isEmpty
                  ? const Center(
                child: Text(
                  "No Expenses Found",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                itemCount: expenses.length,
                itemBuilder: (context, index) {

                  final expense =
                  expenses[index];

                  return _expenseTile(
                    expense,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _expenseTile(
      ExpenseModel expense,
      ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Row(
        children: [

          CircleAvatar(
            radius: 22,
            backgroundColor: getCategoryColor(
              expense.category,
            ).withOpacity(0.15),
            child: Icon(
              getCategoryIcon(
                expense.category,
              ),
              color: getCategoryColor(
                expense.category,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Text(
                  expense.title,
                  style: const TextStyle(
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  expense.category,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment:
            CrossAxisAlignment.end,
            children: [

              Text(
                "₹${expense.amount}",
                style: const TextStyle(
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                expense.date,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  IconData getCategoryIcon(String category) {
    switch (category) {
      case "Food":
        return Icons.fastfood;

      case "Travel":
        return Icons.flight;

      case "Shopping":
        return Icons.shopping_bag;

      case "Fuel":
        return Icons.local_gas_station;

      default:
        return Icons.grid_view;
    }
  }

  Color getCategoryColor(String category) {
    switch (category) {
      case "Food":
        return Colors.orange;

      case "Travel":
        return Colors.blue;

      case "Shopping":
        return Colors.green;

      case "Fuel":
        return Colors.purple;

      default:
        return Colors.grey;
    }
  }
}