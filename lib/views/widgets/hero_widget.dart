import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.title, this.nextPage});

  final String title;
  final Widget? nextPage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (nextPage != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return nextPage!;
              },
            ),
          );
        } else {
          return null;
        }
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Hero(
            tag: 'hero1',
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(20.0),
              child: Image.asset(
                'assets/images/pinecone.jpg',
                color: Colors.teal,
                colorBlendMode: BlendMode.modulate,
              ),
            ),
          ),
          FittedBox(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                fontSize: 50.0,
                letterSpacing: 20.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
