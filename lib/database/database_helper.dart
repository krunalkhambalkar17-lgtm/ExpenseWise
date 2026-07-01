import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/expense_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance =
  DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('expensewise.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();

    final path = join(
      dbPath,
      filePath,
    );

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
    );
  }

  Future _createDB(
      Database db,
      int version,
      ) async {
     await db.execute('''
        CREATE TABLE expenses(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        date TEXT NOT NULL,
        notes TEXT,
        userEmail TEXT NOT NULL
    )
    ''');
  }

  /// Insert Expense
  Future<int> insertExpense(
      ExpenseModel expense,
      ) async {
    final db = await database;

    return await db.insert(
      'expenses',
      expense.toMap(),
    );
  }

  /// Get All Expenses
  Future<List<ExpenseModel>> getExpenses() async {
    final db = await database;

    final result = await db.query(
      'expenses',
      orderBy: 'id DESC',
    );

    return result
        .map(
          (json) => ExpenseModel.fromMap(json),
    )
        .toList();
  }
  Future<List<ExpenseModel>> getExpensesByUser(
      String email) async {

    final db = await database;

    final result = await db.query(
      'expenses',
      where: 'userEmail = ?',
      whereArgs: [email],
      orderBy: 'id DESC',
    );

    return result
        .map(
          (json) =>
          ExpenseModel.fromMap(json),
    )
        .toList();
  }

  /// Delete Expense
  Future<int> deleteExpense(int id) async {
    final db = await database;

    return await db.delete(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Update Expense
  Future<int> updateExpense(
      ExpenseModel expense,
      ) async {
    final db = await database;

    return await db.update(
      'expenses',
      expense.toMap(),
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }
}