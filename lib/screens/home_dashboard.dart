import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import 'civic_duties_screen.dart';
import 'civic_rights_screen.dart';
import 'government_services_screen.dart';
import 'notifications_screen.dart';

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

class _SearchEntry {
  final IconData icon;
  final String title;
  final String type; // Right, Duty, Service, Scenario
  final String subtitle;

  const _SearchEntry({
    required this.icon,
    required this.title,
    required this.type,
    required this.subtitle,
  });
}

class _HomeDashboardState extends State<HomeDashboard> {
  final _searchController = TextEditingController();
  String _query = '';

  static const List<_DashboardSectionItem> _coreSections = [
    _DashboardSectionItem(
      icon: Icons.gavel_rounded,
      title: 'Civic Rights',
      subtitle: 'Equality, freedom, education & constitutional protections.',
      tag: '9 Rights',
    ),
    _DashboardSectionItem(
      icon: Icons.handshake_rounded,
      title: 'Civic Duties',
      subtitle: 'Responsibilities every citizen owes to the community.',
      tag: '9 Duties',
    ),
    _DashboardSectionItem(
      icon: Icons.account_balance_rounded,
      title: 'Government Services',
      subtitle: 'Aadhaar, PAN, passport, voter ID, DL & ration card.',
      tag: '7 Services',
    ),
    _DashboardSectionItem(
      icon: Icons.theater_comedy_rounded,
      title: 'Scenarios',
      subtitle: 'Practice 30 real-world civic decisions step by step.',
      tag: '30 Cases',
    ),
  ];

