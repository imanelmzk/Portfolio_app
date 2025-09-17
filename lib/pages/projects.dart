import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';
import '../models/project_model.dart';


class ProjectsPage extends StatelessWidget{
  const ProjectsPage({super.key});

  // * Exemple de données statiques (plus tard on les mettres dans models ou JSON):
  List<Project> get sampleProjects => [
    Project(title: 'Menu_Cocacola', shortDesc: 'Mini menu Html5 / Css3 / Js', githubUrl:''),
    Project(title: 'Menu_Resto', shortDesc: 'Mini menu Html5 / Css3 / Js', githubUrl:''),
    Project(title: 'Menu_Calc', shortDesc: 'Mini menu Html5 / Css3 / Js', githubUrl:''),
    Project(title: 'App_Sport', shortDesc: 'Mini App sous Flutter / Dart', githubUrl:''),
  ];

  @override
  Widget build (BuildContext context){
    final projects = sampleProjects;
    return Scaffold(
      appBar: AppBar(title: const Text('Projets'),),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: projects.length,
          itemBuilder: (context, index){
            final p = projects[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: CustomCard(project: p),
            );
          },
        ),
      ),
    );
  }
}