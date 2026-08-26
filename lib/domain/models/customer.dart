// lib/domain/models/customer.dart

class Customer {
  final String customerId;
  final String username;
  final String password;
  final String mpin;
  final String name;
  final String firstName;
  final String lastName;
  final int age;
  final String persona;
  final String segment;
  final String email;
  final String mobile;
  final String? profileImage;
  final bool personalBanking;
  final bool businessBanking;
  final List<String> entitlements;

  Customer({
    required this.customerId,
    required this.username,
    required this.password,
    required this.mpin,
    required this.name,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.persona,
    required this.segment,
    required this.email,
    required this.mobile,
    this.profileImage,
    required this.personalBanking,
    required this.businessBanking,
    required this.entitlements,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      customerId: json['customerId'] ?? '',
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      mpin: json['mpin'] ?? '',
      name: json['name'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      age: json['age'] ?? 0,
      persona: json['persona'] ?? '',
      segment: json['segment'] ?? '',
      email: json['email'] ?? '',
      mobile: json['mobile'] ?? '',
      profileImage: json['profileImage'],
      personalBanking: json['personalBanking'] ?? true,
      businessBanking: json['businessBanking'] ?? false,
      entitlements: List<String>.from(json['entitlements'] ?? []),
    );
  }
}