  static const List<_SearchEntry> _searchIndex = [
    // Civic Rights
    _SearchEntry(icon: Icons.balance_rounded, title: 'Right to Equality', type: 'Right', subtitle: 'Articles 14–18, Constitution of India'),
    _SearchEntry(icon: Icons.record_voice_over_rounded, title: 'Right to Freedom', type: 'Right', subtitle: 'Articles 19–22, Constitution of India'),
    _SearchEntry(icon: Icons.shield_rounded, title: 'Right against Exploitation', type: 'Right', subtitle: 'Articles 23–24, Constitution of India'),
    _SearchEntry(icon: Icons.temple_hindu_rounded, title: 'Right to Freedom of Religion', type: 'Right', subtitle: 'Articles 25–28, Constitution of India'),
    _SearchEntry(icon: Icons.menu_book_rounded, title: 'Cultural and Educational Rights', type: 'Right', subtitle: 'Articles 29–30, Constitution of India'),
    _SearchEntry(icon: Icons.gavel_rounded, title: 'Right to Constitutional Remedies', type: 'Right', subtitle: 'Article 32, Constitution of India'),
    _SearchEntry(icon: Icons.school_rounded, title: 'Right to Education (RTE)', type: 'Right', subtitle: 'Article 21A & RTE Act, 2009'),
    _SearchEntry(icon: Icons.shopping_bag_rounded, title: 'Consumer Rights', type: 'Right', subtitle: 'Consumer Protection Act, 2019'),
    _SearchEntry(icon: Icons.info_outline_rounded, title: 'Right to Information (RTI)', type: 'Right', subtitle: 'RTI Act, 2005'),
    // Civic Duties
    _SearchEntry(icon: Icons.flag_rounded, title: 'Respect Constitution & National Symbols', type: 'Duty', subtitle: 'Article 51A(a)'),
    _SearchEntry(icon: Icons.diversity_3_rounded, title: 'Promote Harmony & Brotherhood', type: 'Duty', subtitle: 'Article 51A(e)'),
    _SearchEntry(icon: Icons.park_rounded, title: 'Protect Environment & Wildlife', type: 'Duty', subtitle: 'Article 51A(g)'),
    _SearchEntry(icon: Icons.science_rounded, title: 'Develop Scientific Temper', type: 'Duty', subtitle: 'Article 51A(h)'),
    _SearchEntry(icon: Icons.domain_rounded, title: 'Safeguard Public Property', type: 'Duty', subtitle: 'Article 51A(i)'),
    _SearchEntry(icon: Icons.school_rounded, title: 'Ensure Education for Children', type: 'Duty', subtitle: 'Article 51A(k)'),
    _SearchEntry(icon: Icons.how_to_vote_rounded, title: 'Vote Responsibly', type: 'Duty', subtitle: 'Everyday civic duty'),
    _SearchEntry(icon: Icons.traffic_rounded, title: 'Follow Traffic & Safety Rules', type: 'Duty', subtitle: 'Everyday civic duty'),
    _SearchEntry(icon: Icons.recycling_rounded, title: 'Cleanliness & Paying Taxes', type: 'Duty', subtitle: 'Everyday civic duty'),
    // Government Services
    _SearchEntry(icon: Icons.fingerprint_rounded, title: 'Aadhaar Card', type: 'Service', subtitle: 'UIDAI • myaadhaar.uidai.gov.in'),
    _SearchEntry(icon: Icons.credit_card_rounded, title: 'PAN Card', type: 'Service', subtitle: 'Income Tax Dept / NSDL'),
    _SearchEntry(icon: Icons.flight_takeoff_rounded, title: 'Passport', type: 'Service', subtitle: 'Passport Seva • passportindia.gov.in'),
    _SearchEntry(icon: Icons.how_to_vote_rounded, title: 'Voter ID (EPIC)', type: 'Service', subtitle: 'Election Commission • voters.eci.gov.in'),
    _SearchEntry(icon: Icons.directions_car_rounded, title: 'Driving Licence', type: 'Service', subtitle: 'Parivahan • parivahan.gov.in'),
    _SearchEntry(icon: Icons.rice_bowl_rounded, title: 'Ration Card', type: 'Service', subtitle: 'NFSA • nfsa.gov.in'),
    _SearchEntry(icon: Icons.verified_rounded, title: 'Certificates (Birth, Income, Caste)', type: 'Service', subtitle: 'DigiLocker & State e-District'),
    // Real-life Scenarios
    _SearchEntry(icon: Icons.two_wheeler_rounded, title: 'Riding Without a Helmet', type: 'Scenario', subtitle: 'Traffic Rules'),
    _SearchEntry(icon: Icons.local_hospital_rounded, title: 'Blocking an Ambulance', type: 'Scenario', subtitle: 'Traffic Rules'),
    _SearchEntry(icon: Icons.directions_bus_rounded, title: 'Vandalism in Public Bus', type: 'Scenario', subtitle: 'Public Property'),
    _SearchEntry(icon: Icons.work_outline_rounded, title: 'Bias in Job Hiring', type: 'Scenario', subtitle: 'Discrimination'),
    _SearchEntry(icon: Icons.how_to_vote_rounded, title: 'Cash for Votes', type: 'Scenario', subtitle: 'Voting'),
    _SearchEntry(icon: Icons.receipt_long_rounded, title: 'Overcharging Above MRP', type: 'Scenario', subtitle: 'Consumer Complaints'),
    _SearchEntry(icon: Icons.recycling_rounded, title: 'Mixed Waste Disposal', type: 'Scenario', subtitle: 'Environment'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_SearchEntry> get _searchResults {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return _searchIndex
        .where(
          (entry) =>
              entry.title.toLowerCase().contains(q) ||
              entry.type.toLowerCase().contains(q) ||
              entry.subtitle.toLowerCase().contains(q),
        )
        .toList();
  }

  void _openSearchEntry(_SearchEntry entry) {
    switch (entry.type) {
      case 'Right':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CivicRightsScreen()),
        );
      case 'Duty':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CivicDutiesScreen()),
        );
      case 'Service':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const GovernmentServicesScreen()),
        );
      case 'Scenario':
        widget.onNavigateTab?.call(2);
    }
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
    if (title == 'Notifications') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const NotificationsScreen()),
      );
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
    final isSearching = _query.trim().isNotEmpty;
    final searchResults = _searchResults;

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

              if (isSearching) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Search Results', style: textTheme.titleLarge),
                    Text(
                      '${searchResults.length} found',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (searchResults.isEmpty)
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
                            'No results for "$_query"',
                            style: textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...searchResults.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppTheme.softOrange,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              entry.icon,
                              color: AppTheme.deepOrange,
                            ),
                          ),
                          title: Text(
                            entry.title,
                            style: textTheme.titleMedium,
                          ),
                          subtitle: Text(
                            entry.subtitle,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppTheme.textMuted,
                            ),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.softOrange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              entry.type,
                              style: const TextStyle(
                                color: AppTheme.deepOrange,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          onTap: () => _openSearchEntry(entry),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
              ],

              // Main Sections Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Explore Sections', style: textTheme.titleLarge),
                  Text(
                    '${_coreSections.length} available',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              ..._coreSections.map(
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
