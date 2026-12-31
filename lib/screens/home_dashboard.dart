import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import 'civic_duties_screen.dart';
import 'civic_rights_screen.dart';
import 'government_services_screen.dart';

class _DashboardSectionItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;

  const _DashboardSectionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tag,
  });
}

class HomeDashboard extends StatefulWidget {
  final ValueChanged<int>? onNavigateTab;

  const HomeDashboard({super.key, this.onNavigateTab});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  final _searchController = TextEditingController();
  String _query = '';

  static const List<_DashboardSectionItem> _coreSections = [
    _DashboardSectionItem(
      icon: Icons.gavel_rounded,
      title: 'Civic Rights',
      subtitle: 'Equality, freedom, education & constitutional protections.',
      tag: '6 Modules',
    ),
    _DashboardSectionItem(
      icon: Icons.handshake_rounded,
      title: 'Civic Duties',
      subtitle: 'Responsibilities every citizen owes to the community.',
      tag: '5 Modules',
    ),
    _DashboardSectionItem(
      icon: Icons.account_balance_rounded,
      title: 'Government Services',
      subtitle: 'ID cards, passports, utility portals & public helplines.',
      tag: '8 Services',
    ),
    _DashboardSectionItem(
      icon: Icons.theater_comedy_rounded,
      title: 'Scenarios',
      subtitle: 'Practice real-world civic decisions step by step.',
      tag: '12 Cases',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_DashboardSectionItem> get _filteredSections {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _coreSections;
    return _coreSections
        .where(
          (item) =>
              item.title.toLowerCase().contains(q) ||
              item.subtitle.toLowerCase().contains(q),
        )
        .toList();
  }

  void _openSection(String title) {
    if (title == 'Scenarios' && widget.onNavigateTab != null) {
      widget.onNavigateTab!(2);
      return;
    }
    if ((title == 'Civic Quiz' || title == 'Quiz & Challenges') &&
        widget.onNavigateTab != null) {
      widget.onNavigateTab!(3);
      return;
    }
    if (title == 'Civic Rights') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CivicRightsScreen()),
      );
      return;
    }
    if (title == 'Civic Duties') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CivicDutiesScreen()),
      );
      return;
    }
    if (title == 'Government Services') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const GovernmentServicesScreen()),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title section opened'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final userName = AuthService.instance.currentUser?.name ?? 'Citizen';
    final sections = _filteredSections;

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
              onPressed: () => _openSection('Notifications'),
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
              // Welcome Message
              Text(
                'Welcome back, $userName!',
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 4),
              Text(
                'Explore your rights, duties, and city services today.',
                style: textTheme.bodyMedium,
              ),

              const SizedBox(height: 18),

              // Search Bar
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search rights, duties, services, scenarios...',
                  hintStyle: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppTheme.primaryOrange,
                  ),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppTheme.textMuted,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppTheme.cardWhite,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: AppTheme.primaryOrange,
                      width: 1.6,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Quiz Featured Banner
              InkWell(
                onTap: () => _openSection('Civic Quiz'),
                borderRadius: BorderRadius.circular(24),
                child: Container(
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
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.22),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'DAILY QUIZ',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Test Your Civic Knowledge',
                              style: textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '5 quick questions on rights, duties & governance.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withValues(alpha: 0.92),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Start Quiz',
                                style: TextStyle(
                                  color: AppTheme.deepOrange,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.quiz_rounded,
                          color: Colors.white,
                          size: 38,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 26),

              // Main Sections Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Explore Sections', style: textTheme.titleLarge),
                  Text(
                    '${sections.length} available',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              if (sections.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.search_off_rounded,
                          size: 40,
                          color: AppTheme.textMuted,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No sections match "$_query"',
                          style: textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...sections.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _DashboardCard(
                      item: item,
                      onTap: () => _openSection(item.title),
                    ),
                  ),
                ),

              const SizedBox(height: 12),

              // Quick Quiz Card Link
              _DashboardCard(
                item: const _DashboardSectionItem(
                  icon: Icons.emoji_events_rounded,
                  title: 'Quiz & Challenges',
                  subtitle: 'Track your score and earn citizen badges.',
                  tag: 'Leaderboard',
                ),
                onTap: () => _openSection('Quiz & Challenges'),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final _DashboardSectionItem item;
  final VoidCallback onTap;

  const _DashboardCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: AppTheme.softOrange,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.paleOrangeBorder),
                ),
                child: Icon(
                  item.icon,
                  color: AppTheme.deepOrange,
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(item.title, style: textTheme.titleMedium),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.softOrange,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item.tag,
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
                    Text(item.subtitle, style: textTheme.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppTheme.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
