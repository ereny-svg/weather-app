import 'package:flutter/material.dart';
import 'package:weatherapp/models/weather_model.dart';
import 'package:weatherapp/widgets/custom_search_bar.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        title: Text("Search a City",style: TextStyle(
          fontWeight: FontWeight.w500
        ),),
      ),
      body: CustomSearchBar()
    );
  }
}