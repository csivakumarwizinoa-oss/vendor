import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:vendor/home/home.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() => _currentStep++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const SizedBox(height: 16),
        Text(
          "Sign Up",
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          "Step ${_currentStep + 1} of 3",
          style: const TextStyle(color: Colors.redAccent),
        ),
        const SizedBox(height: 16),
        LinearProgressIndicator(
          value: (_currentStep + 1) / 3,
          color: Colors.redAccent,
          backgroundColor: Colors.redAccent.withOpacity(0.2),
          minHeight: 4,
          borderRadius: BorderRadius.circular(50),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildBusinessInfoStep() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Icon(Icons.apartment, size: 60, color: Colors.redAccent),
          const SizedBox(height: 16),
          const Text(
            "Business Information",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            "Tell Us About Your Business To Get Started",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _buildTextField("Business Name"),
          _buildDropdown("Categories", ["Restaurant", "Retail", "Services"]),
          _buildTextField("Business Address"),
          _buildTextField("City"),
          const SizedBox(height: 24),
          _buildContinueButton(),
        ],
      ),
    );
  }

  Widget _buildUploadDocumentsStep() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Icon(Icons.file_present, size: 60, color: Colors.redAccent),
          const SizedBox(height: 16),
          const Text(
            "Upload Documents",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            "Please Upload The Required Business Documents",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _buildUploadBox("CR Document *"),
          const SizedBox(height: 12),
          _buildUploadBox("VAT Certificate (Optional)"),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.redAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "Document Requirements\nAll documents must be clear, legible, and in PDF or JPG format. Max file size is 10MB.",
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
          const SizedBox(height: 24),
          _buildContinueButton(),
        ],
      ),
    );
  }

  Widget _buildBankingInfoStep() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Icon(Icons.account_balance, size: 60, color: Colors.redAccent),
          const SizedBox(height: 16),
          const Text(
            "Banking Information",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            "Connect Your Business Bank Account",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _buildTextField("Bank Name"),
          _buildTextField("Account Holder Name"),
          _buildTextField("IBAN Number"),
          _buildTextField("Account Number"),
          _buildDropdown("Account Type", ["Savings", "Current"]),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.redAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "🔒 Secure Connection\nYour banking information is encrypted and secure.",
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Continueee"),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        items:
            items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
        onChanged: (_) {},
      ),
    );
  }

  Widget _buildUploadBox(String label) {
    return GestureDetector(
      onTap: () {
        // Implement file picker
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.redAccent, style: BorderStyle.solid),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            const Icon(Icons.upload_file, color: Colors.redAccent, size: 30),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(color: Colors.redAccent)),
            const SizedBox(height: 4),
            const Text("Choose File", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return ElevatedButton(
      onPressed: _nextStep,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text("Continue"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildBusinessInfoStep(),
                  _buildUploadDocumentsStep(),
                  _buildBankingInfoStep(),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "By continuing, you agree to our Terms of Service and Privacy Policy",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
