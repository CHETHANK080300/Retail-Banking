// lib/presentation/pages/register/register_flow_page.dart

import 'dart:async';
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

  // Step 1: Identification & Card Info
  String _selectedIdType = 'Debit Card';
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardPinController = TextEditingController();
  final TextEditingController _nationalIdController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();

  // Step 2: OTP
  final List<TextEditingController> _otpControllers = List.generate(4, (_) => TextEditingController());
  int _otpTimerSeconds = 60;
  Timer? _timer;

  // Step 3: Set Username
  final TextEditingController _usernameController = TextEditingController();

  // Step 4: Set Password
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Step 5: Set MPIN
  final List<TextEditingController> _mpinControllers = List.generate(4, (_) => TextEditingController());

  // Step 6: Set TPIN
  final List<TextEditingController> _tpinControllers = List.generate(4, (_) => TextEditingController());

  String? _errorMessage;

  @override
  void initState() {
    super.initState();
  }

  void _startOtpTimer() {
    _otpTimerSeconds = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_otpTimerSeconds > 0) {
        setState(() => _otpTimerSeconds--);
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cardNumberController.dispose();
    _cardPinController.dispose();
    _nationalIdController.dispose();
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
      if (_cardNumberController.text.trim().isEmpty || _cardPinController.text.trim().isEmpty) {
        setState(() => _errorMessage = 'Please enter valid Card Number and Card PIN');
        return;
      }
      _startOtpTimer();
    } else if (_currentStep == 2) {
      final otp = _otpControllers.map((c) => c.text).join();
      if (otp.length < 4) {
        setState(() => _errorMessage = 'Please enter 4-digit OTP code sent to your phone');
        return;
      }
    } else if (_currentStep == 3) {
      if (_usernameController.text.trim().length < 4) {
        setState(() => _errorMessage = 'Username must be at least 4 characters');
        return;
      }
    } else if (_currentStep == 4) {
      if (_passwordController.text.length < 8) {
        setState(() => _errorMessage = 'Password must be at least 8 characters long');
        return;
      }
      if (_passwordController.text != _confirmPasswordController.text) {
        setState(() => _errorMessage = 'Passwords do not match');
        return;
      }
    } else if (_currentStep == 5) {
      final mpin = _mpinControllers.map((c) => c.text).join();
      if (mpin.length < 4) {
        setState(() => _errorMessage = 'Please enter 4-digit MPIN');
        return;
      }
    } else if (_currentStep == 6) {
      final tpin = _tpinControllers.map((c) => c.text).join();
      if (tpin.length < 4) {
        setState(() => _errorMessage = 'Please enter 4-digit TPIN');
        return;
      }

      // Complete registration in MockRepository
      final customer = MockRepository.instance.registerUser(
        fullName: _usernameController.text.trim(),
        mobile: _mobileController.text.trim().isNotEmpty ? _mobileController.text.trim() : '+962791234567',
        username: _usernameController.text.trim(),
        password: _passwordController.text,
        mpin: _mpinControllers.map((c) => c.text).join(),
      );

      Provider.of<AuthProvider>(context, listen: false).completeRegistration(customer);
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
      backgroundColor: const Color(0xFF0A1128),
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
            // Progress Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainState.spaceBetween,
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

            // Step Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: _buildStepView(),
              ),
            ),

            // Continue Button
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
                      _currentStep == 6 ? 'SUBMIT REGISTRATION' : 'CONTINUE',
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

  Widget _buildStepView() {
    switch (_currentStep) {
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Register for Iskan Mobile',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text('Select identification method to verify your account', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 24),
            Row(
              children: ['Debit Card', 'Account No', 'National ID'].map((type) {
                final isSelected = _selectedIdType == type;
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedIdType = type;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFD4AF37) : Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        type,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _cardNumberController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Card / Account Number', Icons.credit_card),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _cardPinController,
              obscureText: true,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Debit Card PIN', Icons.lock_outline),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nationalIdController,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('National ID / Passport Number', Icons.badge_outlined),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _mobileController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Mobile Number (+96279...)', Icons.phone_android),
            ),
          ],
        );

      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'OTP Verification',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text('Enter the 4-digit code sent to your registered mobile number', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainState.spaceEvenly,
              children: List.generate(4, (index) => _pinBox(_otpControllers[index])),
            ),
            const SizedBox(height: 32),
            Center(
              child: Text(
                _otpTimerSeconds > 0
                    ? 'Resend code in 00:${_otpTimerSeconds.toString().padLeft(2, '0')}'
                    : 'Didn\'t receive code?',
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),
            if (_otpTimerSeconds == 0)
              Center(
                child: TextButton(
                  onPressed: _startOtpTimer,
                  child: const Text('Resend OTP Now', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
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
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text('Create a unique username for logging into Mobile Banking.', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 28),
            TextField(
              controller: _usernameController,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Username', Icons.person_outline),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            if (_usernameController.text.length >= 4)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.check_circle, color: Colors.green, size: 18),
                    SizedBox(width: 8),
                    Text('Username is available', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
              ),
          ],
        );

      case 4:
        final pwd = _passwordController.text;
        final hasLength = pwd.length >= 8;
        final hasUpper = pwd.contains(RegExp(r'[A-Z]'));
        final hasNumber = pwd.contains(RegExp(r'[0-9]'));
        final hasSpecial = pwd.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create Password',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text('Set up a strong password to protect your account', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 28),
            TextField(
              controller: _passwordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Password', Icons.lock_outline),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _confirmPasswordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Confirm Password', Icons.lock_reset),
            ),
            const SizedBox(height: 24),
            _pwdCriteria('At least 8 characters', hasLength),
            _pwdCriteria('Include uppercase letter (A-Z)', hasUpper),
            _pwdCriteria('Include a number (0-9)', hasNumber),
            _pwdCriteria('Include special symbol (!@#\$)', hasSpecial),
          ],
        );

      case 5:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Set Mobile PIN (MPIN)',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text('Create a 4-digit PIN for quick mobile access', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainState.spaceEvenly,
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
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text('Create a 4-digit PIN to authorize transfers and bill payments', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainState.spaceEvenly,
              children: List.generate(4, (index) => _pinBox(_tpinControllers[index])),
            ),
          ],
        );

      case 7:
        return Column(
          mainAxisAlignment: MainState.center,
          children: [
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37).withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFD4AF37), width: 2),
              ),
              child: const Icon(Icons.check_circle, color: Color(0xFFD4AF37), size: 68),
            ),
            const SizedBox(height: 24),
            const Text(
              'Registration Complete!',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'Congratulations! You have successfully registered for Iskan Mobile Banking. You can now sign in using your new credentials.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade300, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 36),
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
                  'LOG IN NOW',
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

  Widget _pwdCriteria(String label, bool isValid) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(isValid ? Icons.check_circle : Icons.radio_button_unchecked, color: isValid ? Colors.green : Colors.grey, size: 16),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: isValid ? Colors.green : Colors.grey.shade400, fontSize: 12)),
        ],
      ),
    );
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
      width: 58,
      height: 62,
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        obscureText: true,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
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
