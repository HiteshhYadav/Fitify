import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app/theme.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  String _selectedFilter = 'All';
  final _searchController = TextEditingController();

  final List<String> _filters = ['All', 'Strength', 'Cardio', 'Yoga', 'HIIT', 'Stretch'];

  final List<_WorkoutPlan> _workouts = [
    _WorkoutPlan('Full Body Blast', 'Intermediate', '45 min', '320 kcal', Icons.fitness_center_rounded, const Color(0xFF6C63FF), const Color(0xFF9F7AEA), 4.8),
    _WorkoutPlan('Fat Burner HIIT', 'Advanced', '25 min', '400 kcal', Icons.local_fire_department_rounded, const Color(0xFFFF6B6B), const Color(0xFFFF9F43), 4.9),
    _WorkoutPlan('Morning Yoga Flow', 'Beginner', '30 min', '150 kcal', Icons.self_improvement_rounded, const Color(0xFF2ED573), const Color(0xFF7BED9F), 4.7),
    _WorkoutPlan('Abs & Core', 'Intermediate', '20 min', '200 kcal', Icons.accessibility_new_rounded, const Color(0xFF54A0FF), const Color(0xFF6C63FF), 4.6),
    _WorkoutPlan('Leg Day Power', 'Advanced', '40 min', '380 kcal', Icons.directions_run_rounded, const Color(0xFFFF9F43), const Color(0xFFFFD93D), 4.5),
    _WorkoutPlan('Upper Body Sculpt', 'Intermediate', '35 min', '280 kcal', Icons.fitness_center_rounded, const Color(0xFF9F7AEA), const Color(0xFFB4B0FF), 4.8),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitifyTheme.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Discover',
                      style: GoogleFonts.outfit(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: FitifyTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Find the perfect workout for you',
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        color: FitifyTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Search bar
                    Container(
                      decoration: BoxDecoration(
                        color: FitifyTheme.surface,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: FitifyTheme.softShadow,
                      ),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search workouts...',
                          prefixIcon: const Icon(Icons.search_rounded,
                              color: FitifyTheme.textTertiary),
                          suffixIcon: Container(
                            margin: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              gradient: FitifyTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.tune_rounded,
                                color: Colors.white, size: 20),
                          ),
                          filled: true,
                          fillColor: FitifyTheme.surface,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Filter chips
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _filters.length,
                        itemBuilder: (context, index) {
                          final isActive = _selectedFilter == _filters[index];
                          return Padding(
                            padding: EdgeInsets.only(right: index < _filters.length - 1 ? 8 : 0),
                            child: GestureDetector(
                              onTap: () => setState(() => _selectedFilter = _filters[index]),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                decoration: BoxDecoration(
                                  color: isActive ? FitifyTheme.primary : FitifyTheme.surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: isActive ? null : Border.all(color: FitifyTheme.divider),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  _filters[index],
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: isActive ? Colors.white : FitifyTheme.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),

            // Featured workout
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: _buildFeaturedWorkout(context),
              ),
            ),

            // Workout grid
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.78,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildWorkoutCard(context, _workouts[index]),
                  childCount: _workouts.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedWorkout(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/workout-detail', arguments: {
          'title': '30-Day Challenge',
          'category': 'Full Body',
          'color': FitifyTheme.primary,
          'icon': Icons.emoji_events_rounded,
        });
      },
      child: Container(
        height: 180,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: FitifyTheme.primaryGradient,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: FitifyTheme.primary.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '🔥 FEATURED',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '30-Day\nTransformation',
                    style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'AI-personalized plan',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.emoji_events_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkoutCard(BuildContext context, _WorkoutPlan workout) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/workout-detail', arguments: {
          'title': workout.name,
          'category': workout.level,
          'color': workout.color1,
          'icon': workout.icon,
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: FitifyTheme.surface,
          borderRadius: BorderRadius.circular(22),
          boxShadow: FitifyTheme.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [workout.color1, workout.color2],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(workout.icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 14),
            Text(
              workout.name,
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: FitifyTheme.textPrimary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              workout.level,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: FitifyTheme.textTertiary,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Icon(Icons.timer_outlined, size: 14, color: FitifyTheme.textTertiary),
                const SizedBox(width: 4),
                Text(
                  workout.duration,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: FitifyTheme.textSecondary,
                  ),
                ),
                const Spacer(),
                Icon(Icons.star_rounded, size: 14, color: FitifyTheme.warning),
                const SizedBox(width: 2),
                Text(
                  workout.rating.toString(),
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: FitifyTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkoutPlan {
  final String name, level, duration, calories;
  final IconData icon;
  final Color color1, color2;
  final double rating;
  _WorkoutPlan(this.name, this.level, this.duration, this.calories, this.icon, this.color1, this.color2, this.rating);
}
