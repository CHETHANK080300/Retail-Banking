// lib/data/repositories/mock_repository.dart

import '../../domain/models/customer.dart';
import '../../domain/models/user_story.dart';
import '../../domain/models/account.dart';
import '../../domain/models/transaction.dart';

class MockRepository {
  static final MockRepository instance = MockRepository._internal();
  MockRepository._internal();

  final List<Customer> _customers = [
    Customer(
      customerId: "CUST100001",
      username: "ahmad.k",
      password: "Demo@123",
      mpin: "1234",
      name: "Ahmad Khalil",
      firstName: "Ahmad",
      lastName: "Khalil",
      age: 35,
      persona: "RETAIL_MASS",
      segment: "Retail Mass",
      email: "ahmad.khalil@example.com",
      mobile: "+962790000001",
      personalBanking: true,
      businessBanking: false,
      entitlements: ["ACCOUNTS", "SAVINGS", "DEPOSITS", "LOANS", "TRANSFERS"],
    ),
    Customer(
      customerId: "CUST100004",
      username: "khalid.m",
      password: "Demo@123",
      mpin: "4567",
      name: "Khalid Mansour",
      firstName: "Khalid",
      lastName: "Mansour",
      age: 48,
      persona: "EDGE_HNI",
      segment: "Affluent / HNI",
      email: "khalid.mansour@example.com",
      mobile: "+962790000004",
      personalBanking: true,
      businessBanking: false,
      entitlements: ["ACCOUNTS", "SAVINGS", "DEPOSITS", "LOANS", "TRANSFERS", "PRIORITY_SERVICE", "RM_CONTACT"],
    ),
  ];

  final List<UserStory> _stories = [
    UserStory(
      id: "STORY001",
      title: "Bank Smarter",
      description: "Manage your accounts, cards and payments from one secure place.",
      image: "assets/stories/walkthrough1.jpeg",
      action: "Explore",
    ),
    UserStory(
      id: "STORY002",
      title: "Send Money Instantly",
      description: "Transfer funds quickly and securely whenever you need.",
      image: "assets/stories/walkthrough2.jpeg",
      action: "Learn More",
    ),
    UserStory(
      id: "STORY003",
      title: "Build Your Financial Future",
      description: "Track your savings, spending and financial goals.",
      image: "assets/stories/walkthrough3.jpeg",
      action: "Explore",
    ),
    UserStory(
      id: "STORY004",
      title: "Rewards Designed For You",
      description: "Discover personalized offers and rewards.",
      image: "assets/stories/walkthrough4.jpeg",
      action: "View Offers",
    ),
  ];

  final List<Account> _accounts = [
    Account(
      accountId: "ACC001",
      accountNumber: "7820 4910 3381 01",
      iban: "JO94CBJO000000000078204910338101",
      customerId: "CUST100004",
      accountType: "VIP Wealth Checking",
      nickname: "Primary Wealth Account",
      currency: "JOD",
      availableBalance: 128500.75,
      currentBalance: 128500.75,
      isPrimary: true,
      status: "ACTIVE",
    ),
    Account(
      accountId: "ACC002",
      accountNumber: "7820 4910 3381 02",
      iban: "JO94CBJO000000000078204910338102",
      customerId: "CUST100004",
      accountType: "High Yield Savings",
      nickname: "Global Investment Reserve",
      currency: "USD",
      availableBalance: 350000.00,
      currentBalance: 350000.00,
      isPrimary: false,
      status: "ACTIVE",
    ),
  ];

  final List<BankTransaction> _transactions = [
    BankTransaction(
      transactionId: "TX1001",
      accountId: "ACC001",
      date: "Today, 10:45 AM",
      description: "Dividend Yield Payout - Capital Fund",
      amount: 4250.00,
      currency: "JOD",
      type: "CREDIT",
      category: "Investments",
      merchantName: "Global Wealth Mgmt",
    ),
    BankTransaction(
      transactionId: "TX1002",
      accountId: "ACC001",
      date: "Yesterday",
      description: "Concierge Luxury Dining",
      amount: 320.50,
      currency: "JOD",
      type: "DEBIT",
      category: "Lifestyle",
      merchantName: "The Grand Restaurant",
    ),
    BankTransaction(
      transactionId: "TX1003",
      accountId: "ACC001",
      date: "24 Aug 2026",
      description: "International Wire Transfer",
      amount: 15000.00,
      currency: "JOD",
      type: "DEBIT",
      category: "Transfers",
      merchantName: "Overseas Partners",
    ),
  ];

  List<UserStory> getStories() => _stories;

  Customer? authenticateUser(String username, String password) {
    try {
      return _customers.firstWhere(
        (c) => (c.username.toLowerCase() == username.toLowerCase() || c.email.toLowerCase() == username.toLowerCase()) && c.password == password,
      );
    } catch (_) {
      return null;
    }
  }

  Customer? authenticateMPIN(String mpin) {
    try {
      return _customers.firstWhere((c) => c.mpin == mpin);
    } catch (_) {
      return null;
    }
  }

  List<Account> getAccountsForCustomer(String customerId) {
    return _accounts.where((a) => a.customerId == customerId).toList();
  }

  List<BankTransaction> getTransactionsForAccount(String accountId) {
    return _transactions.where((t) => t.accountId == accountId).toList();
  }

  Customer registerUser({
    required String fullName,
    required String mobile,
    required String username,
    required String password,
    required String mpin,
  }) {
    final newCustomer = Customer(
      customerId: "CUST${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}",
      username: username,
      password: password,
      mpin: mpin,
      name: fullName,
      firstName: fullName.split(' ').first,
      lastName: fullName.split(' ').length > 1 ? fullName.split(' ').last : '',
      age: 30,
      persona: "RETAIL_MASS",
      segment: "Retail Mass",
      email: "$username@example.com",
      mobile: mobile,
      personalBanking: true,
      businessBanking: false,
      entitlements: ["ACCOUNTS", "SAVINGS", "TRANSFERS"],
    );
    _customers.add(newCustomer);
    _accounts.add(
      Account(
        accountId: "ACC_${newCustomer.customerId}",
        accountNumber: "9900 ${DateTime.now().millisecondsSinceEpoch.toString().substring(5, 9)} 001",
        iban: "JO94CBJO0000000000990012345678",
        customerId: newCustomer.customerId,
        accountType: "Standard Checking",
        nickname: "Primary Account",
        currency: "JOD",
        availableBalance: 1000.00,
        currentBalance: 1000.00,
        isPrimary: true,
        status: "ACTIVE",
      ),
    );
    return newCustomer;
  }
}
