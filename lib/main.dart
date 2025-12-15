import 'package:flutter/material.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profilePage_screen.dart';
import 'models/user_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form & Navigation Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      
      // กำหนดหน้าเริ่มต้น
      initialRoute: '/login',
      
      // กำหนด Named Routes
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
       
        // หมายเหตุ: HomeScreen ใช้ onGenerateRoute เพราะต้องรับ arguments
      },
      
      // ใช้สำหรับ routes ที่ต้องรับ arguments
      onGenerateRoute: (settings) {
      if (settings.name == '/home') {
        final args = settings.arguments;
        if (args is User) { // เช็ค type ก่อน
          return MaterialPageRoute(
            builder: (context) => HomeScreen(user: args),
          );
        } else {
          // กรณี args ไม่ใช่ User
          return MaterialPageRoute(
            builder: (context) => Scaffold(
              body: Center(child: Text('Error: no User data')),
            ),
          );
        }
      } else if (settings.name == '/profile') {
        final args = settings.arguments;
        if (args is User) {
          return MaterialPageRoute(
            builder: (context) => ProfileScreen(user: args),
          );
        } else {
          return MaterialPageRoute(
            builder: (context) => Scaffold(
              body: Center(child: Text('Error: no User data')),
            ),
          );
        }
      }
      return null;
    },
    );
  }
}