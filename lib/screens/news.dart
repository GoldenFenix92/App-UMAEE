import 'package:flutter/material.dart';

import 'package:app_umaee/widgets/card_news.dart';
import 'package:app_umaee/widgets/card_news_two.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(child: ContentNews()),
    );    
  }
}

class ContentNews extends StatelessWidget {
  const ContentNews({super.key});


  @override
  Widget build(BuildContext context) {
    var subtitle = const TextStyle(fontSize: 14.0, color: Colors.grey);
    var title = const TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Blog UMAEE', style: subtitle),
          Text('Conoce tips y Noticias del mundo Profesional',
              style: title),
          ],
        ),
        ),        
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: EdgeInsets.symmetric(horizontal: 15.0),
          child:
          Text('ULTIMAS NOTICIAS', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 10.0),  
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
          children: [
            SizedBox(height: 15.0),
            SizedBox(width: 15.0),
            CardNews(
              NameNew: 'La importancia de saber HABLAR EN PÚBLICO', 
              DateNew: 'Publicado en 2021-04-16',
              PhotoNew: 'assets/news/news_image_1.png',),
              SizedBox(width: 20.0,),
              CardNews(
              NameNew: 'La importancia de saber HABLAR EN PÚBLICO', 
              DateNew: 'Publicado en 2021-04-17',
              PhotoNew: 'assets/news/news_image_2.png'),
              SizedBox(height: 15.0),
              SizedBox(width: 15.0),
          ],
                ),
        )    
        ],
      ),
      const SizedBox(height: 30.0,),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text('MÁS NOTICIAS', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 15.0,),
          CardNewsTwo(
            PhotoNewTwo: 'assets/news/news_image_3.png',
            NameNewTwo: '5 piezas para dominar el arte de hablar en público',
            DateNewTwo: 'Publicado 20-04-2023',
            ),
            SizedBox(height: 30.0,),
            CardNewsTwo(
            PhotoNewTwo: 'assets/news/news_image_4.png',
            NameNewTwo: '5 piezas para dominar el arte de hablar en público',
            DateNewTwo: 'Publicado 20-04-2023',
            ),
            SizedBox(height: 30.0,),
          ],
        ),
      ),        
      ],
    );
  }
}
