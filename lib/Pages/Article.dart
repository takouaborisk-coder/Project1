import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:project/Pages/HomePage.dart';

import 'Card.dart';




class Article extends StatelessWidget {
  final Product product;
  final List<Product> prod;
  const Article({super.key, required this.product, required  this.prod});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(child: Image.asset(product.image, fit: BoxFit.cover, width: double.infinity, height: double.infinity,))
        ],
      ),
      bottomNavigationBar: Command(product: product, prod: prod),
    );
  }
}


class Command extends StatelessWidget {
  final Product product;
  final List<Product> prod;
  const Command({super.key, required  this.product, required this.prod});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          height: MediaQuery.of(context).size.height*0.433,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(topRight: Radius.circular(30), topLeft: Radius.circular(30)),
            color: Color.fromRGBO(217, 211, 197, 0.9),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Column(
              children: [
                Text(product.title0, style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.w600),),
                Text(product.title1, style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600),),
                SizedBox(height: 25,),
                // entree
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Composition", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600)),
                      Text("100% Realiste", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only( right: 12, left: 12),
                  child: Expanded(child: Divider(color: Colors.white,)),
                ),
                // sortie
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Color", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600)),
                      Text("Nature", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12, left: 12),
                  child: Expanded(child: Divider(color: Colors.white,)),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Season", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600)),
                      Text("All", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only( right: 12, left: 12),
                  child: Expanded(child: Divider(color: Colors.white,)),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Country", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600)),
                      Text("Cameroun", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                SizedBox(height: 15,),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(product.subtitle, style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.w600),),
                      ElevatedButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Card1(prod: prod)));
                      }, child: Text('Add to cart', style: TextStyle(color: Colors.black),),)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
