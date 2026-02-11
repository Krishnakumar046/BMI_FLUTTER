import 'package:flutter/material.dart';
import 'package:flutter_day_3/src/features/bmi_calculator/presentation/bmi_app_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "BMI CALCULATOR",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          toolbarHeight:70,
          backgroundColor: const Color(0xFF3C3B3B),
          elevation: 8,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              )
          ),
          title: Padding(padding: EdgeInsets.only(left: 30.0) ,child:Text("BMI CALCULATOR" ,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20.0),) ,),
        ),
        body: SafeArea(child: AppBarWidget()),
      ),
    );
  }

}
