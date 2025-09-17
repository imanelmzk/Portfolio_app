import 'package:flutter/material.dart';
import '../models/project_model.dart';

class CustomCard extends StatelessWidget{
  final Project project;

  const CustomCard({super.key, required this.project});

  @override
  // State<CustomCard> createState() => _CustomCardState();
  Widget build(BuildContext context){
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        title: Text(  
          project.title, 
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepOrangeAccent)),
        subtitle: Text(
            project.shortDesc, 
            style: const TextStyle(fontSize: 16, color: Colors.orangeAccent)
        ),
        trailing: IconButton(
          icon:  const Icon(Icons.open_in_new, color: Colors.deepOrangeAccent),
          onPressed: (){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('GitHub URL: ${project.githubUrl}'),
                duration: const Duration(seconds: 2),
              ),
            );
          }, 
        ), 
      ),
    );
  }
}