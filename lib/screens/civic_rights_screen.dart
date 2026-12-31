import 'package:flutter/material.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';
import '../widgets/bookmark_button.dart';

class _CivicRightItem {
  final IconData icon;
  final String title;
  final String reference;
  final String category;
  final String explanation;
  final String example;

  const _CivicRightItem({
    required this.icon,
    required this.title,
    required this.reference,
    required this.category,
    required this.explanation,
    required this.example,
  });
}

class CivicRightsScreen extends StatefulWidget {
  const CivicRightsScreen({super.key});

  @override
  State<CivicRightsScreen> createState() => _CivicRightsScreenState();
}

class _CivicRightsScreenState extends State<CivicRightsScreen> {
  static const List<_CivicRightItem> _rights = [
    _CivicRightItem(
      icon: Icons.balance_rounded,
      title: 'Right to Equality',
      reference: 'Articles 14–18, Constitution of India',
      category: 'Fundamental Right',
      explanation:
          'Guarantees equal treatment before the law, prohibits discrimination based on religion, race, caste, sex, or place of birth, ensures equal opportunity in public employment, and abolishes untouchability and titles.',
      example:
          'Two qualified candidates applying for a government job cannot be rejected based on gender, caste, or religion.',
    ),
    _CivicRightItem(
      icon: Icons.record_voice_over_rounded,
      title: 'Right to Freedom',
      reference: 'Articles 19–22, Constitution of India',
      category: 'Fundamental Right',
      explanation:
          'Protects freedom of speech and expression, peaceful assembly, forming associations, moving and residing anywhere in India, practicing any profession, and the right to life and personal liberty (Article 21).',
      example:
          'Citizens can peacefully protest against a local policy issue or start a business anywhere in the country.',
    ),
    _CivicRightItem(
      icon: Icons.shield_rounded,
      title: 'Right against Exploitation',
      reference: 'Articles 23–24, Constitution of India',
      category: 'Fundamental Right',
      explanation:
          'Prohibits human trafficking, forced labour (begar), and the employment of children below 14 years of age in factories, mines, or other hazardous jobs.',
      example:
          'No factory owner can force a child under 14 to work or withhold a worker’s wages to compel unpaid labour.',
    ),
    _CivicRightItem(
      icon: Icons.temple_hindu_rounded,
      title: 'Right to Freedom of Religion',
      reference: 'Articles 25–28, Constitution of India',
      category: 'Fundamental Right',
      explanation:
          'Allows every person to freely profess, practice, and propagate their religion subject to public order, morality, and health, and ensures the state remains secular.',
      example:
          'People of any faith can celebrate their festivals peacefully and manage their own religious institutions.',
    ),
    _CivicRightItem(
      icon: Icons.menu_book_rounded,
      title: 'Cultural and Educational Rights',
      reference: 'Articles 29–30, Constitution of India',
      category: 'Fundamental Right',
      explanation:
          'Protects the distinct language, script, and culture of every community and grants minorities the right to establish and administer their own educational institutions.',
      example:
          'A linguistic minority community can open a school that preserves and teaches its mother tongue.',
    ),
    _CivicRightItem(
      icon: Icons.gavel_rounded,
      title: 'Right to Constitutional Remedies',
      reference: 'Article 32, Constitution of India',
      category: 'Fundamental Right',
      explanation:
          'Empowers citizens to approach the Supreme Court (Article 32) or High Courts (Article 226) directly through writs if any of their Fundamental Rights are violated.',
      example:
          'If a person is unlawfully detained, their family can file a writ of Habeas Corpus in court seeking immediate release.',
    ),
    _CivicRightItem(
      icon: Icons.school_rounded,
      title: 'Right to Education (RTE)',
      reference: 'Article 21A & RTE Act, 2009',
      category: 'Constitutional & Statutory',
      explanation:
          'Guarantees free and compulsory elementary education for all children aged 6 to 14 years in a neighbourhood school, including quality norms and no capitation fees.',
      example:
          'A 9-year-old child cannot be denied admission or charged tuition fees at a government elementary school.',
    ),
    _CivicRightItem(
      icon: Icons.shopping_bag_rounded,
      title: 'Consumer Rights',
      reference: 'Consumer Protection Act, 2019 (Section 2(9))',
      category: 'Statutory Right',
      explanation:
          'Protects buyers with six key rights: safety, information, choice, to be heard, to seek redressal against unfair trade practices, and consumer education.',
      example:
          'If a newly bought appliance is defective and the seller refuses a refund, you can file a complaint with the Consumer Disputes Redressal Commission.',
    ),
    _CivicRightItem(
      icon: Icons.info_outline_rounded,
      title: 'Right to Information (RTI)',
      reference: 'Right to Information Act, 2005',
      category: 'Statutory Right',
      explanation:
          'Allows Indian citizens to request records and information from public authorities, promoting transparency and accountability in governance (generally replied to within 30 days).',
      example:
          'A resident can file an RTI application to know the sanctioned budget and completion status of road repairs in their ward.',
    ),
  ];

  String _query = '';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filtered = _query.trim().isEmpty
        ? _rights
        : _rights
            .where(
              (r) =>
                  r.title.toLowerCase().contains(_query.toLowerCase()) ||
                  r.reference.toLowerCase().contains(_query.toLowerCase()) ||
                  r.explanation.toLowerCase().contains(_query.toLowerCase()),
            )
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Civic Rights')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search rights or article numbers...',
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
                          id: 'right_${item.title}',
                          title: item.title,
                          type: 'Right',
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
