import 'package:flutter/material.dart';

class CardClass extends StatelessWidget {
  final String materia;
  final String name;
  final Color bgColor;

  const CardClass({
    Key? key,
    required this.materia,
    required this.name,
    required this.bgColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      clipBehavior: Clip.hardEdge,
      width: size.width,
      height: 170.0,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10.0,
              offset: const Offset(1, 1))
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: size.width,
                height: 80.0,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                      image: AssetImage('assets/bg_items_m.png'),
                      fit: BoxFit.cover),
                  backgroundBlendMode: BlendMode.multiply,
                  color: bgColor,
                ),
              ),
              const SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Text(
                  materia,
                  style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 4.0),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Text(name,
                    style: const TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey)),
              )
            ],
          ),
          Positioned(
            top: 45.0,
            right: 10.0,
            child: Container(
              padding: const EdgeInsets.all(4.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.0),
                color: Colors.white,
              ),
              child: const CircleAvatar(
                radius: 30.0,
                backgroundImage: AssetImage('assets/icon_child.png'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
