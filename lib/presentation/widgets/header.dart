import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final String image;
  final String title;

  const Header({
    super.key,
    required this.image,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          image,
          height: 220,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Container(
          height: 220,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Colors.black.withOpacity(.6),
                Colors.transparent,
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 20,
          right: 16,
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Positioned(
          top: 40,
          left: 16,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.arrow_back),
            ),
          ),
        ),
      ],
    );
  }
}