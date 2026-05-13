import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();
  final TextEditingController _passwordController =TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _levelController.dispose();
    _rankController.dispose();
    _jobController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F), // ← hitam
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 48),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                const Text(
                  "Guard's Identification Check",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2979FF), 
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 60,
                  height: 3,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2979FF),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 40),


                _buildLabel('State Your Name'),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _nameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: _inputDecoration('Identify yourself, traveler..'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                _buildLabel('Level of Attainment'),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _levelController,
                  style: const TextStyle(color: Colors.white),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: _inputDecoration('Show us the fruits of your labor...'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Level tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                _buildLabel('Guild Rank'),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _rankController,
                  style: const TextStyle(color: Colors.white),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
                  ],
                  decoration: _inputDecoration('What is your place among the adventurers?'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Rank tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                _buildLabel('Job Class'),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _jobController,
                  style: const TextStyle(color: Colors.white),
                  decoration: _inputDecoration('Tell us your path to glory...'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Job tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 48),

                _buildLabel('Secret Password'),
const SizedBox(height: 6),

TextFormField(
  controller: _passwordController,
  obscureText: true,
  style: const TextStyle(color: Colors.white),

  decoration: _inputDecoration(
    'Minimum 8 characters',
  ),

  validator: (value) {

    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }

    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }

    return null;
  },
),

const SizedBox(height: 24),
                Center(
                  child: SizedBox(
                    width: 220,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2979FF), 
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 6,
                        shadowColor: const Color(0xFF2979FF).withOpacity(0.4),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.pushReplacementNamed(
                            context,
                            '/home',
                            arguments: {
                              'name': _nameController.text,
                              'level': _levelController.text,
                              'rank': _rankController.text,
                              'job': _jobController.text,
                            },
                          );
                        }
                      },
                      child: const Text(
                        'Access the Guild',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

 
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF90CAF9), 
        fontWeight: FontWeight.bold,
        fontSize: 13,
        letterSpacing: 0.5,
      ),
    );
  }


  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.white.withOpacity(0.25), fontSize: 13),
      filled: true,
      fillColor: const Color(0xFF12121A), 
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF1E3A5F), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF1E3A5F), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF2979FF), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }
}