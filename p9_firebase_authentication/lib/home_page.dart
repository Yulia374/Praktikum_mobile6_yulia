import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key}); 

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.account_circle, size: 80, color: const Color.fromARGB(255, 252, 119, 163),),
            SizedBox(height: 15,),
            Text('Wilujeung Sumping'),
            SizedBox(height: 15,),
            Text(
              user?.email ?? 'Email tidak tersedia'
            ),
            SizedBox(height: 15,),
            ElevatedButton.icon(
              onPressed: () {
                FirebaseAuth.instance.signOut();
              }, 
              icon: Icon(Icons.logout),
              label: Text('Logouttt'),
            )
          ],
        ),
      ),
    );
  }
}