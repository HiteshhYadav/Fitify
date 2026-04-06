import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app/theme.dart';

class ExerciseSessionScreen extends StatefulWidget {
  final String exerciseName;
  const ExerciseSessionScreen({super.key, required this.exerciseName});

  @override
  State<ExerciseSessionScreen> createState() => _ExerciseSessionScreenState();
}

class _ExerciseSessionScreenState extends State<ExerciseSessionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white, size: 30),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    'Set 1 of 3',
                    style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                  const Icon(Icons.volume_up, color: Colors.white, size: 30),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.camera_alt_outlined, color: Colors.white54, size: 100),
                    const SizedBox(height: 16),
                    Text(
                      'AI Camera Tracking Active',
                      style: GoogleFonts.inter(color: Colors.white54),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: FitifyTheme.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Text(
                    widget.exerciseName,
                    style: GoogleFonts.outfit(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMetric(Icons.repeat, 'Reps', '12/15'),
                      _buildMetric(Icons.monitor_heart, 'Heart', '125 bpm'),
                      _buildMetric(Icons.timeline, 'Form', 'Perfect'),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FloatingActionButton.large(
                        onPressed: () {},
                        backgroundColor: FitifyTheme.primary,
                        child: const Icon(Icons.pause, color: Colors.white, size: 40),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: FitifyTheme.primary),
        const SizedBox(height: 8),
        Text(value, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700)),
        Text(label, style: GoogleFonts.inter(color: FitifyTheme.textSecondary)),
      ],
    );
  }
}
