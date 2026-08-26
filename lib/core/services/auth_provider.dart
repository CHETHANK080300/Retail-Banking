// lib/core/services/auth_provider.dart

import 'package:flutter/material.dart';
import '../../domain/models/customer.dart';
import '../../data/repositories/mock_repository.dart';

class AuthProvider extends ChangeNotifier {
  Customer? _currentCustomer;

  Customer? get currentCustomer => _currentCustomer;
  bool get isLoggedIn => _currentCustomer != null;

  AuthProvider() {
    // Default logged in user for testing if needed or null
    _currentCustomer = MockRepository.instance.authenticateUser("khalid.m", "Demo@123");
  }

  bool loginWithUsername(String username, String password) {
    final customer = MockRepository.instance.authenticateUser(username, password);
    if (customer != null) {
      _currentCustomer = customer;
      notifyListeners();
      return true;
    }
    return false;
  }

  bool loginWithMPIN(String mpin) {
    final customer = MockRepository.instance.authenticateMPIN(mpin);
    if (customer != null) {
      _currentCustomer = customer;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _currentCustomer = null;
    notifyListeners();
  }

  void completeRegistration(Customer customer) {
    _currentCustomer = customer;
    notifyListeners();
  }
}
