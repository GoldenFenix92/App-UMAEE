import 'package:flutter/material.dart';

class CardNewsTwo extends StatelessWidget {
  final String NameNewTwo;
  final String PhotoNewTwo;
  final String DateNewTwo;

  const CardNewsTwo({Key? key,
  required this.DateNewTwo,
  required this.NameNewTwo,
  required this.PhotoNewTwo,

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
        clipBehavior: Clip.hardEdge,  
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0)
        ),
        child: Image(image: AssetImage(PhotoNewTwo))),
        const SizedBox(height: 10.0,),
        Text(NameNewTwo,
        style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4,),
        Text(DateNewTwo,
        style: const TextStyle(fontSize: 14.0, color: Colors.grey),),
      ],
    );
  }
}