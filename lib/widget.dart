import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WidgetPage extends StatelessWidget {
  const WidgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
      title:Text('Widget') ,
      centerTitle: true ,
    ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
         Text(
             'This is My text carousel',
           style: GoogleFonts.rubik(),
         ),
            SizedBox(height: 10,),

            /// Sizedbox Digunakan untuk Display carouselView (Text)
            SizedBox(
              height: 200,
              child: CarouselView(
                  itemExtent: MediaQuery.of(context).size.width * 0.8,
                  shrinkExtent: 150,
                  children: [
                    _buildCarouselItem('KUCING', Colors.red, Colors.blue),
                    _buildCarouselItem('CAT', Colors.orange, Colors.black),
                    _buildCarouselItem('OYEN', Colors.yellow, Colors.red)
                  ]
              ),
            ),
            
            SizedBox(height: 30,),
            Text('This is My image carousel'),

            /// (Image)
            SizedBox(
              height: 200,
              child: CarouselView(
                  itemExtent: MediaQuery.of(context).size.width * 0.8,
                  shrinkExtent: 150,
                  children: [
                    _buildCarouselImageItem('https://alisiailanur.files.wordpress.com/2013/04/kucing.jpg', Colors.white),
                    _buildCarouselImageItem('https://img.herstory.co.id/articles/archive_20200509/kucing-20200509-123515.jpg', Colors.black),
                    _buildCarouselImageItem('https://4.bp.blogspot.com/-zCNOmpR-StI/VHmzuNPFjLI/AAAAAAAAAJE/h0rq9WePYV0/w1200-h630-p-k-no-nu/kucing.jpg', Colors.transparent)
                  ]
              ),
            ),

          ],
        ),
      ),
    );
  }
}

// Declare a nwe widget

Widget _buildCarouselItem(String title,Color color,Color warnaText){
  return Container(
    color: color,
    child: Center(
      child: Text(
        title,
        style: TextStyle(color: Colors.blue,fontSize: 30,fontWeight: FontWeight.bold),
      ),
    ),
  );

}

Widget _buildCarouselImageItem(String src, Color color){
  return Container(
    color: color,
    child: Center(
      child: Image.network(
          src,
        fit:BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    ),
  );

}