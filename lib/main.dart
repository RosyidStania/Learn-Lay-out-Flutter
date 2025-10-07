import 'package:flutter/material.dart';
import 'package:flutter_7_10/index.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ListviewInvisible(), // halaman pertama yang ditampilkan
      // home: Scaffold(
      //   body: Center(
      //     child: SingleChildScrollView(
      //     scrollDirection: Axis.horizontal,
      //     child: Row(
      //       children:[
      //         Image(image: NetworkImage("https://cdn.pixabay.com/photo/2023/10/30/10/16/tram-8352473_1280.jpg"),),
      //         Container(width: 500, height: 500, color: Colors.blue,),
      //         Container(width: 500, height: 500, color: Colors.greenAccent,)
      //       ]
      //     ),          
      //   ),
      //   ),
      // ),
    );
  }
}
