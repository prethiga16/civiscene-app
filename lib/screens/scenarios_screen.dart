import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _ScenarioItem {
  final IconData icon;
  final String title;
  final String category;
  final String situation;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const _ScenarioItem({
    required this.icon,
    required this.title,
    required this.category,
    required this.situation,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class ScenariosScreen extends StatefulWidget {
  const ScenariosScreen({super.key});

  @override
  State<ScenariosScreen> createState() => _ScenariosScreenState();
}

class _ScenariosScreenState extends State<ScenariosScreen> {
  static const List<_ScenarioItem> _scenarios = [
    _ScenarioItem(
      icon: Icons.lightbulb_outline_rounded,
      title: 'Broken Streetlight',
      category: 'Public Safety',
      situation:
          'Streetlights on your lane have been out for a week, making it unsafe at night. What is the best civic action?',
      options: [
        'Report it through the municipal helpline or app',
        'Ignore it until someone else complains',
        'Try repairing the electrical pole yourself',
      ],
      correctIndex: 0,
      explanation:
          'Reporting via official channels creates a tracked ticket so trained municipal workers fix it safely.',
    ),
    _ScenarioItem(
      icon: Icons.recycling_rounded,
      title: 'Waste Segregation',
      category: 'Civic Duty',
      situation:
          'A neighbor regularly mixes wet kitchen waste with recyclable plastic in the shared bin. How should you respond?',
      options: [
        'Mix your waste too since it does not matter',
        'Politely explain segregation benefits and share collection tips',
        'Argue loudly in front of everyone',
      ],
      correctIndex: 1,
      explanation:
          'Respectful awareness encourages long-term cooperation and keeps the neighborhood cleaner.',
    ),
    _ScenarioItem(
      icon: Icons.gavel_rounded,
      title: 'Right to Information',
      category: 'Civic Rights',
      situation:
          'You want to know how funds were spent on a local park renovation. What is your lawful right?',
      options: [
        'Citizens have no right to ask for public budgets',
        'File a formal Right to Information (RTI) request',
        'Spread unverified rumors online',
      ],
      correctIndex: 1,
      explanation:
          'Transparency laws allow citizens to formally request public expenditure records.',
    ),
  ];

  final Map<int, int> _selectedOptions = {};

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Scenarios')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: _scenarios.length,
        separatorBuilder: (context, index) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final item = _scenarios[index];
          final chosen = _selectedOptions[index];
          final isCorrect = chosen == item.correctIndex;

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.softOrange,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, color: AppTheme.deepOrange),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.title, style: textTheme.titleMedium),
                            Text(
                              item.category,
                              style: textTheme.bodySmall?.copyWith(
                                color: AppTheme.deepOrange,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(item.situation, style: textTheme.bodyMedium),
                  const SizedBox(height: 12),
                  ...List.generate(item.options.length, (optIndex) {
                    final isSelected = chosen == optIndex;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() => _selectedOptions[index] = optIndex);
                        },
                        style: OutlinedButton.styleFrom(
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          backgroundColor: isSelected
                              ? AppTheme.softOrange
                              : AppTheme.cardWhite,
                          side: BorderSide(
                            color: isSelected
                                ? AppTheme.primaryOrange
                                : const Color(0xFFE5E7EB),
                            width: isSelected ? 1.5 : 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          item.options[optIndex],
                          style: const TextStyle(
                            color: AppTheme.textDark,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }),
                  if (chosen != null) ...[
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isCorrect
                            ? const Color(0xFFECFDF5)
                            : const Color(0xFFFFF7ED),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isCorrect
                            ? 'Great choice! ${item.explanation}'
                            : 'Not quite. ${item.explanation}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isCorrect
                              ? const Color(0xFF065F46)
                              : AppTheme.deepOrange,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
