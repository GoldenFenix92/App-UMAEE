import 'package:app_umaee/widgets/card_class.dart';
import 'package:flutter/material.dart';

class ClassPage extends StatelessWidget {
  const ClassPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(child: ViewColumn()),
    );
  }
}

class ViewColumn extends StatelessWidget {
  const ViewColumn({super.key});

  @override
  Widget build(BuildContext context) {
    var subtitle = const TextStyle(fontSize: 14.0, color: Colors.grey);
    var title = const TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Primer Cuatrimestre', style: subtitle),
          Text('Licenciatura en Ingeniería en Sistemas Computacionales',
              style: title),
          const SizedBox(
            height: 50.0,
          ),
          const CardClass(
            materia: 'Introducción al Derecho',
            name: 'Mtro. Juan Hernández',
            bgColor: Colors.yellowAccent,
          ),
          const SizedBox(
            height: 50.0,
          ),
          const CardClass(
            materia: 'Informática 1',
            name: 'Mtro. Fernando Carmona',
            bgColor: Colors.lightBlueAccent,
          ),
          const SizedBox(
            height: 50.0,
          ),
          const CardClass(
            materia: 'Taller: Mi Primera App',
            name: 'Mtro. José Luis López R.',
            bgColor: Colors.redAccent,
          ),
        ],
      ),
    );
  }
}
