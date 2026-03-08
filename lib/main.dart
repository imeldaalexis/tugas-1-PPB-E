import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: Scaffold(
    appBar: AppBar(
      title: const Text('Hello World',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'Agdasima',
          color: Colors.white),
      ),
      centerTitle: true,
      backgroundColor: Colors.purple
      
    ),
    body: Center(
      child: const Text(
        'hello alex',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'Agdasima',
          color: Colors.black), 
        ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () {},
      backgroundColor: Colors.deepPurple,
      child: Text('click',
      style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'Agdasima',
          color: Colors.white), 
        ),
    ),
  )
));

