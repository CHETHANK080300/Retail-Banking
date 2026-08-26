// lib/presentation/pages/register/register_flow_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/services/auth_provider.dart';
import '../../../data/repositories/mock_repository.dart';
import '../login/login_page.dart';

class RegisterFlowPage extends StatefulWidget {
  const RegisterFlowPage({super.key});

  @override
  State<RegisterFlowPage> createState() => _RegisterFlowPageState();
}

class _RegisterFlowPageState extends State<RegisterFlowPage> {
  int _currentStep = 1;

  // Step 1 Form Data
  final TextEditingController _accountOrCardController = TextEditingController();
  final TextEditingController _idNumberController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();

  // Step 2 OTP
  final List<TextEditingController> _otpControllers = List.generate(4, (_) => TextEditingController(text: '1'));

  // Step 3 Username
  final TextEditingController _usernameController = TextEditingController();

  // Step 4 Password
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Step 5 MPIN
  final List<TextEditingController> _mpinControllers = List.generate(4, (_) => TextEditingController(text: '1'));

  // Step 6 TPIN
  final List<TextEditingController> _tpinControllers = List.generate(4, (_) => TextEditingController(text: '2'));

  String? _errorMessage;

  @override
  void dispose() {
    _accountOrCardController.dispose();
    _idNumberController.dispose();
    _mobileController.dispose();
    for (var c in _otpControllers) {
      c.dispose();
    }
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    for (var c in _mpinControllers) {
      c.dispose();
    }
    for (var c in _tpinControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _nextStep() {
    setState(() => _errorMessage = null);

    if (_currentStep == 1) {
      if (_accountOrCardController.text.trim().isEmpty || _mobileController.text.trim().isEmpty) {
        setState(() => _errorMessage = 'Please complete required account and mobile number fields');
        return;
      }
    } else if (_currentStep == 3) {
      if (_usernameController.text.trim().length < 4) {
        setState(() => _errorMessage = 'Username must be at least 4 characters long');
        return;
      }
    } else if (_currentStep == 4) {
      if (_passwordController.text.length < 6) {
        setState(() => _errorMessage = 'Password must be at least 6 characters long');
        return;
      }
      if (_passwordController.text != _confirmPasswordController.text) {
        setState(() => _errorMessage = 'Passwords do not match');
        return;
      }
    } else if (_currentStep == 6) {
      // Complete registration logic
      final newCustomer = MockRepository.instance.registerUser(
        fullName: _usernameController.text.trim().isNotEmpty ? _usernameController.text.trim() : 'New Registered User',
        mobile: _mobileController.text.trim().isNotEmpty ? _mobileController.text.trim() : '+96279999888',
        username: _usernameController.text.trim(),
        password: _passwordController.text,
        mpin: _mpinControllers.map((c) => c.text).join(),
      );

      Provider.of<AuthProvider>(context, listen: false).completeRegistration(newCustomer);
    }

    setState(() {
      _currentStep++;
    });
  }

  void _prevStep() {
    if (_currentStep > 1) {
      setState(() {
        _errorMessage = null;
        _currentStep--;
      });
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: _prevStep,
        ),
        title: Image.asset(
          'assets/logo-icon.png',
          height: 32,
          errorBuilder: (context, error, stackTrace) => const SizedBox(),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header Progress Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainStateAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'STEP $_currentStep OF 7',
                        style: const TextStyle(
                          color: Color(0xFFD4AF37),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          letterSpacing: 1.0,
                        ),
                      ),
                      Text(
                        '${((_currentStep / 7) * 100).toInt()}% Completed',
                        style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: _currentStep / 7,
                      backgroundColor: Colors.white.withOpacity(0.1),
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),

            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.shade400),
                  ),
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.redAccent, fontSize: 13),
                  ),
                ),
              ),

            // Main Step Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: _buildStepContent(),
              ),
            ),

            // Bottom Navigation
            if (_currentStep < 7)
              Padding(
                padding: const EdgeInsets.all(24),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _nextStep,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD4AF37),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _currentStep == 6 ? 'COMPLETE REGISTRATION' : 'CONTINUE',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Account Verification',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Enter your Account or Debit Card details to start registration.', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 28),
            TextField(
              controller: _accountOrCardController,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Account or Debit Card Number', Icons.credit_card),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _idNumberController,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('National ID / Passport Number', Icons.badge_outlined),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _mobileController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Registered Mobile Number (+962...)', Icons.phone_android),
            ),
          ],
        );

      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'OTP Verification',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('We have sent a 4-digit verification code to ${_mobileController.text.isNotEmpty ? _mobileController.text : "your registered mobile"}', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainStateAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) => _pinBox(_otpControllers[index])),
            ),
            const SizedBox(height: 28),
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text('Resend Code in 00:45', style: TextStyle(color: Color(0xFFD4AF37))),
              ),
            ),
          ],
        );

      case 3:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Set Your Username',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Choose a unique username for logging into Mobile Banking.', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 28),
            TextField(
              controller: _usernameController,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Desired Username', Icons.person_outline),
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Icon(Icons.check_circle_outline, color: Colors.green, size: 16),
                SizedBox(width: 6),
                Text('Username is available', style: TextStyle(color: Colors.green, fontSize: 13)),
              ],
            ),
          ],
        );

      case 4:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create Password',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Ensure password contains letters, numbers & special symbols.', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 28),
            TextField(
              controller: _passwordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Password', Icons.lock_outline),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _confirmPasswordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Confirm Password', Icons.lock_reset),
            ),
          ],
        );

      case 5:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Set Mobile PIN (MPIN)',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Create a 4-digit PIN for fast mobile login.', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainStateAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) => _pinBox(_mpinControllers[index])),
            ),
          ],
        );

      case 6:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Set Transaction PIN (TPIN)',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Create a 4-digit PIN to authorize monetary transactions.', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainStateAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) => _pinBox(_tpinControllers[index])),
            ),
          ],
        );

      case 7:
        return Column(
          mainAxisAlignment: MainStateAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: const Icon(Icons.check_circle, color: Colors.green, size: 70),
            ),
            const SizedBox(height: 24),
            const Text(
              'Registration Successful!',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'Your mobile banking account has been successfully created. You can now login using your credentials.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade300, fontSize: 15, height: 1.4),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4AF37),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'PROCEED TO LOGIN',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        );

      default:
        return const SizedBox();
    }
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.grey.shade400),
      prefixIcon: Icon(icon, color: const Color(0xFFD4AF37)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD4AF37)),
      ),
    );
  }

  Widget _pinBox(TextEditingController controller) {
    return SizedBox(
      width: 55,
      height: 60,
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        obscureText: true,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          counterText: '',
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD4AF37), width: 2),
          ),
        ),
      ),
    );
  }
}
