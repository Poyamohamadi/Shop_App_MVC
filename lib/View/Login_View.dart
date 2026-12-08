import 'package:flutter/material.dart';
import 'package:my_app/Contorller/Login_Controller.dart';
import 'package:my_app/Model/Login_Model.dart';

class HomeScreen extends StatelessWidget { 
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder(
          future: TokenStorage.hasToken(),
          builder: (context, snapshot) {
            return FilledButton(
              onPressed: () {
                // await TokenStorage.clear();
                if (snapshot.data!) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return AccountScreen();
                      },
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LoginScreen();
                      },
                    ),
                  );
                }
              },
              child: Text("Account", textScaler: .linear(3)),
            );
          },
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() {
    return _LoginScreen();
  }
}

class _LoginScreen extends State<LoginScreen> {
  TextEditingController usernameField = TextEditingController();
  TextEditingController passwordField = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isValidate = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          child: Padding(
            padding: EdgeInsetsGeometry.all(9),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  TextFormField(
                    controller: usernameField,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "User Name",
                    ),
                    validator: (value) {return "error";
                      
                    },
                  ),
                  SizedBox(height: 25),
                  TextFormField(
                    controller: passwordField,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Password",
                    ),
                    validator: (value) {
                      return "error";
                    },
                  ),
                  SizedBox(height: 20),
                  FilledButton(
                    onPressed: () async {
                      final isValidate = await AuthService.login(
                        LoginRequest(
                          username: usernameField.text,
                          password: passwordField.text,
                        ),
                      );
                      if (isValidate) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return AccountScreen();
                            },
                          ),
                        );
                      }
                      setState(() {
                        this.isValidate = isValidate;
                      });
                      _formKey.currentState!.validate();
                    },
                    child: Text("Login", textScaler: .linear(2)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("WellCome!")));
  }
}
