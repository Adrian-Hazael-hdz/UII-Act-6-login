import 'package:flutter/material.dart';
import 'insesion.dart';

class Registro extends StatelessWidget {
  final TextEditingController userCtrl = TextEditingController();
  final TextEditingController mailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Color(0xFF9C27B0), title: Text("Crear Cuenta")),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: userCtrl, decoration: InputDecoration(labelText: "Nombre de usuario")),
              TextField(controller: mailCtrl, decoration: InputDecoration(labelText: "Correo electrónico")),
              TextField(controller: passCtrl, obscureText: true, decoration: InputDecoration(labelText: "Contraseña")),
              TextField(obscureText: true, decoration: InputDecoration(labelText: "Confirmar contraseña")),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFE1BEE7), minimumSize: Size(double.infinity, 45)),
                onPressed: () {
                  // Simulación de guardado local
                  print("Usuario guardado: ${userCtrl.text}");
                  Navigator.push(context, MaterialPageRoute(builder: (context) => InSesion()));
                },
                child: Text("Registrarse", style: TextStyle(color: Colors.black87)),
              ),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => InSesion())),
                child: Text("¿Ya tienes cuenta? Inicia Sesión", style: TextStyle(color: Colors.blueAccent)),
              )
            ],
          ),
        ),
      ),
    );
  }
}