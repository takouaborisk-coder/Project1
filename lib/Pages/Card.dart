import 'package:flutter/material.dart';
import 'package:project/Pages/HomePage.dart';



class Card1 extends StatelessWidget {
  final List<Product> prod;
  const Card1({super.key, required this.prod});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD9D3C5),
      appBar: AppBar(
        backgroundColor: Color(0xffD9D3C5),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SizedBox(
          height: MediaQuery.of(context).size.height*0.7,
          child: ListView(
            children: List.generate(prod.length, (index){
              return SizedBox(
                height: MediaQuery.of(context).size.height*0.2,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(height: MediaQuery.of(context).size.height*0.36, width: MediaQuery.of(context).size.width*0.41, decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ), child: Image.asset(prod[index].image, height: MediaQuery.of(context).size.height*0.35, width: MediaQuery.of(context).size.width*0.40,)),
                      SizedBox(
                        height: MediaQuery.of(context).size.height*0.19,
                        width: MediaQuery.of(context).size.width*0.40,
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Text(prod[index].subtitle),
                          Text(prod[index].title0),
                          Text(prod[index].title1),
                          Container(height: 15, decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(60),
                          ),
                            child: Row(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                              IconButton(onPressed: (){}, icon: Icon(Icons.add)),
                              Text('1', style: TextStyle(fontSize: 20),),
                              IconButton(onPressed: (){}, icon: Icon(Icons.remove ))
                            ],),
                          )
                        ],),
                      )
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
      bottomNavigationBar: Widget1(),
    );
  }
}


class Widget1 extends StatefulWidget {
  const Widget1({super.key});

  @override
  State<Widget1> createState() => _Widget1State();
}

class _Widget1State extends State<Widget1> {
  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(right: 15, left: 15, top: 15), child: Container(
      height: MediaQuery.of(context).size.height*0.25,
      width: MediaQuery.of(context).size.width,
      alignment: Alignment.center,
      child: SizedBox(
        height: 30,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(55),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextField(decoration: InputDecoration(
                    // border: null,
                    hintText: 'Promo code',
                  ),),
                  Text('PROMO2025', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),)
                ],
              ),
            ),
          ],
        ),
      ),
    ),);
  }
}


