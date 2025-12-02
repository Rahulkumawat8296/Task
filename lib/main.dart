import 'package:demo/provider/auth_provider.dart';
import 'package:demo/provider/roomProvider.dart';
import 'package:demo/provider/vehicalProvider.dart';
import 'package:demo/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=> AuthProvider()),
        ChangeNotifierProvider(create: (_)=>RoomProvider()),
        ChangeNotifierProvider(create: (_)=>VehicalProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}
