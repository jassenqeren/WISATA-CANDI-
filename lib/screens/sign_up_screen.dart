import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  // 1. Deklarasikan controller
  final TextEditingController _fullnameController =
      TextEditingController();
  final TextEditingController _usernameController =
      TextEditingController();
  final TextEditingController _passwordController =
      TextEditingController();
  String _errorText = '';
  bool _isSignedIn = false;
  bool _obscurePassword = true;

  // TODO: 1. Membuat fungsi _signUp
  void _signUp() async {
    final SharedPreferences prefs = 
      await SharedPreferences.getInstance();
    final String fullname = _fullnameController.text.trim();
    final String username = _usernameController.text.trim();
    final String password = _passwordController.text.trim();

    if (password.length <8 ||
      !password.contains(RegExp(r'[A-Z]')) ||
      !password.contains(RegExp(r'[a-z]')) ||
      !password.contains(RegExp(r'[0-9]')) ||
      !password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))){
    setState(() {
      _errorText = 'minimal 8 karakter, kombinasi [A-Z],'  
          '[a-z], [0-9], [!@#\$%^&*(),.?":{}|<>]';
        });
        return;
      }

      await prefs.setString('fullname', fullname);
      await prefs.setString('username', username);
      await prefs.setString('password', password);

      if(!mounted) return;
      Navigator.pushReplacementNamed(context, '/signin');
      
      print('***Sign Up Berhasil');
      print('Nama: $fullname');
      print('Nama Pengguna: $username');
    }

  @override
  void dispose() {
    _fullnameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }  

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 2. AppBar
      appBar: AppBar(
        title: const Text('Sign Up'),
      ),

      // 3. Body
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                // 4. TextFormField Nama Lengkap
                TextFormField(
                  controller: _fullnameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Lengkap',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                // 5. TextFormField Nama Pengguna
                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Pengguna',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                // 6. TextFormField Kata Sandi
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Kata Sandi',
                    errorText: _errorText.isNotEmpty
                        ? _errorText
                        : null,
                    border: const OutlineInputBorder(),

                    // Ikon mata
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  ),
                  obscureText: _obscurePassword,
                ),

                const SizedBox(height: 20),

                // 7. Tombol Sign Up
                ElevatedButton(
                  onPressed: _signUp,
                  child: const Text('Sign Up'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
