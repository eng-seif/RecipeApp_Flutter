import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:recipeapp/screens/login.dart';
import 'package:recipeapp/services/api_services.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void onLogin() async {
    bool success = await ApiServices.Register(
      _nameController.text.trim(),
      _usernameController.text.trim(),
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: success
            ? Text("Regisetr successfuly")
            : Text("Register Failed"),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );

    success
        ? Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginPage()),
          )
        : "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          width: 300,
          height: 400,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                blurRadius: 0.5,
                offset: Offset(0.5, 0.9),
              ),
            ],
          ),
          child: Column(
            spacing: 20,
            children: [
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: "Enter name",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_add_alt_rounded),
                ),
              ),
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  hintText: "Enter Username or name",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),

              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  hintText: "Enter password",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                obscureText: true,
              ),

              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  hintText: "Enter email",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
              ),

              ElevatedButton(onPressed: onLogin, child: Text("Create account")),
            ],
          ),
        ),
      ),
    );
  }
}
