import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../services/auth_service.dart';
import '../services/bookmark_service.dart';
import '../services/local_storage_service.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';
import 'bookmarks_screen.dart';
import 'notes_screen.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onSignOut;
  final VoidCallback? onStartQuiz;

  const ProfileScreen({
    super.key,
    required this.onSignOut,
    this.onStartQuiz,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;

  void _openAccountSettings() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return ListenableBuilder(
          listenable: SettingsService.instance,
          builder: (context, _) {
            final settings = SettingsService.instance;
            final lang = settings.languageCode;
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.tr('settings', lang),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppTheme.primaryOrange,
                    secondary: const Icon(
                      Icons.dark_mode_outlined,
                      color: AppTheme.primaryOrange,
                    ),
                    title: Text(AppStrings.tr('dark_mode', lang)),
                    value: settings.isDarkMode,
                    onChanged: settings.setDarkMode,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppStrings.tr('language', lang),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('English'),
                        selected: lang == 'en',
                        onSelected: (_) => settings.setLanguage('en'),
                        selectedColor: AppTheme.primaryOrange,
                        labelStyle: TextStyle(
                          color: lang == 'en' ? Colors.white : null,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      ChoiceChip(
                        label: const Text('தமிழ்'),
                        selected: lang == 'ta',
                        onSelected: (_) => settings.setLanguage('ta'),
                        selectedColor: AppTheme.primaryOrange,
                        labelStyle: TextStyle(
                          color: lang == 'ta' ? Colors.white : null,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      ChoiceChip(
                        label: const Text('हिन्दी'),
                        selected: lang == 'hi',
                        onSelected: (_) => settings.setLanguage('hi'),
                        selectedColor: AppTheme.primaryOrange,
                        labelStyle: TextStyle(
                          color: lang == 'hi' ? Colors.white : null,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppTheme.primaryOrange,
                    title: const Text('Push Notifications'),
                    subtitle: const Text('Daily civic tips and quiz reminders'),
                    value: _notificationsEnabled,
                    onChanged: (value) {
                      setState(() => _notificationsEnabled = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(AppStrings.tr('done', lang)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final user = AuthService.instance.currentUser;
    final displayName = user?.name ?? 'Alex Citizen';
    final displayEmail = user?.email ?? 'demo@civiscene.app';
    final initials = displayName
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // User Details Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppTheme.primaryOrange,
                    child: Text(
                      initials.isEmpty ? 'C' : initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(displayName, style: textTheme.titleLarge),
                        const SizedBox(height: 2),
                        Text(displayEmail, style: textTheme.bodyMedium),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.softOrange,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Active Citizen',
                            style: TextStyle(
                              color: AppTheme.deepOrange,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Learning Progress Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Learning Progress', style: textTheme.titleMedium),
                      const Text(
                        '4 / 4 Topics',
                        style: TextStyle(
                          color: AppTheme.deepOrange,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const _ProgressRow(label: 'Civic Rights (9)', progress: 0.65),
                  const SizedBox(height: 8),
                  const _ProgressRow(label: 'Civic Duties (9)', progress: 0.50),
                  const SizedBox(height: 8),
                  const _ProgressRow(
                    label: 'Government Services (7)',
                    progress: 0.40,
                  ),
                  const SizedBox(height: 8),
                  const _ProgressRow(label: 'Scenarios (30)', progress: 0.30),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Quiz History Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Quiz History', style: textTheme.titleMedium),
                      TextButton(
                        onPressed: widget.onStartQuiz,
                        child: const Text(
                          'Take Quiz',
                          style: TextStyle(
                            color: AppTheme.deepOrange,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const _QuizHistoryRow(
                    title: 'Civic Rights Practice',
                    score: '18 / 25',
                    percent: '72%',
                  ),
                  const Divider(height: 16),
                  const _QuizHistoryRow(
                    title: 'Indian Constitution Basics',
                    score: '21 / 25',
                    percent: '84%',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Bookmarks
          ListenableBuilder(
            listenable: BookmarkService.instance,
            builder: (context, _) {
              final count = BookmarkService.instance.items.length;
              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.bookmark_rounded,
                    color: AppTheme.primaryOrange,
                  ),
                  title: Text('Saved Bookmarks', style: textTheme.titleMedium),
                  subtitle: Text(
                    count == 0 ? 'No saved items yet' : '$count saved items',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textMuted,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: AppTheme.textMuted,
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const BookmarksScreen(),
                      ),
                    );
                  },
                ),
              );
            },
          ),

          const SizedBox(height: 10),

          // My Notes (Offline)
          ListenableBuilder(
            listenable: LocalStorageService.instance,
            builder: (context, _) {
              final noteCount = LocalStorageService.instance.notes.length;
              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.note_alt_outlined,
                    color: AppTheme.primaryOrange,
                  ),
                  title: Text('My Notes (Offline)', style: textTheme.titleMedium),
                  subtitle: Text(
                    noteCount == 0
                        ? 'Save personal study notes offline'
                        : '$noteCount saved notes',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textMuted,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: AppTheme.textMuted,
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const NotesScreen()),
                    );
                  },
                ),
              );
            },
          ),

          const SizedBox(height: 10),

          // Account Settings
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.settings_outlined,
                color: AppTheme.primaryOrange,
              ),
              title: Text('Account Settings', style: textTheme.titleMedium),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: AppTheme.textMuted,
              ),
              onTap: _openAccountSettings,
            ),
          ),

          const SizedBox(height: 10),

          // Sign Out
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.logout_rounded,
                color: Colors.redAccent,
              ),
              title: Text(
                'Sign Out',
                style: textTheme.titleMedium?.copyWith(color: Colors.redAccent),
              ),
              onTap: widget.onSignOut,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final String label;
  final double progress;

  const _ProgressRow({required this.label, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
            Text(
              '${(progress * 100).round()}%',
              style: const TextStyle(
                color: AppTheme.deepOrange,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: AppTheme.softOrange,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppTheme.primaryOrange,
            ),
          ),
        ),
      ],
    );
  }
}

class _QuizHistoryRow extends StatelessWidget {
  final String title;
  final String score;
  final String percent;

  const _QuizHistoryRow({
    required this.title,
    required this.score,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.softOrange,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.quiz_rounded,
            color: AppTheme.deepOrange,
            size: 18,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.bodyLarge),
              Text(
                'Score: $score',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textMuted,
                    ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFECFDF5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            percent,
            style: const TextStyle(
              color: Color(0xFF059669),
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
