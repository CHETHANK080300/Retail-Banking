// lib/domain/models/account.dart

class Account {
  final String accountId;
  final String accountNumber;
  final String iban;
  final String customerId;
  final String accountType; // e.g., CURRENT, SAVINGS
  final String nickname;
  final String currency;
  final double availableBalance;
  final double currentBalance;
  final bool isPrimary;
  final String status;

  Account({
    required this.accountId,
    required this.accountNumber,
    required this.iban,
    required this.customerId,
    required this.accountType,
    required this.nickname,
    required this.currency,
    required this.availableBalance,
    required this.currentBalance,
    required this.isPrimary,
    required this.status,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      accountId: json['accountId'] ?? '',
      accountNumber: json['accountNumber'] ?? '',
      iban: json['iban'] ?? '',
      customerId: json['customerId'] ?? '',
      accountType: json['accountType'] ?? 'CURRENT',
      nickname: json['nickname'] ?? '',
      currency: json['currency'] ?? 'JOD',
      availableBalance: (json['availableBalance'] as num?)?.toDouble() ?? 0.0,
      currentBalance: (json['currentBalance'] as num?)?.toDouble() ?? 0.0,
      isPrimary: json['isPrimary'] ?? false,
      status: json['status'] ?? 'ACTIVE',
    );
  }
}
