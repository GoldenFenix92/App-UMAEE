import 'package:flutter/material.dart';

class CardNews extends StatelessWidget {
  final String NameNew;
  final String DateNew;
  final String PhotoNew;

  const CardNews({Key? key,
  required this.DateNew,
  required this.NameNew,
  required this.PhotoNew,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
        width: 320.0,
        height: 180.0,
        decoration: BoxDecoration(
          image: DecorationImage (
            fit: BoxFit.cover,
            image: AssetImage(PhotoNew),
            colorFilter: const ColorFilter.mode(
            Color.fromRGBO(26, 30, 57, 0.65), BlendMode.multiply),
            ),
            borderRadius: BorderRadius.circular(12.0)
          ),
      ),
      Positioned(
        bottom: 0,
        width: 310.0,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          Text(NameNew,
          style: const TextStyle(color: Colors.white, 
          fontSize: 14.0,
          fontWeight: FontWeight.bold),
          softWrap: true,),
          const SizedBox(height: 5.0,),
          Text(DateNew,
          style: const TextStyle(color: Colors.white, 
          fontSize: 12.0,))
              ],),
        ))
      ],
    );
  }
}