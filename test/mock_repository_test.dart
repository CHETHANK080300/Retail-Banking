// test/mock_repository_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:retail_banking/data/repositories/mock_repository.dart';

void main() {
  group('MockRepository Tests', () {
    test('Authenticate valid user khalid.m', () {
      final customer = MockRepository.instance.authenticateUser('khalid.m', 'Demo@123');
      expect(customer, isNotNull);
      expect(customer?.customerId, equals('CUST100004'));
      expect(customer?.persona, equals('EDGE_HNI'));
    });

    test('Authenticate valid MPIN 4567', () {
      final customer = MockRepository.instance.authenticateMPIN('4567');
      expect(customer, isNotNull);
      expect(customer?.firstName, equals('Khalid'));
    });

    test('Fetch accounts and transactions for customer CUST100004', () {
      final accounts = MockRepository.instance.getAccountsForCustomer('CUST100004');
      expect(accounts, isNotEmpty);
      expect(accounts.first.accountType, contains('Wealth Checking'));

      final txs = MockRepository.instance.getTransactionsForAccount(accounts.first.accountId);
      expect(txs, isNotEmpty);
    });
  });
}
