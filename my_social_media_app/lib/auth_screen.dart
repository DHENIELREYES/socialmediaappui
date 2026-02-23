import 'package:flutter/material.dart';
import 'home_screen.dart';

class AuthScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;
  const AuthScreen({super.key, required this.onThemeToggle});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();

  void _handleSubmit() {
    if (_emailController.text.isNotEmpty && _passwordController.text.isNotEmpty) {
      String name = isLogin ? _emailController.text.split('@')[0] : _usernameController.text;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(
            username: name,
            onThemeToggle: widget.onThemeToggle,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [
              const Icon(Icons.facebook, size: 100, color: Color(0xFF1877F2)),
              const SizedBox(height: 30),
              if (!isLogin) ...[
                _buildInput(_usernameController, "Full Name", Icons.person_outline, isDark),
                const SizedBox(height: 15),
              ],
              _buildInput(_emailController, "Email or Phone", Icons.email_outlined, isDark),
              const SizedBox(height: 15),
              _buildInput(_passwordController, "Password", Icons.lock_outline, isDark, isPassword: true),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: _handleSubmit,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: const Color(0xFF1877F2),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(isLogin ? "Log In" : "Sign Up"),
              ),
              TextButton(
                onPressed: () => setState(() => isLogin = !isLogin),
                child: Text(isLogin ? "Create New Account" : "Back to Login"),
              ),
              const Divider(height: 40),
              IconButton(
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                onPressed: widget.onThemeToggle,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String hint, IconData icon, bool isDark, {bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: isDark ? const Color(0xFF3A3B3C) : Colors.grey[100],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
    );
  }
}