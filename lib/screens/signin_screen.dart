import 'dart:convert';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
//import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:woof_works/screens/signup_screen.dart';
import 'package:woof_works/theme/theme.dart';
import 'package:woof_works/widgets/custom_scaffold.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:woof_works/screens/forget_password_screen.dart';
import 'package:woof_works/screens/user_screen.dart';
import 'package:http/http.dart' as http;
import 'package:cool_alert/cool_alert.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formSignInKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool rememberPassword = true;

  Future<void> _login() async {
    if (_formSignInKey.currentState!.validate()) {
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      // URL del endpoint de tu API de login
      var url = Uri.parse('https://users.pi4dev.online/login');

      try {
        var response = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: json.encode({'email': email, 'password': password}),
        );

        print('Estado: ${response.statusCode}');
        print('Cuerpo: ${response.body}');

        if (response.statusCode == 200) {
          // Si la llamada al API fue exitosa, maneja la respuesta aquí
          var data = json.decode(response.body);
          // Asumiendo que tu API devuelve algún tipo de token en caso de éxito
          //print('Login exitoso: ${data['token']}');

          // Almacenar el token de forma segura
          const storage = FlutterSecureStorage();
          await storage.write(key: 'token', value: data['token']);
          print('Login exitoso: ${data['token']}');

          //ALERTA BONITAAA ASINCRONA

          // CoolAlert.show(
          //   context: context,
          //   type: CoolAlertType.success,
          //   text: "Inicio de sesion exitoso.",
          //   onConfirmBtnTap: () {
          //     Navigator.pushReplacement(
          //     context,
          //     MaterialPageRoute(builder: (context) => user_screen()), // Reemplaza NuevaPantalla con la pantalla a la que deseas navegar
          //   );
          // },
          // );
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(content: Text('Login successful')),
          // );

          //ALERTA FUNCIONAL
          // showMaterialModalBottomSheet(
          //   context: context,
          //   builder: (context) => Container(
          //     height: 200,
          //     child: Center(
          //       child: Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: <Widget>[
          //           Icon(Icons.check_circle_outline,
          //               color: Colors.green, size: 60),
          //           Text('Login Exitoso', style: TextStyle(fontSize: 24)),
          //           ElevatedButton(
          //             child: Text('Continuar'),
          //             onPressed: () {
          //               Navigator.pushReplacement(
          //                 context,
          //                 MaterialPageRoute(
          //                     builder: (context) =>
          //                         const UserScreen()), // Cambia esto por tu pantalla destino
          //               );
          //             },
          //           ),
          //         ],
          //       ),
          //     ),
          //   ),
          // );

          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.bottomSlide,
            title: 'Inicio Exitoso',
            desc: '¡Bienvenido a la aplicación!',
            btnOkOnPress: () {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const UserScreen()),
                  (Route<dynamic> route) => false
                  // Asegúrate de cambiar 'NuevaPantalla' por tu destino real
                  );
            },
            btnOkColor: const Color.fromARGB(255, 23, 23, 23),
          ).show();

          // Navegar a otra pantalla o manejar el estado del login aquí

          // Navigator.pushReplacement(
          //   context,
          //   MaterialPageRoute(builder: (context) => const UserScreen()),
          // );
        } else {
          // Manejo de error si el API no devuelve un 200
          CoolAlert.show(
            context: context,
            type: CoolAlertType.error,
            text: "Favor verificar los datos ingresados.",
          );
          // print('Error en login: ${response.body}');
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(content: Text('Invalid credentials')),
          // );
        }
      } catch (e) {
        // Manejo de excepciones en la llamada al API
        print('Error al conectar al API: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al conectar al API')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        children: [
          const Expanded(
            flex: 1,
            child: SizedBox(
              height: 10,
            ),
          ),
          Expanded(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.fromLTRB(25.0, 50.0, 25.0, 20.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formSignInKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Iniciar Sesión',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.w900,
                          color: lightColorScheme.primary,
                        ),
                      ),
                      const SizedBox(
                        height: 40.0,
                      ),
                      TextFormField(
                        controller: _emailController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor ingresa tú email';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Email'),
                          hintText: 'Ingresa tú email',
                          hintStyle: const TextStyle(
                            color: Colors.black26,
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black12, // Default border color
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black12, // Default border color
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        obscuringCharacter: '*',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Porfavor ingresa tú contraseña';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Contraseña'),
                          hintText: 'Ingresa tú contraseña',
                          hintStyle: const TextStyle(
                            color: Colors.black26,
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black12, // Default border color
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black12, // Default border color
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Checkbox(
                                value: rememberPassword,
                                onChanged: (bool? value) {
                                  setState(() {
                                    rememberPassword = value!;
                                  });
                                },
                                activeColor: lightColorScheme.primary,
                              ),
                              const Text(
                                'Recuerdame',
                                style: TextStyle(
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            child: Text(
                              'Olvidé mí contraseña.',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: lightColorScheme.primary,
                              ),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (e) => const ForgetPasswordScreen(),
                                ),
                              );
                            },
                          )
                          // GestureDetector(
                          //   child: Text(
                          //     'Olvidé mí contraseña.',
                          //     style: TextStyle(
                          //       fontWeight: FontWeight.bold,
                          //       color: lightColorScheme.primary,
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _login,
                          child: const Text('Ingresar'),
                        ),
                      ),

                      // const SizedBox(
                      //   height: 25.0,
                      // ),
                      // SizedBox(
                      //   width: double.infinity,
                      //   child: ElevatedButton(
                      //     onPressed: () {
                      //       if (_formSignInKey.currentState!.validate() &&
                      //           rememberPassword) {
                      //         ScaffoldMessenger.of(context).showSnackBar(
                      //           const SnackBar(
                      //             content: Text('Processing Data'),
                      //           ),
                      //         );
                      //       } else if (!rememberPassword) {
                      //         ScaffoldMessenger.of(context).showSnackBar(
                      //           const SnackBar(
                      //               content: Text(
                      //                   'Please agree to the processing of personal data')),
                      //         );
                      //       }
                      //     },
                      //     child: const Text('Login'),
                      //   ),
                      // ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Divider(
                              thickness: 0.7,
                              color: Colors.grey.withOpacity(0.5),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal: 10,
                            ),
                            child: Text(
                              'Iniciar sesión con',
                              style: TextStyle(
                                color: Colors.black45,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 0.7,
                              color: Colors.grey.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Icon(Bootstrap.facebook),
                          Icon(Bootstrap.google),
                          Icon(Bootstrap.apple),
                        ],
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      // don't have an account
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'No tienes una cuenta? ',
                            style: TextStyle(
                              color: Colors.black45,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (e) => const SignUpScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'Registrate',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: lightColorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
