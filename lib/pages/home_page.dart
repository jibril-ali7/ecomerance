import 'package:ecomerance/components/bottonnanvbar.dart';
import 'package:ecomerance/pages/cart_page.dart';
import 'package:ecomerance/pages/shop-page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ignore: unused_field
  int _selectindex = 0;

  void navigateBottonBar(int index) {
    setState(() {
      _selectindex = index;
    });
  }

  final List<Widget> _page = [const ShopPage(), const CartPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 194, 194, 194),
      body: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Builder(
            builder: (context) => IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: Padding(
                padding: const EdgeInsets.only(left: 12.0),
                child: Icon(Icons.menu),
              ),
            ),
          ),
        ),
        bottomNavigationBar: Mybotton(
          onTabChange: (index) => navigateBottonBar(index),
        ),
        drawer: Drawer(
          backgroundColor: Colors.black,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                DrawerHeader(
                child: Image.asset('lib/images/1.png', color: Colors.white),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Divider(
                  color: Colors.grey,
                  
                  
                  ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 25),
                child: ListTile(
                  leading: Icon(Icons.home,color: Colors.white,),
                  title: Text('home',style: TextStyle(color: Colors.white),),
                ),
              ),

               Padding(
                padding: const EdgeInsets.only(left: 25),
                child: ListTile(
                  leading: Icon(Icons.info,color: Colors.white,),
                  title: Text('Info',style: TextStyle(color: Colors.white),),
                ),
              ),
                ]
              ),
      
               Padding(
                padding: const EdgeInsets.only(left: 25, bottom: 25),
                child: ListTile(
                  leading: Icon(Icons.logout,color: Colors.white,),
                  title: Text('logout',style: TextStyle(color: Colors.white),),
                ),
              ),
            ],
          ),
        ),
        body: _page[_selectindex],
      ),
    );
  }
}
