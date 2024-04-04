import 'package:csc_picker/csc_picker.dart';
import 'package:flutter/material.dart';
import 'package:woof_works/screens/signin_screen.dart';
import 'package:woof_works/widgets/custom_scaffold.dart';
import 'package:woof_works/theme/theme.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:icons_plus/icons_plus.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:woof_works/screens/scaner_screen.dart';
//import 'package:country_state_city_picker/country_state_city_picker.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formSignupKey = GlobalKey<FormState>();
  final TextEditingController _nombresController = TextEditingController();
  final TextEditingController _apellidosController = TextEditingController();
  final TextEditingController _birthController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController selectedCountry = TextEditingController();
  final TextEditingController selectedState = TextEditingController();
  final TextEditingController selectedCity = TextEditingController();
  final TextEditingController _direccionController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _generoController = TextEditingController();
  bool agreePersonalData = true;

  Future<void> _register() async {
    if (_formSignupKey.currentState!.validate()) {
      final nombres = _nombresController.text.trim();
      final apellidos = _apellidosController.text.trim();
      final fechaNacimiento = _birthController.text.trim();
      final password = _passwordController.text.trim();
      final email = _emailController.text.trim();
      final pais = selectedCountry.text.trim();
      final departamento = selectedState.text.trim();
      final municipio = selectedCity.text.trim();
      final direccion = _direccionController.text.trim();
      final numeroTelefonico = _telefonoController.text.trim();
      final genero = _generoController.text.trim();

      // URL del endpoint de tu API de login
      var url = Uri.parse('https://users.pi4dev.online/signup');

      try {
        var response = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            'nombres': nombres,
            'apellidos': apellidos,
            'fecha_nacimiento': fechaNacimiento,
            'password': password,
            'email': email,
            'pais': pais,
            'departamento': departamento,
            'municipio': municipio,
            'direccion': direccion,
            'numero_telefonico': numeroTelefonico,
            'genero': genero,
          }),
        );

        print('Estado: ${response.statusCode}');
        print('Cuerpo: ${response.body}');

        if (response.statusCode == 201) {
          // Si la llamada al API fue exitosa, maneja la respuesta aquí
          var data = json.decode(response.body);
          // Asumiendo que tu API devuelve algún tipo de token en caso de éxito
          print('Registro exitoso: ${data['token']}');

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
            title: 'Registro Existoso',
            desc: '¡Tú cuenta ha sido creada exitosamente!',
            btnOkOnPress: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        const ScanerScreen()), // Asegúrate de cambiar 'NuevaPantalla' por tu destino real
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
                // get started form
                child: Form(
                  key: _formSignupKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // get started text
                      Text(
                        'Registro',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.w900,
                          color: lightColorScheme.primary,
                        ),
                      ),
                      const SizedBox(
                        height: 40.0,
                      ),
                      // // full name
                      // TextFormField(
                      //   validator: (value) {
                      //     if (value == null || value.isEmpty) {
                      //       return 'Please enter Full name';
                      //     }
                      //     return null;
                      //   },
                      //   //CONTROLLER INPUT LABEL NAME
                      //   //controller: nameController,
                      //   decoration: InputDecoration(
                      //     label: const Text('Full Name'),
                      //     hintText: 'Enter Full Name',
                      //     hintStyle: const TextStyle(
                      //       color: Colors.black26,
                      //     ),
                      //     border: OutlineInputBorder(
                      //       borderSide: const BorderSide(
                      //         color: Colors.black12, // Default border color
                      //       ),
                      //       borderRadius: BorderRadius.circular(10),
                      //     ),
                      //     enabledBorder: OutlineInputBorder(
                      //       borderSide: const BorderSide(
                      //         color: Colors.black12, // Default border color
                      //       ),
                      //       borderRadius: BorderRadius.circular(10),
                      //     ),
                      //   ),
                      // ),
                      // const SizedBox(
                      //   height: 25.0,
                      // ),

                      // NAME
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Porfavor ingresa tú nombre';
                          }
                          return null;
                        },
                        //CONTROLLER NAME
                        controller: _nombresController,
                        decoration: InputDecoration(
                          label: const Text('Nombres'),
                          hintText: 'Ingres su nombre',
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
                      // LAST NAME
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Porfavor ingresa tú nombre';
                          }
                          return null;
                        },
                        //CONTROLLER APELLIDOS
                        controller: _apellidosController,
                        decoration: InputDecoration(
                          label: const Text('Apellidos'),
                          hintText: 'Ingres su apellido',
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

                      //  TextField(
                      //    //DATE
                      //    controller: _birthController,
                      //    readOnly: true,
                      //    decoration: InputDecoration(
                      //      label: const Text('Fecha Nacimiento'),
                      //      prefixIcon: const Icon(Bootstrap.calendar),
                      //      border: OutlineInputBorder(
                      //        borderSide: const BorderSide(
                      //          color: Colors.black12, // Default border color
                      //        ),
                      //        borderRadius: BorderRadius.circular(10),
                      //      ),
                      //      enabledBorder: OutlineInputBorder(
                      //        borderSide: const BorderSide(
                      //          color: Colors.black12, // Default border color
                      //        ),
                      //        borderRadius: BorderRadius.circular(10),
                      //      ),
                      //    ),
                      //  ),

                      //FECHA DE NACIMIENTO
                      InkWell(
                        onTap: () => _selectDate(
                            context), // Usa el método _selectDate aquí
                        child: IgnorePointer(
                          child: TextField(
                            controller: _birthController,
                            readOnly: true,
                            decoration: InputDecoration(
                              label: const Text('Fecha Nacimiento'),
                              prefixIcon: const Icon(Icons.calendar_today),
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
                        ),
                      ),

                      const SizedBox(
                        height: 25.0,
                      ),

                      // EMAIL
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Email';
                          }
                          return null;
                        },
                        //CONTROLLER INPUT LABEL EMAIL
                        controller: _emailController,
                        decoration: InputDecoration(
                          label: const Text('Email'),
                          hintText: 'Enter Email',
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

                      // PASSWORD
                      TextFormField(
                        obscureText: true,
                        obscuringCharacter: '*',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Password';
                          }
                          return null;
                        },

                        //CONTROLLER PSS LABEL
                        controller: _passwordController,
                        decoration: InputDecoration(
                          label: const Text('Password'),
                          hintText: 'Enter Password',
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

                      // //SELECCIÓN DE PAÍS, CIUDAD Y MUNICPIO
                      // Container(
                      //   padding: const EdgeInsets.symmetric(horizontal: 10),
                      //   decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(10),
                      //     border: Border.all(
                      //       color: Colors.black12,
                      //     ),
                      //   ),
                      //   child: SelectState(
                      //     onCountryChanged: (value) {
                      //       setState(() {
                      //         selectedCountry.text = value;
                      //       });
                      //     },
                      //     onStateChanged: (value) {
                      //       setState(() {
                      //         selectedState.text = value;
                      //       });
                      //     },
                      //     onCityChanged: (value) {
                      //       setState(() {
                      //         selectedCity.text = value;
                      //       });
                      //     },
                      //   ),
                      // ),

                      // Selector de País, Estado, Ciudad
                      CSCPicker(
                        ///Enable disable state dropdown [OPTIONAL PARAMETER]
                        showStates: true,

                        /// Enable disable city drop down [OPTIONAL PARAMETER]
                        showCities: true,

                        ///Enable (get flag with country name) / Disable (Disable flag) / ShowInDropdownOnly (display flag in dropdown only) [OPTIONAL PARAMETER]
                        flagState: CountryFlag.ENABLE,

                        /// Proporciona un estilo al dropdown
                        dropdownDecoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          border:
                              Border.all(color: Colors.grey.shade300, width: 1),
                          color: Colors.white,
                        ),

                        /// Proporciona un estilo al dropdownItem
                        dropdownItemStyle: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                        ),

                        /// Proporciona un estilo al dropdownDialog
                        dropdownDialogRadius: 10.0,
                        searchBarRadius: 10.0,
                        onCountryChanged: (value) {
                          setState(() {
                            selectedCountry.text = value;
                          });
                        },
                        onStateChanged: (value) {
                          setState(() {
                            selectedState.text = value ?? '';
                          });
                        },
                        onCityChanged: (value) {
                          setState(() {
                            selectedCity.text = value ?? '';
                          });
                        },
                      ),

                      const SizedBox(
                        height: 25.0,
                      ),

                      //DIRECCIÓN
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa tú dirección';
                          }
                          return null;
                        },
                        //CONTROLLER DIRECTION LABEL DIRECTION
                        controller: _direccionController,
                        decoration: InputDecoration(
                          label: const Text('Dirección'),
                          hintText: 'Ingrea dirección de residencia',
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

                      //TELEFONO CONTACTO
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa tú numero de contacto';
                          }
                          return null;
                        },
                        //CONTROLLER PHONE LABEL
                        controller: _telefonoController,
                        decoration: InputDecoration(
                          label: const Text('Numero de telefono'),
                          hintText: 'Ingresa un número de contacto',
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

                      //GENERO(MASCULINO/FEMENINO/OTRO)
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa tú genero';
                          }
                          return null;
                        },
                        //CONTROLLER GENRE LABEL
                        controller: _generoController,
                        decoration: InputDecoration(
                          label: const Text('Género '),
                          hintText: 'Ingresa el genero con que te identificas',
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

                      // i agree to the processing
                      Row(
                        children: [
                          Checkbox(
                            value: agreePersonalData,
                            onChanged: (bool? value) {
                              setState(() {
                                agreePersonalData = value!;
                              });
                            },
                            activeColor: lightColorScheme.primary,
                          ),
                          const Text(
                            'Acepto uso de ',
                            style: TextStyle(
                              color: Colors.black45,
                            ),
                          ),
                          GestureDetector(
                            child: Text(
                              'Datos Personales.',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: lightColorScheme.primary,
                              ),
                            ),
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text("Datos Personales"),
                                    content: const SingleChildScrollView(
                                      child: ListBody(
                                        children: <Widget>[
                                          Text(
                                              'Al acaeptar el siguiente contrato'),
                                          Text(
                                              'Le estará vendiendo el alma al diablo, y nos debe 50 millones'),
                                          // Agrega más información aquí según sea necesario
                                        ],
                                      ),
                                    ),
                                    actions: <Widget>[
                                      TextButton(
                                        child: const Text('Acepto'),
                                        onPressed: () {
                                          Navigator.of(context)
                                              .pop(); // Cierra el diálogo
                                        },
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      // signup button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _register,
                          child: const Text('Registrarme'),
                        ),
                      ),
                      const SizedBox(
                        height: 30.0,
                      ),

                      // sign up divider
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
                              'Registrate con',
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
                        height: 30.0,
                      ),
                      // sign up social media logo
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
                      // already have an account
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Ya tienes una cuenta? ',
                            style: TextStyle(
                              color: Colors.black45,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (e) => const SignInScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'Iniciar Sesión',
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

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _birthController.text) {
      setState(() {
        _birthController.text = "${picked.toLocal()}".split(' ')[0];
      });
    }
  }
}
