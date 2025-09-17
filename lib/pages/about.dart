import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget{
  const AboutPage({super.key});

  @override
  Widget build(BuildContext constext){
    return Scaffold(
      appBar: AppBar(title: const Text( 'A propos')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Text(
                'A propos de Moi',
                style: Theme.of(constext).textTheme.headlineMedium,
              ),
              SizedBox(height: 20),
              Text(
                'Je suis Imane, une développeuse passionnée par la création d\'applications mobiles innovantes et conviviales. Avec une solide expérience en Flutter et Dart, je m\'efforce de concevoir des solutions qui répondent aux besoins des utilisateurs tout en offrant une expérience fluide et agréable. Mon objectif est de continuer à apprendre et à évoluer dans le domaine du développement mobile, en contribuant à des projets stimulants et en collaborant avec des équipes talentueuses.',
                style: Theme.of(constext).textTheme.bodyMedium,
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ) 
      ),
    );
  }
}