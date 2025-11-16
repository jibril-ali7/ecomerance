import 'package:ecomerance/models/shoe.dart';
import 'package:ecomerance/pages/Shoe_Tile.dart' show ShoeTile;
import 'package:flutter/material.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          margin: EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.grey[400],
            borderRadius: BorderRadius.circular(12)
          ),
          child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            
            children: [
              
              Text('Search',style: TextStyle(color: Colors.grey[100]),),
              Icon(Icons.search, color: Colors.grey[100],),
            ],
          ),
        ),

        Text('every one flies fly every where'),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
                Text('hot bicks 🔥',
                style:  TextStyle(fontWeight: 
                FontWeight.bold,fontSize: 25),),
          
                Text('see All',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue),)
            ],
          ),
        ),

        SizedBox(
          height: 10,
        ),

        Expanded(
          child:  ListView.builder(itemBuilder: (context, index){
            Shoe shoe = Shoe(name: 'nike', price: '12 usd', imagepath: 'lib/images/2.png', description: 'hodhodho');
            return ShoeTile(shoe: shoe ,);
          })
          )


      ],
    );
  }
}