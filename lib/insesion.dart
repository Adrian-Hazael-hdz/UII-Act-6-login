import 'package:flutter/material.dart';
import 'registro.dart';

class InSesion extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Color(0xFF9C27B0), title: Text("Bienvenido")),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(decoration: InputDecoration(labelText: "Correo electrónico")),
            TextField(obscureText: true, decoration: InputDecoration(labelText: "Contraseña")),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFE1BEE7), minimumSize: Size(double.infinity, 45)),
              onPressed: () {
                // Aquí iría la lógica de verificación contra el LocalStorage
              },
              child: Text("Iniciar Sesión", style: TextStyle(color: Colors.black87)),
            ),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Registro())),
              child: Text("¿No tienes cuenta? Regístrate", style: TextStyle(color: Colors.blueAccent)),
            )
          ],
        ),
      ),
    );
  }
}