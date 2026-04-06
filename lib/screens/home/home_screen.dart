import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../app/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitifyTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildHeader(context),
              const SizedBox(height: 24),
              _buildDailyGoalCard(),
              const SizedBox(height: 24),
              _buildQuickActions(context),
              const SizedBox(height: 28),
              _buildSectionTitle('Today\'s Plan', 'View All'),
              const SizedBox(height: 16),
              _buildTodaysPlan(context),
              const SizedBox(height: 28),
              _buildSectionTitle('Workout Categories', 'See All'),
              const SizedBox(height: 16),
              _buildWorkoutCategories(context),
              const SizedBox(height: 28),
              _buildSectionTitle('Recent Activity', ''),
              const SizedBox(height: 16),
              _buildRecentActivity(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: FitifyTheme.primaryGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(
            child: Text(
              'H',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning 👋',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: FitifyTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Hitesh Yadav',
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: FitifyTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: FitifyTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Stack(
            children: [
              const Center(
                child: Icon(Icons.notifications_outlined,
                    color: FitifyTheme.textPrimary, size: 22),
              ),
              Positioned(
                top: 10,
                right: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: FitifyTheme.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDailyGoalCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: FitifyTheme.primaryGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: FitifyTheme.primary.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Goal',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '73%',
                  style: GoogleFonts.outfit(
                    fontSize: 42,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '3 of 4 exercises done',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildStatChip(Icons.local_fire_department_rounded, '420 kcal'),
                    const SizedBox(width: 12),
                    _buildStatChip(Icons.timer_outlined, '45 min'),
                  ],
                ),
              ],
            ),
          ),
          CircularPercentIndicator(
            radius: 55,
            lineWidth: 10,
            percent: 0.73,
            center: const Icon(
              Icons.fitness_center_rounded,
              color: Colors.white,
              size: 28,
            ),
            progressColor: Colors.white,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            circularStrokeCap: CircularStrokeCap.round,
            animation: true,
            animationDuration: 1200,
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      _QuickAction('AI Coach', Icons.smart_toy_rounded, FitifyTheme.primary, const Color(0xFFEEEDFF)),
      _QuickAction('EMG Scan', Icons.monitor_heart_rounded, FitifyTheme.accent, const Color(0xFFFFEDED)),
      _QuickAction('Diet Plan', Icons.restaurant_rounded, FitifyTheme.accentOrange, const Color(0xFFFFF3E8)),
      _QuickAction('Progress', Icons.trending_up_rounded, FitifyTheme.success, const Color(0xFFE8FFF1)),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions.map((action) {
        return GestureDetector(
          onTap: () {},
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: action.bgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(action.icon, color: action.color, size: 28),
              ),
              const SizedBox(height: 8),
              Text(
                action.label,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: FitifyTheme.textSecondary,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSectionTitle(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: FitifyTheme.textPrimary,
          ),
        ),
        if (action.isNotEmpty)
          Text(
            action,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: FitifyTheme.primary,
            ),
          ),
      ],
    );
  }

  Widget _buildTodaysPlan(BuildContext context) {
    final exercises = [
      _ExerciseItem('Push-ups', '3 sets × 15 reps', Icons.fitness_center_rounded, FitifyTheme.primary, true),
      _ExerciseItem('Squats', '4 sets × 12 reps', Icons.accessibility_new_rounded, FitifyTheme.accent, true),
      _ExerciseItem('Plank', '3 sets × 45 sec', Icons.timer_rounded, FitifyTheme.accentOrange, true),
      _ExerciseItem('Lunges', '3 sets × 10 reps', Icons.directions_walk_rounded, FitifyTheme.success, false),
    ];

    return Column(
      children: exercises.map((exercise) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/exercise-session', arguments: {
                'name': exercise.name,
              });
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: FitifyTheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: FitifyTheme.softShadow,
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: exercise.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(exercise.icon, color: exercise.color, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exercise.name,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: FitifyTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          exercise.detail,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: FitifyTheme.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: exercise.completed
                          ? FitifyTheme.success.withValues(alpha: 0.12)
                          : FitifyTheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      exercise.completed
                          ? Icons.check_rounded
                          : Icons.play_arrow_rounded,
                      color: exercise.completed
                          ? FitifyTheme.success
                          : FitifyTheme.textTertiary,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildWorkoutCategories(BuildContext context) {
    final categories = [
      _Category('Upper Body', '12 exercises', Icons.fitness_center_rounded, const Color(0xFF6C63FF), const Color(0xFF9F7AEA)),
      _Category('Lower Body', '10 exercises', Icons.directions_run_rounded, const Color(0xFFFF6B6B), const Color(0xFFFF9F43)),
      _Category('Core', '8 exercises', Icons.accessibility_new_rounded, const Color(0xFF54A0FF), const Color(0xFF6C63FF)),
      _Category('Cardio', '6 exercises', Icons.favorite_rounded, const Color(0xFF2ED573), const Color(0xFF7BED9F)),
    ];

    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/workout-detail', arguments: {
                'title': cat.name,
                'category': cat.subtitle,
                'color': cat.color1,
                'icon': cat.icon,
              });
            },
            child: Container(
              width: 150,
              margin: EdgeInsets.only(right: index < categories.length - 1 ? 14 : 0),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [cat.color1, cat.color2],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: cat.color1.withValues(alpha: 0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(cat.icon, color: Colors.white, size: 22),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cat.name,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        cat.subtitle,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      _ActivityItem('Morning Yoga', '25 min • 120 kcal', '8:30 AM', Icons.self_improvement_rounded, FitifyTheme.primary),
      _ActivityItem('HIIT Session', '18 min • 280 kcal', 'Yesterday', Icons.local_fire_department_rounded, FitifyTheme.accent),
      _ActivityItem('Evening Run', '35 min • 350 kcal', 'Yesterday', Icons.directions_run_rounded, FitifyTheme.success),
    ];

    return Column(
      children: activities.map((activity) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: FitifyTheme.surface,
              borderRadius: BorderRadius.circular(18),
              boxShadow: FitifyTheme.softShadow,
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: activity.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(activity.icon, color: activity.color, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activity.name,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: FitifyTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activity.detail,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: FitifyTheme.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  activity.time,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: FitifyTheme.textTertiary,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _QuickAction {
  final String label;
  final IconData icon;
  final Color color;
  final Color bgColor;
  _QuickAction(this.label, this.icon, this.color, this.bgColor);
}

class _ExerciseItem {
  final String name, detail;
  final IconData icon;
  final Color color;
  final bool completed;
  _ExerciseItem(this.name, this.detail, this.icon, this.color, this.completed);
}

class _Category {
  final String name, subtitle;
  final IconData icon;
  final Color color1, color2;
  _Category(this.name, this.subtitle, this.icon, this.color1, this.color2);
}

class _ActivityItem {
  final String name, detail, time;
  final IconData icon;
  final Color color;
  _ActivityItem(this.name, this.detail, this.time, this.icon, this.color);
}
