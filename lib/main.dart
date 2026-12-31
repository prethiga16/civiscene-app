import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'screens/bookmarks_screen.dart';
import 'screens/civic_duties_screen.dart';
import 'screens/civic_rights_screen.dart';
import 'screens/government_services_screen.dart';
import 'screens/home_dashboard.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/scenarios_screen.dart';
import 'screens/splash_screen.dart';
import 'l10n/app_strings.dart';
import 'services/auth_service.dart';
import 'services/bookmark_service.dart';
import 'services/local_storage_service.dart';
import 'services/notification_service.dart';
import 'services/settings_service.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await BookmarkService.instance.init();
  await NotificationService.instance.init();
  await SettingsService.instance.init();
  await LocalStorageService.instance.init();
  runApp(const CivisceneApp());
}

class CivisceneApp extends StatelessWidget {
  const CivisceneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: SettingsService.instance,
      builder: (context, _) {
        final settings = SettingsService.instance;
        return MaterialApp(
          title: 'Civiscene',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settings.themeMode,
          home: const SplashScreen(
            nextScreen: OnboardingScreen(
              nextScreen: LoginScreen(nextScreen: MainShell()),
            ),
          ),
        );
      },
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _onTabSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeDashboard(onNavigateTab: _onTabSelected),
      ExploreTab(onNavigateTab: _onTabSelected),
      const ScenariosScreen(),
      const QuizScreen(),
      ProfileScreen(
        onStartQuiz: () => _onTabSelected(3),
        onSignOut: () {
          AuthService.instance.logout();
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const LoginScreen(nextScreen: MainShell()),
            ),
            (route) => false,
          );
        },
      ),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: KeyedSubtree(
          key: ValueKey<int>(_selectedIndex),
          child: pages[_selectedIndex],
        ),
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: SettingsService.instance,
        builder: (context, _) {
          final lang = SettingsService.instance.languageCode;
          return NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onTabSelected,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home_rounded),
                label: AppStrings.tr('home', lang),
              ),
              NavigationDestination(
                icon: const Icon(Icons.explore_outlined),
                selectedIcon: const Icon(Icons.explore_rounded),
                label: AppStrings.tr('explore', lang),
              ),
              NavigationDestination(
                icon: const Icon(Icons.theater_comedy_outlined),
                selectedIcon: const Icon(Icons.theater_comedy_rounded),
                label: AppStrings.tr('scenarios', lang),
              ),
              NavigationDestination(
                icon: const Icon(Icons.quiz_outlined),
                selectedIcon: const Icon(Icons.quiz_rounded),
                label: AppStrings.tr('quiz', lang),
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline_rounded),
                selectedIcon: const Icon(Icons.person_rounded),
                label: AppStrings.tr('profile', lang),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HOME TAB
// ---------------------------------------------------------------------------
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: AppTheme.cardWhite,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryOrange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.location_city_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              const Text('Civiscene'),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_rounded),
              tooltip: 'Notifications',
            ),
            const SizedBox(width: 4),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Hero Banner Card
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryOrange, AppTheme.deepOrange],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryOrange.withValues(alpha: 0.28),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: Colors.white,
                            size: 14,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Your City, Live',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Build a better\ncommunity together',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Discover local updates, report civic issues, and stay connected.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.92),
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.campaign_rounded, size: 18),
                      label: const Text('Report an Issue'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppTheme.deepOrange,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        textStyle: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Quick Stats Row
              Row(
                children: const [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.check_circle_rounded,
                      value: '142',
                      label: 'Resolved',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.pending_actions_rounded,
                      value: '18',
                      label: 'In Progress',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.groups_rounded,
                      value: '2.4k',
                      label: 'Citizens',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Categories
              Text('Quick Actions', style: textTheme.titleLarge),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _QuickActionItem(
                    icon: Icons.construction_rounded,
                    label: 'Roads',
                  ),
                  _QuickActionItem(
                    icon: Icons.lightbulb_outline_rounded,
                    label: 'Lights',
                  ),
                  _QuickActionItem(
                    icon: Icons.recycling_rounded,
                    label: 'Waste',
                  ),
                  _QuickActionItem(
                    icon: Icons.park_rounded,
                    label: 'Parks',
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Recent Activity Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Recent Updates', style: textTheme.titleLarge),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        color: AppTheme.deepOrange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const _UpdateCard(
                icon: Icons.lightbulb_rounded,
                title: 'Streetlight Restored',
                location: 'Oakwood Avenue • 2h ago',
                description:
                    'Three streetlights near the park entrance have been repaired and tested.',
                statusLabel: 'Resolved',
              ),
              const SizedBox(height: 12),
              const _UpdateCard(
                icon: Icons.park_rounded,
                title: 'Community Clean-Up Drive',
                location: 'Central Plaza • Tomorrow',
                description:
                    'Join neighbors this Saturday at 8:00 AM for a greener neighborhood.',
                statusLabel: 'Upcoming',
              ),
              const SizedBox(height: 12),
              const _UpdateCard(
                icon: Icons.water_drop_rounded,
                title: 'Water Main Inspection',
                location: 'Maple Street • 5h ago',
                description:
                    'Scheduled maintenance is underway; normal flow expected by evening.',
                statusLabel: 'Active',
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: AppTheme.cardWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primaryOrange, size: 22),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textMuted,
                ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickActionItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppTheme.softOrange,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.paleOrangeBorder),
          ),
          child: Icon(icon, color: AppTheme.deepOrange, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textDark,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
        ),
      ],
    );
  }
}

