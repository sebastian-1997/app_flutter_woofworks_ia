import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:woof_works/screens/signin_screen.dart'; // Asegúrate de usar la ruta correcta

class UserScreen extends StatelessWidget {
  const UserScreen({Key? key}) : super(key: key);

  // Función para manejar el cierre de sesión
  Future<void> _logout(BuildContext context) async {
    final storage = FlutterSecureStorage();
    await storage.delete(
        key: 'token'); // Elimina el token de almacenamiento seguro

    // Redirige al usuario a la pantalla de inicio de sesión
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const SignInScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pantalla del Usuario'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('¡Bienvenido a tu pantalla de usuario!'),
            ElevatedButton(
              onPressed: () => _logout(context),
              child: Text('Cerrar Sesión'),
            ),
          ],
        ),
      ),
    );
  }
}
