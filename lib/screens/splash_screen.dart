import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tajpuriya_samaj/device/Computer/home_screen.dart';
import 'package:tajpuriya_samaj/device/Phone/phone_home_screen.dart';
import 'package:tajpuriya_samaj/device/Tablet/tablet_home_screen.dart';
import 'package:tajpuriya_samaj/screens/responsive.dart'; // adjust if needed

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();

    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const ResponsiveLayout(
            mobileView: PhoneHomeScreen(),
            tabletView: TabletHomeScreen(),
            desktopView: ComputerHomeScreen(),
          ),
        ),
      ); // change if needed
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // App logo with fixed size container and rounded corners
              Container(
               
                width: 550,  // fixed width
                decoration: BoxDecoration(
                  
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'lib/assets/images/tajpuriyasamajlogo.png', // adjust path if needed
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // App name
              Text(
                'Tajpuriya Samaj Bikash Samiti',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple[700],
                ),
              ),
              const SizedBox(height: 10),

              // Tagline
              Text(
                'Empowering Our Community',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.deepPurple[400],
                ),
              ),
              const SizedBox(height: 30),

              // Progress indicator
              const CircularProgressIndicator(
                color: Colors.deepPurple,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
