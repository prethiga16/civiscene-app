import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int answerIndex;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.answerIndex,
  });
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<_QuizQuestion> _questions = [
    _QuizQuestion(
      question: 'Which of the following is a fundamental civic duty?',
      options: [
        'Protecting public property and the environment',
        'Ignoring traffic signals',
        'Avoiding all community participation',
      ],
      answerIndex: 0,
    ),
    _QuizQuestion(
      question: 'What does Right to Equality guarantee?',
      options: [
        'Equal protection before the law',
        'Special privileges based on wealth',
        'Exemption from paying taxes',
      ],
      answerIndex: 0,
    ),
    _QuizQuestion(
      question: 'How should citizens formally seek public budget records?',
      options: [
        'By posting rumors on social media',
        'Through a Right to Information (RTI) request',
        'By guessing the numbers',
      ],
      answerIndex: 1,
    ),
  ];

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _questions[_currentIndex].answerIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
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
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: _finished
            ? Center(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.emoji_events_rounded,
                          size: 64,
                          color: AppTheme.primaryOrange,
                        ),
                        const SizedBox(height: 16),
                        Text('Quiz Complete!', style: textTheme.headlineSmall),
                        const SizedBox(height: 8),
                        Text(
                          'You scored $_score out of ${_questions.length}',
                          style: textTheme.titleMedium?.copyWith(
                            color: AppTheme.deepOrange,
                          ),
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _restart,
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: const Text('Retake Quiz'),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${_currentIndex + 1} of ${_questions.length}',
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
                      value: (_currentIndex + 1) / _questions.length,
                      minHeight: 8,
                      backgroundColor: AppTheme.softOrange,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryOrange,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        _questions[_currentIndex].question,
                        style: textTheme.titleLarge,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(
                    _questions[_currentIndex].options.length,
                    (index) {
                      final isSelected = _selectedOption == index;
                      final isCorrect =
                          index == _questions[_currentIndex].answerIndex;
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

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: OutlinedButton(
                          onPressed: () => _selectOption(index),
                          style: OutlinedButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.all(16),
                            backgroundColor: bgColor,
                            side: BorderSide(color: borderColor, width: 1.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            _questions[_currentIndex].options[index],
                            style: const TextStyle(
                              color: AppTheme.textDark,
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: _selectedOption == null ? null : _nextQuestion,
                    child: Text(
                      _currentIndex < _questions.length - 1
                          ? 'Next Question'
                          : 'See Results',
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
