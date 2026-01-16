import 'package:eqarat/presentation/screens/AddPropertyScreen.dart';
import 'package:flutter/material.dart';

class PropertyTypeCard extends StatelessWidget {
  final String title;
  final String image;

  const PropertyTypeCard({
    super.key,
    required this.title,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => 
      AddPropertyFlowScreen(
        title: title,
        image: image,
      ),
    ),
  );
},
      child: Container(
        height: 130,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: NetworkImage(image),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Colors.black.withOpacity(.75),
                Colors.transparent,
              ],
            ),
          ),
          child: Align(
            alignment: Alignment.bottomRight,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}