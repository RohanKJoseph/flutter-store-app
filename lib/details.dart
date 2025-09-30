import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/model.dart';


class DetailsPage extends StatelessWidget {
  final Product product;
  const DetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart)),
        ],
        title: Text("Details Page", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          Center(
            child: Image.network(
              height: Get.height * 0.4,

              product.image,
            ),
          ),
          Text(
            product.title,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text("100 ", style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}