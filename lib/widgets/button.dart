import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final String textButton;
  final String pathButton;
  const Button({super.key, required this.pathButton, required this.textButton});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.infinity,
        child: MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          disabledColor: Colors.blueGrey,
          color: Color.fromARGB(255, 41, 112, 148),
          elevation: 10,
          onPressed: () => Navigator.pushNamed(context, pathButton),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 80, vertical: 10),
            child: Text(textButton, style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
