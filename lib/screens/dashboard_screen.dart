import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/expense_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  List<ExpenseModel> expenses = [];

  double totalExpense = 0;
  double foodTotal = 0;
  double travelTotal = 0;
  double shoppingTotal = 0;
  double fuelTotal = 0;
  bool isLoading = true;

  String userName = "";

  @override
  void initState() {
    super.initState();
    loadDashboardData();
  }

  Future<void> loadDashboardData() async {

    final prefs =
    await SharedPreferences.getInstance();

    String userEmail =
        prefs.getString("email") ?? "";

    String name =
        prefs.getString("name") ?? "";

    final data =
    await DatabaseHelper.instance
        .getExpensesByUser(userEmail);

    double total = 0;

    double food = 0;
    double travel = 0;
    double shopping = 0;
    double fuel = 0;

    for (var expense in data) {

      total += expense.amount;

      switch (expense.category) {

        case "Food":
          food += expense.amount;
          break;

        case "Travel":
          travel += expense.amount;
          break;

        case "Shopping":
          shopping += expense.amount;
          break;

        case "Fuel":
          fuel += expense.amount;
          break;
      }
    }

    setState(() {

      userName = name;

      expenses = data;

      totalExpense = total;

      foodTotal = food;
      travelTotal = travel;
      shoppingTotal = shopping;
      fuelTotal = fuel;

      isLoading = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu, size: 30),

                  Stack(
                    children: [
                      const Icon(
                        Icons.notifications_none,
                        size: 30,
                      ),
                      Positioned(
                        right: 0,
                        child: Container(
                          height: 18,
                          width: 18,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Text(
                              "2",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Good Morning,",
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
               Text(
                "${userName} 👋",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              // Balance Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF2563EB),
                      Color(0xFF60A5FA),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Total Balance",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        Icon(
                          Icons.visibility_outlined,
                          color: Colors.white,
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    Text(
                      "₹ ${totalExpense.toStringAsFixed(2)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 25),

                    Divider(color: Colors.white24),

                    SizedBox(height: 15),

                    Row(
                      children: [

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children:  [
                              Text(
                                "Transactions",
                                style: TextStyle(
                                  color: Colors.white70,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "${expenses.length}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: 1,
                          height: 50,
                          color: Colors.white24,
                        ),

                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children:  [
                                Text(
                                  "Expense",
                                  style: TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  "₹ ${totalExpense.toStringAsFixed(0)}",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Month Dropdown
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "This Month",
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(width: 5),
                    Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Categories
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  _category(
                    Icons.fastfood,
                    Colors.orange,
                    "Food",
                    "₹${foodTotal.toStringAsFixed(0)}",
                  ),

                  _category(
                    Icons.flight,
                    Colors.blue,
                    "Travel",
                    "₹${travelTotal.toStringAsFixed(0)}",
                  ),

                  _category(
                    Icons.shopping_bag,
                    Colors.green,
                    "Shopping",
                    "₹${shoppingTotal.toStringAsFixed(0)}",
                  ),

                  _category(
                    Icons.local_gas_station,
                    Colors.purple,
                    "Fuel",
                    "₹${fuelTotal.toStringAsFixed(0)}",
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Recent Transactions
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Recent Transactions",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(
                      color: Color(0xFF2563EB),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: expenses.length > 3
                    ? 3
                    : expenses.length,
                itemBuilder: (context, index) {

                  final expense = expenses[index];

                  return _transactionTile(
                    getCategoryIcon(expense.category),
                    getCategoryColor(expense.category),
                    expense.title,
                    expense.category,
                    "₹${expense.amount}",
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _category(
      IconData icon,
      Color color,
      String title,
      String amount,
      ) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(title),
        Text(
          amount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _transactionTile(
      IconData icon,
      Color color,
      String title,
      String subtitle,
      String amount,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Text(
          amount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
  IconData getCategoryIcon(String category) {
    switch (category) {
      case "Food":
        return Icons.fastfood;

      case "Shopping":
        return Icons.shopping_bag;

      case "Fuel":
        return Icons.local_gas_station;

      case "Travel":
        return Icons.flight;

      default:
        return Icons.account_balance_wallet;
    }
  }
  Color getCategoryColor(String category) {
    switch (category) {
      case "Food":
        return Colors.orange;

      case "Shopping":
        return Colors.green;

      case "Fuel":
        return Colors.purple;

      case "Travel":
        return Colors.blue;

      default:
        return Colors.grey;
    }
  }
}