class ExpenseModel {
  int? id;
  String title;
  double amount;
  String category;
  String date;
  String notes;
  String userEmail;

  ExpenseModel({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.notes,
    required this.userEmail,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category,
      'date': date,
      'notes': notes,
      'userEmail': userEmail,
    };
  }

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      date: map['date'],
      notes: map['notes'],
      userEmail: map['userEmail'] ?? "",
    );
  }
}