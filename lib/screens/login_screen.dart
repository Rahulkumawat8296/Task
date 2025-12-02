import 'package:demo/provider/auth_provider.dart';
import 'package:demo/screens/dash_board_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/custome_buttion.dart';
import '../utils/custometextformfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade900,
        title: Text(
          "Login Screen",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Email",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            SizedBox(height: 10),
            CustomeTextFormField(
              controller: emailcontroller,
              hintText: "Enter your email",
              PrefixIcon: Icon(Icons.email),
            ),
            SizedBox(height: 10,),
            Text(
              "Password",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            SizedBox(height: 15),
            CustomeTextFormField(
              controller: passwordController,
              hintText: "Enter your password",
              PrefixIcon: Icon(Icons.lock),
            ),
            SizedBox(height: 40),
            GestureDetector(
              onTap: (){
                authProvider.login(emailcontroller.text, passwordController.text);
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>DashBoardScreen()));


              },
              child: CustomeButtion(
                height: 50,
                width: MediaQuery.of(context).size.width,
                child: Text(
                  "Login",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
