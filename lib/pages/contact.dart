import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget{
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar( title: const Text('Contact'), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: const [
              ListTile(
                leading: Icon(Icons.person, color: Colors.orangeAccent),
                title: Text('Imane LMZK'),
              ),
              ListTile(
                leading: Icon (Icons.email, color: Colors.orangeAccent),
                title: Text("imane.lmzk@gmail.com"),
              ),
              ListTile(
                leading: Icon(Icons.link),
                title: Text('github.com/imanelmzk'),
              ),
            ]
          )
        ),
      );
  }
}