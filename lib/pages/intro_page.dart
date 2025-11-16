import 'package:ecomerance/pages/home_page.dart' show HomePage;
import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Center(child: Image.asset('lib/images/1.png', height: 230)),
            ),
            SizedBox(height: 40),
        
            Text(
              "Just Do It",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
        
            SizedBox(height: 40),
        
            Text(
              "the best shoes in the is the my shoes take it all for your future",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color:  Color.fromARGB(255, 148, 148, 148),
                
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),

           GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(), )),
             child: Container(
              
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(15)
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Center(
                  child: Text(
                    'shop now',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
             ),
           )
          ],
        ),
      ),
    );
  }
}
