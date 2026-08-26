// lib/domain/models/transaction.dart

class BankTransaction {
  final String transactionId;
  final String accountId;
  final String date;
  final String description;
  final double amount;
  final String currency;
  final String type; // CREDIT or DEBIT
  final String category;
  final String merchantName;

  BankTransaction({
    required this.transactionId,
    required this.accountId,
    required this.date,
    required this.description,
    required this.amount,
    required this.currency,
    required this.type,
    required this.category,
    required this.merchantName,
  });

  factory BankTransaction.fromJson(Map<String, dynamic> json) {
    return BankTransaction(
      transactionId: json['transactionId'] ?? '',
      accountId: json['accountId'] ?? '',
      date: json['date'] ?? '',
      description: json['description'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] ?? 'JOD',
      type: json['type'] ?? 'DEBIT',
      category: json['category'] ?? 'General',
      merchantName: json['merchantName'] ?? '',
    );
  }
}
