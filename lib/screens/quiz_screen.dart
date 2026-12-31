import 'package:flutter/material.dart';
import '../data/quiz_questions.dart';
import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<String> _categories = [
    'All',
    'Civic Rights',
    'Civic Duties',
    'Government Services',
    'Indian Constitution',
  ];

  String _selectedCategory = 'All';
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;
  late List<int?> _userAnswers;

  @override
  void initState() {
    super.initState();
    _userAnswers = List<int?>.filled(_activeQuestions.length, null);
  }

  List<QuizQuestion> get _activeQuestions => _selectedCategory == 'All'
      ? kQuizQuestions
      : kQuizQuestions
          .where((q) => q.category == _selectedCategory)
          .toList();

  void _changeCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
      _userAnswers = List<int?>.filled(_activeQuestions.length, null);
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      _userAnswers[_currentIndex] = index;
      if (index == _activeQuestions[_currentIndex].answerIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _activeQuestions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
      _userAnswers = List<int?>.filled(_activeQuestions.length, null);
    });
  }

  String _explanationFor(QuizQuestion q) {
    final correctText = q.options[q.answerIndex];
    return 'In ${q.category}, the correct answer is "$correctText".';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final questions = _activeQuestions;
    final current = questions[_currentIndex];
    final wrongCount = questions.length - _score;
    final percentage =
        questions.isEmpty ? 0.0 : (_score / questions.length) * 100;

    return Scaffold(
      appBar: AppBar(title: Text('Quiz (${questions.length} Qs)')),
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
                  onSelected: (_) => _changeCategory(cat),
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
              padding: const EdgeInsets.all(20),
              child: _finished
                  ? ListView(
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.emoji_events_rounded,
                                  size: 58,
                                  color: AppTheme.primaryOrange,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Quiz Complete!',
                                  style: textTheme.headlineSmall,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Total Marks: $_score / ${questions.length} (${percentage.toStringAsFixed(1)}%)',
                                  style: textTheme.titleMedium?.copyWith(
                                    color: AppTheme.deepOrange,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _ResultStatTile(
                                        label: 'Correct',
                                        value: '$_score',
                                        color: const Color(0xFF059669),
                                        bgColor: const Color(0xFFECFDF5),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: _ResultStatTile(
                                        label: 'Wrong',
                                        value: '$wrongCount',
                                        color: Colors.redAccent,
                                        bgColor: const Color(0xFFFEF2F2),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: _ResultStatTile(
                                        label: 'Percent',
                                        value:
                                            '${percentage.toStringAsFixed(0)}%',
                                        color: AppTheme.deepOrange,
                                        bgColor: AppTheme.softOrange,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                SizedBox(
                                  width: double.infinity,
                                  child: FilledButton.icon(
                                    onPressed: _restart,
                                    icon: const Icon(
                                      Icons.refresh_rounded,
                                      size: 18,
                                    ),
                                    label: const Text('Restart Quiz'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Answers & Explanations',
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 12),
                        ...List.generate(questions.length, (i) {
                          final q = questions[i];
                          final userPick = _userAnswers[i];
                          final isRight = userPick == q.answerIndex;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          isRight
                                              ? Icons.check_circle_rounded
                                              : Icons.cancel_rounded,
                                          color: isRight
                                              ? const Color(0xFF10B981)
                                              : Colors.redAccent,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            'Q${i + 1}. ${q.question}',
                                            style: textTheme.titleSmall?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    if (userPick != null)
                                      Text(
                                        'Your answer: ${q.options[userPick]}',
                                        style: TextStyle(
                                          color: isRight
                                              ? const Color(0xFF059669)
                                              : Colors.redAccent,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    Text(
                                      'Correct answer: ${q.options[q.answerIndex]}',
                                      style: const TextStyle(
                                        color: Color(0xFF059669),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Explanation: ${_explanationFor(q)}',
                                      style: textTheme.bodySmall?.copyWith(
                                        color: AppTheme.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Question ${_currentIndex + 1} of ${questions.length}',
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Score: $_score',
                              style: const TextStyle(
                                color: AppTheme.deepOrange,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: (_currentIndex + 1) / questions.length,
                            minHeight: 8,
                            backgroundColor: AppTheme.softOrange,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppTheme.primaryOrange,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.softOrange,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    current.category,
                                    style: const TextStyle(
                                      color: AppTheme.deepOrange,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  current.question,
                                  style: textTheme.titleLarge,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: ListView.separated(
                            itemCount: current.options.length,
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final isSelected = _selectedOption == index;
                              final isCorrect = index == current.answerIndex;
                              Color borderColor = const Color(0xFFE5E7EB);
                              Color bgColor = AppTheme.cardWhite;

                              if (_selectedOption != null) {
                                if (isCorrect) {
                                  borderColor = const Color(0xFF10B981);
                                  bgColor = const Color(0xFFECFDF5);
                                } else if (isSelected) {
                                  borderColor = Colors.redAccent;
                                  bgColor = const Color(0xFFFEF2F2);
                                }
                              }

                              return OutlinedButton(
                                onPressed: () => _selectOption(index),
                                style: OutlinedButton.styleFrom(
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.all(16),
                                  backgroundColor: bgColor,
                                  side: BorderSide(
                                    color: borderColor,
                                    width: 1.4,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                child: Text(
                                  current.options[index],
                                  style: const TextStyle(
                                    color: AppTheme.textDark,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        if (_selectedOption != null) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.softOrange,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _explanationFor(current),
                              style: const TextStyle(
                                color: AppTheme.deepOrange,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed:
                              _selectedOption == null ? null : _nextQuestion,
                          child: Text(
                            _currentIndex < questions.length - 1
                                ? 'Next Question'
                                : 'See Results',
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultStatTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color bgColor;

  const _ResultStatTile({
    required this.label,
    required this.value,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
