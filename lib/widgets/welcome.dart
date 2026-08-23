import 'package:flutter/material.dart';
import 'package:app_delivery/widgets/size.dart';
import 'package:app_delivery/routing/routes.dart';
import 'package:go_router/go_router.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('images/welcome.jpg', fit: BoxFit.cover),
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Card(
              child: Padding(
                padding: EdgeInsetsGeometry.all(Size.l),
                child: Column(
                  children: [
                    Text(
                      " Bienvenue chez vous ! Savourez nos plats faits maison avec amour.",
                      style: TextStyle(
                        fontSize: Size.m,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: Size.m),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          context.go(Routes.home);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          foregroundColor: Colors.white,
                        ),
                        child: Text('Suivant'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
