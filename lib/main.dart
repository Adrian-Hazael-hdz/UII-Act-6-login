import 'package:flutter/material.dart';
import 'registro.dart';
import 'insesion.dart';

void main() => runApp(MaterialApp(home: PChopHome(), debugShowCheckedModeBanner: false));

class PChopHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("PChop", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF9C27B0), // Morado
        leading: Icon(Icons.devices, color: Colors.white),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(30),
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart, color: Color(0xFF9C27B0), size: 40),
                  SizedBox(width: 10),
                  Text("PChop", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87)),
                ],
              ),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFE1BEE7), // Morado Pastel
                  shape: StadiumBorder(),
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => InSesion())),
                child: Text("Iniciar Sesión", style: TextStyle(color: Colors.black87)),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFE1BEE7),
                  shape: StadiumBorder(),
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Registro())),
                child: Text("Registrarse", style: TextStyle(color: Colors.black87)),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 50,
        color: Color(0xFFB3E5FC), // Azul Pastel
        child: Center(child: Text("© 2026 PChop Electronics", style: TextStyle(color: Colors.blueGrey))),
      ),
    );
  }
}