import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/expense_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() =>
      _AddExpenseScreenState();
}

class _AddExpenseScreenState
    extends State<AddExpenseScreen> {

  final titleController =
  TextEditingController();

  final amountController =
  TextEditingController();

  final notesController =
  TextEditingController();

  String selectedCategory = "Food";

  String selectedDate =
  DateTime.now().toString().split(' ')[0];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          "Add Expense",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// Expense Icon
            Container(
              height: 90,
              width: 90,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFF9A5A),
                    Color(0xFFFF6B6B),
                  ],
                ),
              ),
              child: const Icon(
                Icons.account_balance_wallet_outlined,
                color: Colors.white,
                size: 40,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              "Add Expense",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 30),

            /// Title
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Title",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Enter title",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Amount
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Amount",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "₹ 0.00",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Category
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Category",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  border: InputBorder.none,
                ),
                value: selectedCategory,
                items: const [
                  DropdownMenuItem(
                    value: "Food",
                    child: Text("Food"),
                  ),
                  DropdownMenuItem(
                    value: "Travel",
                    child: Text("Travel"),
                  ),
                  DropdownMenuItem(
                    value: "Shopping",
                    child: Text("Shopping"),
                  ),
                  DropdownMenuItem(
                    value: "Fuel",
                    child: Text("Fuel"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value!;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            /// Date
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Date",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              readOnly: true,
              decoration: InputDecoration(
                hintText: "14 May 2024",
                suffixIcon: const Icon(
                  Icons.calendar_month_outlined,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Notes
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Notes (Optional)",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: notesController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Add a note",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// Save Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () async {
                  print("Save button clicked");
                  if (titleController.text.isEmpty ||
                      amountController.text.isEmpty) {

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Please fill all fields",
                        ),
                      ),
                    );
                    return;
                  }

                  final prefs =
                  await SharedPreferences.getInstance();

                  String userEmail =
                      prefs.getString("email") ?? "";

                  final expense = ExpenseModel(
                    title: titleController.text,
                    amount: double.parse(
                      amountController.text,
                    ),
                    category: selectedCategory,
                    date: selectedDate,
                    notes: notesController.text,
                    userEmail: userEmail,
                  );

                  await DatabaseHelper.instance
                      .insertExpense(expense);
                  final expenses =
                  await DatabaseHelper.instance.getExpenses();

                  print("========== DATABASE DATA ==========");

                  for (var expense in expenses) {
                    print(
                      "${expense.id} | ${expense.title} | ${expense.amount} | ${expense.category} | ${expense.userEmail}",
                    );
                  }

                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Expense Saved Successfully",
                      ),
                    ),
                  );

                  titleController.clear();
                  amountController.clear();
                  notesController.clear();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Save Expense",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}