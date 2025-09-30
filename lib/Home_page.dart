import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_app/details.dart';
 
import 'package:my_app/model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLoading = true;

  List<Product> products = [];
  Future<void> fetchData() async {
    try {
      log("Fetching data...");
      var response = await Dio().get("https://fakestoreapi.com/products");
      log(response.data.toString());
      setState(() {
        products =
            (response.data as List).map((e) => Product.fromJson(e)).toList();
        isLoading = false;
      });
      log("Data fetched successfully");
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    fetchData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Home Page", style: TextStyle(color: Colors.white)),
      ),
      body:
          isLoading
              ? Center(child: CircularProgressIndicator())
              : Center(
                child: GridView.builder(
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, index) {
                    return productCard(products[index]);
                  },
                ),  
              ),
    );
  }

  Widget productCard(Product product) {
    return InkWell(
      onTap: () {
        Get.to(DetailsPage(product: product,));
      },
      child: Container(
        margin: EdgeInsets.all(10),
        // color: Colors.amber,
        child: Column(
          children: [
            Image.network(height: 100, width: 100, product.image),
            Text(product.title, style: TextStyle(fontSize: 16)),
            Text("100 ", style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}