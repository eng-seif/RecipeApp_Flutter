import 'package:flutter/material.dart';
import 'package:recipeapp/screens/home.dart';
import 'package:recipeapp/screens/register.dart';
import 'package:recipeapp/services/api_services.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  void onLogin() async {
    bool success = await ApiServices.Login(
      _usernameController.text.trim(),
      _passwordController.text.trim(),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: success ? Text("Login successfuly") : Text("Login Failed"),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );

    success
        ? Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          )
        : "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          width: 300,
          height: 300,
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
              ),

              ElevatedButton(onPressed: onLogin, child: Text("Login")),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterPage()),
                  );
                },
                child: Text("No Account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
