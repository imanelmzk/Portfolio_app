import 'package:flutter/material.dart';
import '../pages/about.dart';
import '../pages/contact.dart';
import '../pages/projects.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Imane Portfolio'),
        centerTitle: true,
        actions: [
          // * ====================== BOUTON = CLASS AboutPge
          IconButton(
            onPressed: (){
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const AboutPage()),
                );
            },
            icon: const Icon(Icons.info_outline),
            tooltip: 'A propos',
          ),
          // * ====================== BOUTON = CLASS ContactPage
          IconButton(
            onPressed: (){
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const ContactPage()),
                );
            }, 
            icon: const Icon(Icons.contact_mail_outlined),
            tooltip: 'Contact',
          ),
          // * ====================== BOUTON = CLASS ProjectsPage
          IconButton(
            onPressed: (){
              Navigator.push(context, 
              MaterialPageRoute(builder: (_) => const ProjectsPage())
              );
            }, 
            icon: Icon(Icons.work_outline),
            tooltip: 'Projets',
          ),
        ], // actions
      ),


      // * ====================== DRAWER
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
              ),
              child: Text('Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                ),
              ),
            ),

            // * ============ LIST TITLE
            // * ============ (1) Liste Title : Acceuil
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Acceuil'),
              onTap: () => Navigator.pop(context),
            ),
            // * ============ (2) Liste Title : Infos (AboutPage)
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Infos'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutPage()));
              }
            ),
            // * ============ (3) Liste Title : Work (ProjectsPage)
            ListTile(
              leading: const Icon(Icons.work),
              title: const Text('Projets'),
              onTap: (){
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ProjectsPage()));
              }
            ),
            // * ============ (4) Liste Title : Contact (ContactPage)
            ListTile(
              leading: const Icon(Icons.contact_page),
              title: const Text('Contact'),
              onTap: (){
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactPage()));
              },
            )
          ],
        )
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            // * Avatar avec Container stylisé:
             Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 15,
                    offset: Offset(0,4),
                    color: Colors.black26, 
                  )
                ],
                border: Border.all(color: Colors.white, width: 3),
                image: const DecorationImage(
                  image: AssetImage('assets/images/2.png'),
                  fit: BoxFit.cover, 
                ),
              ), 
            ),
            const SizedBox(height: 16),

            const Text(
              'Imane LMZK',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            const Text(
              'Développeuse IT',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 12), 

            const Text(
              'Passionnée par le développement mobile et l\'intelligence artificielle.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            )
          ],
        ),
        
        
        
        /*Text(
          'Bienvenue - page d\'acceuil\nIci: avatar, nom, role et petite phrase',
          textAlign: TextAlign.center,
        ),*/
      
        /*
        Scaffold
          └─ body: Center
              └─ Column (alignée au centre)
                  ├─ CircleAvatar (image de profil)
                  ├─ SizedBox (espacement)
                  ├─ Text (Nom)
                  ├─ Text (Rôle)
                  └─ Text (Petite phrase)
        */ 
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          // * action rapide: Ouvrir la page Contact:
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactPage()));
          // Navigator.pop(context);
        },
        tooltip: 'Contacter Moi', 
        child: const Icon(Icons.mail_outline),
      ),
    );
  }
}