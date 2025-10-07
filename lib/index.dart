import 'package:flutter/material.dart';

void main() {
  runApp(ListviewInvisible());
}

class ListviewInvisible extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("ListView dengan Tombol Jempol"),
        ),
        body: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center, // tombol di tengah gambar
                  children: [
                    Image.network(
                      "https://cdn.pixabay.com/photo/2023/10/30/10/16/tram-8352473_1280.jpg",
                      width: 400,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Kamu menekan tombol jempol! 👍"),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(12),
                        backgroundColor: Colors.blue.withOpacity(0.8),
                      ),
                      child: const Icon(
                        Icons.thumb_up,
                        color: Colors.white,
                        size: 60,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    "lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
