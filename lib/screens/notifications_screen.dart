import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _factIndex = DateTime.now().day % NotificationService.dailyFacts.length;

  void _nextFact() {
    setState(() {
      _factIndex = (_factIndex + 1) % NotificationService.dailyFacts.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final fact = NotificationService.dailyFacts[_factIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications & Facts')),
      body: ListenableBuilder(
        listenable: NotificationService.instance,
        builder: (context, _) {
          final service = NotificationService.instance;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Daily Civic Fact Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryOrange, AppTheme.deepOrange],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryOrange.withValues(alpha: 0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.lightbulb_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'DAILY CIVIC FACT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      fact,
                      style: textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextButton.icon(
                      onPressed: _nextFact,
                      icon: const Icon(
                        Icons.refresh_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      label: const Text(
                        'Next Fact',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              Text('Optional Preferences', style: textTheme.titleLarge),
              const SizedBox(height: 12),

              Card(
                child: SwitchListTile(
                  activeThumbColor: AppTheme.primaryOrange,
                  secondary: const Icon(
                    Icons.lightbulb_outline_rounded,
                    color: AppTheme.primaryOrange,
                  ),
                  title: Text('Daily Civic Facts', style: textTheme.titleMedium),
                  subtitle: const Text(
                    'Receive one bite-sized constitutional or civic fact every morning.',
                  ),
                  value: service.dailyFactsEnabled,
                  onChanged: service.setDailyFacts,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: SwitchListTile(
                  activeThumbColor: AppTheme.primaryOrange,
                  secondary: const Icon(
                    Icons.schedule_rounded,
                    color: AppTheme.primaryOrange,
                  ),
                  title: Text(
                    'Learning Reminders',
                    style: textTheme.titleMedium,
                  ),
                  subtitle: const Text(
                    'Gentle reminders to explore rights, duties, and scenarios.',
                  ),
                  value: service.learningRemindersEnabled,
                  onChanged: service.setLearningReminders,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: SwitchListTile(
                  activeThumbColor: AppTheme.primaryOrange,
                  secondary: const Icon(
                    Icons.quiz_outlined,
                    color: AppTheme.primaryOrange,
                  ),
                  title: Text(
                    'Quiz Notifications',
                    style: textTheme.titleMedium,
                  ),
                  subtitle: const Text(
                    'Alerts when new quiz challenges are ready to play.',
                  ),
                  value: service.quizNotificationsEnabled,
                  onChanged: service.setQuizNotifications,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
