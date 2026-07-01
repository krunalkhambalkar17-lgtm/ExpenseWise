import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../database/database_helper.dart';
import '../models/expense_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() =>
      _AnalyticsScreenState();
}

class _AnalyticsScreenState
    extends State<AnalyticsScreen> {
  List<FlSpot> monthlySpots = [];
  double maxY = 1000;
  List<ExpenseModel> expenses = [];

  double totalExpense = 0;

  double foodTotal = 0;
  double travelTotal = 0;
  double shoppingTotal = 0;
  double fuelTotal = 0;

  @override
  void initState() {
    super.initState();
    loadAnalyticsData();
  }

  Future<void> loadAnalyticsData() async {

    final prefs =
    await SharedPreferences.getInstance();

    String userEmail =
        prefs.getString("email") ?? "";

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

      switch (expense.category.toLowerCase()) {

        case "food":
          food += expense.amount;
          break;

        case "travel":
          travel += expense.amount;
          break;

        case "shopping":
          shopping += expense.amount;
          break;

        case "fuel":
          fuel += expense.amount;
          break;
      }
    }

    List<FlSpot> spots = [];

    double highestAmount = 0;

    for (int i = 0; i < data.length; i++) {

      spots.add(
        FlSpot(
          (i + 1).toDouble(),
          data[i].amount,
        ),
      );

      if (data[i].amount > highestAmount) {
        highestAmount = data[i].amount;
      }
    }


    spots.sort(
          (a, b) => a.x.compareTo(b.x),
    );

    print(
        "Monthly Spots Count = ${spots.length}");

    for (var spot in spots) {
      print(
          "X=${spot.x} Y=${spot.y}");
    }

    setState(() {

      expenses = data;

      totalExpense = total;

      foodTotal = food;
      travelTotal = travel;
      shoppingTotal = shopping;
      fuelTotal = fuel;

      monthlySpots = spots;

      maxY = highestAmount == 0
          ? 1000
          : highestAmount + 500;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Analytics",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "This Month",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// Total Expense Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF2563EB),
                      Color(0xFF60A5FA),
                    ],
                  ),
                ),
                child:  Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total Expense",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.account_balance_wallet,
                          color: Colors.white,
                          size: 28,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "₹ ${totalExpense.toStringAsFixed(0)}",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "+18% from last month",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Expenses by Category",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 15),

              /// Pie Chart Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.10),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children: [

                    SizedBox(
                      height: 170,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [

                          PieChart(
                            PieChartData(
                              sectionsSpace: 3,
                              centerSpaceRadius: 55,
                              sections: [
                                PieChartSectionData(
                                  value: foodTotal == 0 ? 1 : foodTotal,
                                  color: Colors.orange,
                                  radius: 28,
                                  showTitle: false,
                                ),

                                PieChartSectionData(
                                  value: shoppingTotal == 0 ? 1 : shoppingTotal,
                                  color: Colors.blue,
                                  radius: 28,
                                  showTitle: false,
                                ),

                                PieChartSectionData(
                                  value: travelTotal == 0 ? 1 : travelTotal,
                                  color: Colors.green,
                                  radius: 28,
                                  showTitle: false,
                                ),

                                PieChartSectionData(
                                  value: fuelTotal == 0 ? 1 : fuelTotal,
                                  color: Colors.purple,
                                  radius: 28,
                                  showTitle: false,
                                ),
                              ],
                            ),
                          ),

                           Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Total",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "₹ ${totalExpense.toStringAsFixed(0)}",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 25,
                      runSpacing: 10,
                      children: [
                        _LegendItem(
                          color: Colors.orange,
                          title: "Food",
                          percent: "₹${foodTotal.toStringAsFixed(0)}",
                        ),

                        _LegendItem(
                          color: Colors.blue,
                          title: "Shopping",
                          percent: "₹${shoppingTotal.toStringAsFixed(0)}",
                        ),

                        _LegendItem(
                          color: Colors.green,
                          title: "Travel",
                          percent: "₹${travelTotal.toStringAsFixed(0)}",
                        ),

                        _LegendItem(
                          color: Colors.purple,
                          title: "Fuel",
                          percent: "₹${fuelTotal.toStringAsFixed(0)}",
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Monthly Trend",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 15),

              /// Trend Graph Card
              Container(
                height: 300,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children: [

                    const Text(
                      "Monthly Expense Trend",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Expanded(
                      child: Center(
                        child: LineChart(
                            LineChartData(
                              minX: 1,
                              maxX: 5,
                              minY: 0,
                              maxY: 3000,

                              gridData: FlGridData(show: true),

                              borderData: FlBorderData(show: false),

                              titlesData: FlTitlesData(
                                topTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 40,
                                  ),
                                ),
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 1,
                                    getTitlesWidget: (value, meta) {
                                      return Text("E${value.toInt()}");
                                    },
                                  ),
                                ),
                              ),

                              lineBarsData: [
                                LineChartBarData(
                                  spots: const [
                                    FlSpot(1, 230),
                                    FlSpot(2, 1200),
                                    FlSpot(3, 500),
                                    FlSpot(4, 2500),
                                  ],
                                  isCurved: true,
                                  color: Colors.blue,
                                  barWidth: 4,
                                  dotData: const FlDotData(show: true),
                                  belowBarData: BarAreaData(
                                    show: true,
                                    color: Colors.blue.withOpacity(0.15),
                                  ),
                                ),
                              ],
                            )
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "+18% compared to last month",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  static Widget _categoryItem(
      Color color,
      String title,
      String percent,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [

          CircleAvatar(
            radius: 5,
            backgroundColor: color,
          ),

          const SizedBox(width: 8),

          SizedBox(
            width: 75,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
              ),
            ),
          ),

          Text(
            percent,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
class _LegendItem extends StatelessWidget {
  final Color color;
  final String title;
  final String percent;

  const _LegendItem({
    required this.color,
    required this.title,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 5,
          backgroundColor: color,
        ),
        const SizedBox(width: 6),
        Text(
          "$title  $percent",
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}