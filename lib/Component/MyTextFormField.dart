import 'package:flutter/material.dart';

class Mytextformfield extends StatefulWidget {
  String labletext;
  TextEditingController controller;
  TextInputType keyboardType;
   Mytextformfield({super.key , required this.labletext , required this.controller , this.keyboardType = TextInputType.text});

  @override
  State<Mytextformfield> createState() => _MytextformfieldState();
}

class _MytextformfieldState extends State<Mytextformfield> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        keyboardType: widget.keyboardType,
        controller: widget.controller,
        decoration: InputDecoration(
            labelText: widget.labletext,
            border: OutlineInputBorder()
        ),
      ),
    );
  }
}
