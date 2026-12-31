import 'package:flutter/material.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';
import '../widgets/bookmark_button.dart';

class _CivicDutyItem {
  final IconData icon;
  final String title;
  final String reference;
  final String category;
  final String explanation;
  final String example;

  const _CivicDutyItem({
    required this.icon,
    required this.title,
    required this.reference,
    required this.category,
    required this.explanation,
    required this.example,
  });
}

class CivicDutiesScreen extends StatefulWidget {
  const CivicDutiesScreen({super.key});

  @override
  State<CivicDutiesScreen> createState() => _CivicDutiesScreenState();
}

class _CivicDutiesScreenState extends State<CivicDutiesScreen> {
  static const List<_CivicDutyItem> _duties = [
    _CivicDutyItem(
      icon: Icons.flag_rounded,
      title: 'Respect the Constitution & National Symbols',
      reference: 'Article 51A(a), Constitution of India',
      category: 'Fundamental Duty',
      explanation:
          'Every citizen must abide by the Constitution and respect its ideals, institutions, the National Flag, and the National Anthem.',
      example:
          'Standing respectfully during the National Anthem at public events and hoisting the flag properly.',
    ),
    _CivicDutyItem(
      icon: Icons.diversity_3_rounded,
      title: 'Promote Harmony & Brotherhood',
      reference: 'Article 51A(e), Constitution of India',
      category: 'Fundamental Duty',
      explanation:
          'Promote unity and harmony among all people transcending religious, linguistic, regional, or sectional diversities, and renounce practices derogatory to women.',
      example:
          'Celebrating community festivals together with respect and speaking up against discrimination.',
    ),
    _CivicDutyItem(
      icon: Icons.park_rounded,
      title: 'Protect the Environment & Wildlife',
      reference: 'Article 51A(g), Constitution of India',
      category: 'Fundamental Duty',
      explanation:
          'Protect and improve the natural environment including forests, lakes, rivers, and wildlife, and show compassion for living creatures.',
      example:
          'Reducing single-use plastic, saving water, planting trees, and never littering in parks or rivers.',
    ),
    _CivicDutyItem(
      icon: Icons.science_rounded,
      title: 'Develop Scientific Temper',
      reference: 'Article 51A(h), Constitution of India',
      category: 'Fundamental Duty',
      explanation:
          'Encourage critical thinking, humanism, and the spirit of inquiry and reform rather than blindly following rumors or superstitions.',
      example:
          'Fact-checking health or news messages before forwarding them in family or community groups.',
    ),
    _CivicDutyItem(
      icon: Icons.domain_rounded,
      title: 'Safeguard Public Property',
      reference: 'Article 51A(i), Constitution of India',
      category: 'Fundamental Duty',
      explanation:
          'Protect public property like buses, parks, schools, and monuments, and abjure violence in all forms.',
      example:
          'Avoiding vandalism in public transport and reporting damaged civic infrastructure promptly.',
    ),
    _CivicDutyItem(
      icon: Icons.school_rounded,
      title: 'Ensure Education for Children',
      reference: 'Article 51A(k), Constitution of India',
      category: 'Fundamental Duty',
      explanation:
          'Parents and guardians must provide opportunities for education to their children or wards between the ages of 6 and 14 years.',
      example:
          'Enrolling children in a nearby school and supporting their regular attendance.',
    ),
    _CivicDutyItem(
      icon: Icons.how_to_vote_rounded,
      title: 'Vote Responsibly',
      reference: 'Civic Responsibility',
      category: 'Everyday Duty',
      explanation:
          'Participating in elections is essential to a healthy democracy. Informed voting helps choose accountable leaders.',
      example:
          'Checking candidate backgrounds and casting your vote in local, state, and national elections.',
    ),
    _CivicDutyItem(
      icon: Icons.traffic_rounded,
      title: 'Follow Traffic & Safety Rules',
      reference: 'Civic Responsibility',
      category: 'Everyday Duty',
      explanation:
          'Obeying road rules protects your life and the lives of pedestrians, cyclists, and other motorists.',
      example:
          'Wearing a helmet or seatbelt, stopping at red lights, and giving way to ambulances.',
    ),
    _CivicDutyItem(
      icon: Icons.recycling_rounded,
      title: 'Keep Neighborhoods Clean & Pay Taxes',
      reference: 'Civic Responsibility',
      category: 'Everyday Duty',
      explanation:
          'Segregating household waste and paying taxes honestly fund public services like roads, sanitation, schools, and hospitals.',
      example:
          'Separating wet and dry waste daily and filing taxes accurately on time.',
    ),
  ];

  String _query = '';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filtered = _query.trim().isEmpty
        ? _duties
        : _duties
            .where(
              (d) =>
                  d.title.toLowerCase().contains(_query.toLowerCase()) ||
                  d.reference.toLowerCase().contains(_query.toLowerCase()) ||
                  d.explanation.toLowerCase().contains(_query.toLowerCase()),
            )
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Civic Duties')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search duties or Article 51A...',
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppTheme.primaryOrange,
                ),
                filled: true,
                fillColor: AppTheme.cardWhite,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: AppTheme.primaryOrange,
                    width: 1.6,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              itemCount: filtered.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = filtered[index];
                return Card(
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      leading: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppTheme.softOrange,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.paleOrangeBorder),
                        ),
                        child: Icon(
                          item.icon,
                          color: AppTheme.deepOrange,
                          size: 24,
                        ),
                      ),
                      title: Text(item.title, style: textTheme.titleMedium),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          item.reference,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppTheme.deepOrange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      trailing: BookmarkButton(
                        item: BookmarkItem(
                          id: 'duty_${item.title}',
                          title: item.title,
                          type: 'Duty',
                          subtitle: item.reference,
                        ),
                      ),
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.softOrange,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              item.category,
                              style: const TextStyle(
                                color: AppTheme.deepOrange,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        Text(item.explanation, style: textTheme.bodyMedium),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.softOrange,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppTheme.paleOrangeBorder),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Example',
                                style: TextStyle(
                                  color: AppTheme.deepOrange,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.example,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppTheme.textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
