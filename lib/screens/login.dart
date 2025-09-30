import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ButtonStyle estiloBtn = ElevatedButton.styleFrom(
        onPrimary: const Color.fromRGBO(26, 30, 57, 1), backgroundColor: Colors.yellow[700],
        padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 30.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.0),
        ));

    return Scaffold(
      body: VistaInicial(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: ElevatedButton(
        onPressed: () {
          Navigator.pushReplacementNamed(context, 'home');
        },
        style: estiloBtn,
        child: Text('Iniciar Ahora', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
      ),
    );
  }
}

class VistaInicial extends StatelessWidget {
  const VistaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    final Size = MediaQuery.of(context).size;

    return Container(
      width: Size.width,
      height: Size.height,
      decoration: const BoxDecoration(
        color: Color.fromRGBO(26, 30, 57, 1),
      ),
      child: const Center(
        child: Image(image: AssetImage('assets/logo_umaee.png')),
      ),
    );
  }
}
