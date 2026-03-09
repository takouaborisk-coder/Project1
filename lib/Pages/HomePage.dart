import 'dart:ui';

import 'package:flutter/material.dart';

import 'Article.dart';


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    var SelectedIndex = 0;

    final List<String>Btn = [
      'Favorite',
      'Following',
      'On sale',
      'Selling'
    ];
    final List<Profil> _Profil = [
      Profil('Bonjour', '\$317.00', 'assets/images/grok.png')
    ];

    final List<Product> _Product = [
      Product('TontineApp', "l'app du moment", '\$264.00', 'assets/images/grok.png'),
      Product('Ap-Awards', 'l evenement du moment', '\$202.57', 'assets/images/DSC_4862.png'),
      Product('Shirt', 'Vêtements', '\$364.00', 'assets/images/DSC_5457.png'),
    ];
    return Scaffold(
      backgroundColor: Color(0xffD9D3C5),
      appBar: AppBar(
        backgroundColor: Color(0xffD9D3C5),
        toolbarHeight: 87,
        leadingWidth: MediaQuery.of(context).size.width*0.48,
        leading: Padding(
          padding: const EdgeInsets.all(15),
          child: TextField(
            decoration: InputDecoration(
            prefixIcon: Icon(Icons.search_rounded),
            hintText: 'Search',
            filled: true,
            fillColor: Color(0xffE7E4DD),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(55),
              borderSide: BorderSide.none
            ),
          ),),
        ),

        actions: [
          Container(height: 50, width: 50, decoration: BoxDecoration(color: Color(0xffE7E4DD), borderRadius: BorderRadius.circular(55)),child: IconButton(onPressed: (){}, icon: Icon(Icons.tune_outlined))),
          SizedBox(width: 10,),
          Container(height: 50, width: 50, decoration: BoxDecoration(color: Color(0xffE7E4DD), borderRadius: BorderRadius.circular(55)),child: IconButton(onPressed: (){}, icon: Icon(Icons.flash_on))),
          SizedBox(width: 12,),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text("Order", style: TextStyle(fontSize: 24),),
                   IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
              ],),
              SizedBox(height: 12,),
              SizedBox(
                height: MediaQuery.of(context).size.height*0.3,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: List.generate(_Product.length, (index){
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Container(
                        alignment: Alignment.center,
                        width: MediaQuery.of(context).size.width*0.73,
                        height: MediaQuery.of(context).size.height*0.2,
                        decoration: BoxDecoration(
                          color: Color(0xffE7E4DD),
                          borderRadius: BorderRadius.circular(55)
                        ),
                        child: SizedBox(

                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 45, horizontal: 22),
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width*0.30,
                                child: Column( crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(_Product[index].title0, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),),
                                  Text(_Product[index].title1, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),),
                                  Text(_Product[index].subtitle, style: TextStyle(color: Colors.grey.shade700),),
                                  SizedBox(height: 12,),
                                  ElevatedButton(onPressed: (){
                                     Navigator.push(context, MaterialPageRoute(builder: (context)=>Article(product: _Product[index], prod: _Product)));
                                  }, style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange,), child: Text('Today', style: TextStyle(color: Colors.white70,)))
                                ],),
                              ),
                            ),
                            Image.asset(_Product[index].image, height: MediaQuery.of(context).size.height*0.15, width: MediaQuery.of(context).size.width*0.25,)
                          ],),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(
                height: 70,
                child: ListView.builder( scrollDirection: Axis.horizontal, itemCount: Btn.length, itemBuilder: (contex, index){
                  bool isSelected = SelectedIndex == index;
                  return Padding(padding: EdgeInsets.only(top: 15, right: 10), child: ElevatedButton(onPressed: (){SelectedIndex = index;}, style: ElevatedButton.styleFrom(backgroundColor: isSelected? Color(0xff141414): Color(0xff828282)), child: Text(Btn[index], style: TextStyle(color: Colors.white),)),);
                }),
              ),
              SizedBox(height: 15,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("For you", style: TextStyle(fontSize: 24),),
                  IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                ],),
              SizedBox(
                height: MediaQuery.of(context).size.height*0.45,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children:   List.generate(_Profil.length, (index){
                    return Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.blue,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: Stack( alignment: Alignment.bottomCenter, children: [
                              Image.asset(_Profil[index].image, height: MediaQuery.of(context).size.height*0.40, width: MediaQuery.of(context).size.width*0.60,),
                              Container(
                                height: MediaQuery.of(context).size.height*0.1,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                                    child: Container(
                                      width: MediaQuery.of(context).size.width*0.55,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Color.fromRGBO(217, 211, 197, 0.6),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(height: 15,),
                                          Text(_Profil[index].description, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),),
                                          Text(_Profil[index].price, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white),),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],),
                          ),
                        ),
                      ],
                    );
                  })
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.heart_broken), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
      ],type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xffD9D3C5),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey.shade700,
      ),
    );
  }
}

class Product {
  String title0;
  String title1;
  String subtitle;
  String image;

  Product(this.title0, this.title1, this.subtitle, this.image);
}


class Profil{
  String description;
  String price;
  String image;
  Profil(this.description, this.price, this.image);

}

