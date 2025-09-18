import 'package:flutter/material.dart';
import 'package:woof_works/widgets/custom_scaffold.dart';

class SignUpPet extends StatefulWidget {
  const SignUpPet({super.key});

  @override
  State<SignUpPet> createState() => _SignUpPetState();
}

class _SignUpPetState extends State<SignUpPet> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        children: [
          Flexible(
              flex: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 40.0,
                ),
              )),
        ],
      ),
    );
  }
}
