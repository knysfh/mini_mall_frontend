import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_mall_frontend/core/ui/extensions.dart';

class UnauthenticatedHomeScreen extends StatelessWidget {
  const UnauthenticatedHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // logo
                  Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Image.asset(
                      'assets/images/nike_logo_crop.png',
                      height: 120,
                    ),
                  ),

                  const SizedBox(height: 48),

                  const Text(
                    "Just Do It",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 48),

                  const Text(
                    "Brand new sneakers and custom kicks made with premium quality",
                    style: TextStyle(fontSize: 15, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 48),

                  Padding(
                    padding: const EdgeInsets.all(48.0),
                    child: ElevatedButton(
                      onPressed: () {
                        context.goNamed('login');
                      },
                      style: context.styles.buttonLarge,
                      child: const Text("Login"),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
