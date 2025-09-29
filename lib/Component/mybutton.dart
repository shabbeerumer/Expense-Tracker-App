import 'package:flutter/material.dart';

class mybutton extends StatefulWidget {
  String text;
  VoidCallback ontap;
   mybutton({super.key , required this.text , required this.ontap});

  @override
  State<mybutton> createState() => _mybuttonState();
}

class _mybuttonState extends State<mybutton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.ontap,
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Colors.green
        ),
        child: Text(widget.text , style: TextStyle(color: Colors.white),),
      ),
    );
  }
}
