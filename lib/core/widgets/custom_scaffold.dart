import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;

  const AppScaffold({super.key, required this.child, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.favorite, color: Colors.green),
                    IconButton(
                      onPressed: onPressed,
                      icon: const Icon(
                        Icons.arrow_forward,
                        color: Colors.green,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}
