import 'package:flutter/material.dart';
import 'package:weatherapp/screens/home_screen.dart';

class CustomSearchBar extends StatelessWidget {
  CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
            padding: const EdgeInsets.only(top: 120),
            child: Stack(
               children:[
                Container(
                  width: double.infinity,
                  height: 90,
                  margin: EdgeInsets.fromLTRB(16, 16, 16, 10),
                  padding: EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    border: Border.all(
              color: Colors.orange, width: 2),
                    borderRadius: BorderRadius.circular(5),
                    shape: BoxShape.rectangle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16,right: 16,top: 8),
                    child: Row(
                     children: [
                      Expanded(
                        child: TextField(
                          onChanged: (value) {
                          },
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter City Name"
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                        builder: (context) =>HomeScreen(),
    ),
  );
                        },
                        child: Icon(Icons.search,size: 23,))
                     ],
                    ),
                  ),
                ),
                Positioned(
                  left: 30,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.only(bottom: 10, left:4, right: 5),
                    color: Colors.white,
                    child: Text(
            'Search',
            style: TextStyle(color: Colors.orange, fontSize: 14),
                    ),
                  ),
                ),
                
              ],
            ),
          )
;
  }
}