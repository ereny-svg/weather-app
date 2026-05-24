import 'package:flutter/material.dart';
import 'package:weatherapp/screens/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Weather",style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500
        ),),
        actions: [Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
             Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) =>SearchScreen(),
    ),
  );
            },
            child: Icon(Icons.search,color: Colors.white,)),
        )],
      ),
      body: Center(
        child: Text( "there is no weather 😔 start\n         searching now 🔍",style: TextStyle(
          fontSize: 34
        ),),
      )
    );
  }
}