import 'package:flutter/material.dart';

enum Role { student, administrator }

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _adminPasswordController = TextEditingController();
  bool _loading = false;
  Role _role = Role.student;

  static const Color _brand = Color(0xFF9C4DFF);

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _usernameController.dispose();
    _adminPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!mounted) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => _loading = false);

    final username = _usernameController.text.trim();
    final password = _role == Role.administrator ? _adminPasswordController.text : _passwordController.text;

    if (_role == Role.administrator) {
      if (username == 'admin' && password == 'admin123') {
        Navigator.of(context).pushReplacementNamed('/admin');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid administrator credentials')));
      }
    } else {
      // Student login: username / password 'student' / 'student123'
      if (username == 'student' && password == 'student123') {
        Navigator.of(context).pushReplacementNamed('/student');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid student credentials')));
      }
    }
  }

  // Email/password validators removed — using username/password fields now.

  InputDecoration _fieldDecoration({required String label, IconData? icon}) {
    return InputDecoration(
      labelText: label,
      hintText: label == 'Email' ? 'user@example.com' : null,
      prefixIcon: icon == null ? null : Icon(icon, size: 20),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: _brand),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 12.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 28.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Sanction',
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.grey[900]),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'POD Office Sanction & Hour Management System',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 18),
                      // Both roles use username/password fields; admin uses admin-specific password controller
                      TextFormField(
                        controller: _usernameController,
                        decoration: _fieldDecoration(label: 'Username', icon: Icons.person),
                        validator: (v) => (v == null || v.isEmpty) ? 'Enter username' : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _role == Role.administrator ? _adminPasswordController : _passwordController,
                        obscureText: true,
                        decoration: _fieldDecoration(label: 'Password', icon: Icons.lock),
                        validator: (v) => (v == null || v.isEmpty) ? 'Enter password' : null,
                      ),
                      const SizedBox(height: 14),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Role', style: TextStyle(color: Colors.grey[700])),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () => setState(() => _role = Role.student),
                              child: Row(
                                children: [
                                  Radio<Role>(
                                    value: Role.student,
                                    groupValue: _role,
                                    activeColor: _brand,
                                    onChanged: (v) => setState(() => _role = v!),
                                  ),
                                  const SizedBox(width: 4),
                                  const Text('Student'),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              onTap: () => setState(() => _role = Role.administrator),
                              child: Row(
                                children: [
                                  Radio<Role>(
                                    value: Role.administrator,
                                    groupValue: _role,
                                    activeColor: _brand,
                                    onChanged: (v) => setState(() => _role = v!),
                                  ),
                                  const SizedBox(width: 4),
                                  const Text('Administrator'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _loading ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _brand,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                            elevation: 0,
                          ),
                          child: _loading
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : const Text('Login', style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Forgot password tapped')));
                        },
                        child: const Text('Forgot password?'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
