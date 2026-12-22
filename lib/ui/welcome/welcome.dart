import 'package:flutter/material.dart';
import 'package:space_check/ui/profile/profile.dart';

import '../widge/next_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF8FAFC), Color(0xFFDCEEFF)],
         
          ),
        ),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              //app Icon Container
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 64, 74, 126),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.home,
                  size: 52,
                  color: Color.fromARGB(255, 59, 130, 236),
                ),
              ),

              const SizedBox(height: 32),

              //Title
              const Text(
                'Welcome To SpaceCheck',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 30, 52, 179),
                ),
              ),

              const SizedBox(height: 12),

              //Subtitle
              const Text(
                'Let book badminton courts, study rooms,\nand community facilities.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 0, 0, 0),
                  height: 1.5,
                ),
              ),

              const Spacer(flex: 3),

              //Center-Aligned Circular Action Button
              NextButton(
                'Let Start',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SelectUserScreen(), // Your Profile/Select User screen
                    ),
                  );
                },
            
              ),
              const SizedBox(height: 45),
            ],
          ),
        ),
      ),
    );
  }
}
