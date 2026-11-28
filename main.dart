import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'screens/chat_screen.dart'; // ဒီဟာလေး အသစ်ထည့်ထားတယ်

void main() {
  runApp(const IgarashiApp());
}

class IgarashiApp extends StatelessWidget {
  const IgarashiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IGARASHI AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1A1A2E),
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F3460)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // App Name
              Text(
                'IGARASHI AI',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                  color: Colors.white,
                ),
              ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2, end: 0),
              
              const SizedBox(height: 10),
              
              // Tagline
              Text(
                'သင့်ရဲ့ ဂျပန်စကားပြော သူငယ်ချင်း',
                textAlign: TextAlign.center,
                style: GoogleFonts.notoSansMyanmar(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ).animate().fadeIn(delay: 300.ms, duration: 800.ms),

              const SizedBox(height: 60),

              // Button 1 (AI နဲ့ စကားပြောမယ်)
              _buildGlassButton(
                title: 'AI နဲ့ စကားပြောမယ်',
                icon: Icons.mic,
                onTap: () {
                  // ChatScreen ကို သွားဖို့ ချိတ်ဆက်ထားတယ်
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChatScreen()),
                  );
                },
                delay: 500,
              ),
              
              const SizedBox(height: 20),

              // Button 2 (နေ့စဉ် သင်ခန်းစာ)
              _buildGlassButton(
                title: 'နေ့စဉ် သင်ခန်းစာ',
                icon: Icons.book,
                onTap: () {
                  // နောက်မှ ထည့်မယ်
                },
                delay: 700,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassButton({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    required int delay,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(width: 15),
            Text(
              title,
              style: GoogleFonts.notoSansMyanmar(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: delay.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }
}
