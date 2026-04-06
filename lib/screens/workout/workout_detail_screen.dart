import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app/theme.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final String title;
  final String category;
  final Color color;
  final IconData icon;

  const WorkoutDetailScreen({
    super.key,
    required this.title,
    required this.category,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitifyTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withValues(alpha: 0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Icon(icon, size: 80, color: Colors.white.withValues(alpha: 0.8)),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: FitifyTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: FitifyTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoItem(Icons.timer, '45 min'),
                      _buildInfoItem(Icons.local_fire_department, '320 kcal'),
                      _buildInfoItem(Icons.fitness_center, '12 exercises'),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Exercises',
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: FitifyTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildExerciseList(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/exercise-session', arguments: {'name': 'Starting...'});
        },
        backgroundColor: FitifyTheme.primary,
        icon: const Icon(Icons.play_arrow),
        label: const Text('Start Workout'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildInfoItem(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: FitifyTheme.primary, size: 28),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            color: FitifyTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildExerciseList() {
    return Column(
      children: List.generate(
        5,
        (index) => ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: FitifyTheme.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.image, color: FitifyTheme.textTertiary),
          ),
          title: Text(
            'Exercise ${index + 1}',
            style: GoogleFonts.inter(fontWeight: FontWeight.w600),
          ),
          subtitle: const Text('3 sets x 12 reps'),
          trailing: const Icon(Icons.play_circle_outline, color: FitifyTheme.primary),
        ),
      ),
    );
  }
}