class _UpdateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String location;
  final String description;
  final String statusLabel;

  const _UpdateCard({
    required this.icon,
    required this.title,
    required this.location,
    required this.description,
    required this.statusLabel,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.softOrange,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppTheme.primaryOrange, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(title, style: textTheme.titleMedium),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.softOrange,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          statusLabel,
                          style: const TextStyle(
                            color: AppTheme.deepOrange,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textMuted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(description, style: textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// EXPLORE TAB
// ---------------------------------------------------------------------------
class ExploreTab extends StatefulWidget {
  final ValueChanged<int>? onNavigateTab;

  const ExploreTab({super.key, this.onNavigateTab});

  @override
  State<ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<ExploreTab> {
  static const List<String> _categories = [
    'All',
    'Rights',
    'Duties',
    'Services',
    'Scenarios',
    'Quiz',
  ];

  static const List<({IconData icon, String title, String subtitle, String category})>
      _topics = [
    (
      icon: Icons.gavel_rounded,
      title: 'Civic Rights',
      subtitle: 'Fundamental Rights, RTE, Consumer & RTI',
      category: 'Rights',
    ),
    (
      icon: Icons.handshake_rounded,
      title: 'Civic Duties',
      subtitle: 'Article 51A & everyday responsibilities',
      category: 'Duties',
    ),
    (
      icon: Icons.account_balance_rounded,
      title: 'Government Services',
      subtitle: 'Aadhaar, PAN, Passport, Voter ID & DL',
      category: 'Services',
    ),
    (
      icon: Icons.theater_comedy_rounded,
      title: 'Real-Life Scenarios',
      subtitle: '30 practical civic situations',
      category: 'Scenarios',
    ),
    (
      icon: Icons.quiz_rounded,
      title: 'Daily Quiz',
      subtitle: 'Test your civic knowledge',
      category: 'Quiz',
    ),
    (
      icon: Icons.verified_rounded,
      title: 'Certificates',
      subtitle: 'Birth, Income, Caste & Domicile',
      category: 'Services',
    ),
  ];

  String _selectedCategory = 'All';

  void _openTopic(String category) {
    switch (category) {
      case 'Rights':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CivicRightsScreen()),
        );
      case 'Duties':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CivicDutiesScreen()),
        );
      case 'Services':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const GovernmentServicesScreen()),
        );
      case 'Scenarios':
        widget.onNavigateTab?.call(2);
      case 'Quiz':
        widget.onNavigateTab?.call(3);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'All'
        ? _topics
        : _topics.where((t) => t.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: _categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = cat == _selectedCategory;
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                  selectedColor: AppTheme.primaryOrange,
                  backgroundColor: AppTheme.cardWhite,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                  side: BorderSide(
                    color: isSelected
                        ? AppTheme.primaryOrange
                        : const Color(0xFFE5E7EB),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: GridView.builder(
                itemCount: filtered.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  return Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => _openTopic(item.category),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppTheme.softOrange,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                item.icon,
                                color: AppTheme.deepOrange,
                                size: 26,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.subtitle,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppTheme.textMuted),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// REPORT TAB
// ---------------------------------------------------------------------------
class ReportTab extends StatelessWidget {
  const ReportTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Report Issue')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.add_a_photo_rounded,
                      color: AppTheme.primaryOrange,
                      size: 36,
                    ),
                    const SizedBox(height: 12),
                    Text('Submit a Civic Report', style: textTheme.titleLarge),
                    const SizedBox(height: 6),
                    Text(
                      'Help keep your neighborhood safe and clean by reporting issues quickly.',
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Report form coming soon!'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.send_rounded, size: 18),
                      label: const Text('Start New Report'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PROFILE TAB
// ---------------------------------------------------------------------------
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final user = AuthService.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: AppTheme.softOrange,
                    child: Icon(
                      Icons.person_rounded,
                      color: AppTheme.deepOrange,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.name ?? 'Alex Citizen',
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user?.email ?? 'Active Community Member',
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _ProfileOptionTile(
            icon: Icons.history_rounded,
            title: 'My Activity',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('My Activity opened'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          _ProfileOptionTile(
            icon: Icons.bookmark_rounded,
            title: 'Saved Bookmarks',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const BookmarksScreen()),
              );
            },
          ),
          const SizedBox(height: 10),
          _ProfileOptionTile(
            icon: Icons.logout_rounded,
            title: 'Sign Out',
            onTap: () {
              AuthService.instance.logout();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(nextScreen: MainShell()),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ProfileOptionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryOrange),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: AppTheme.textMuted,
        ),
        onTap: onTap,
      ),
    );
  }
}
