import 'package:flutter/material.dart';
import 'package:her_app/data/notifiers.dart';
import 'package:her_app/views/pages/welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50.0,
            backgroundImage: AssetImage('assets/images/cat.jpg'),
          ),
          ListTile(
            title: Text('Logout'),
            onTap: () {
              selectedPageIndexNotifier.value = 0;

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return WelcomePage();
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
