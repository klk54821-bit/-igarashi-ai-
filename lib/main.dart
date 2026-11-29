import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'screens/chat_screen.dart';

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
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Cloud Blue အမှောင်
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
            // Cloud Blue Gradient
            colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF3B82F6)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Title
              Text(
                'IGARASHI AI',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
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

              // Glass Button 1
              _buildGlassButton(
                context: context,
                title: 'AI နဲ့ စကားပြောမယ်',
                icon: Icons.mic,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChatScreen()),
                  );
                },
                delay: 500,
              ),
              
              const SizedBox(height: 20),

              // Glass Button 2
              _buildGlassButton(
                context: context,
                title: 'နေ့စဉ် သင်ခန်းစာ',
                icon: Icons.book,
                onTap: () {},
                delay: 700,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassButton({
    required BuildContext context,
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    required int delay,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1), // Glass effect
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.3)), // Glass border
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(width: 20),
            Text(
              title,
              style: GoogleFonts.notoSansMyanmar(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: delay.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }
}
