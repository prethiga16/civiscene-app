import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService extends ChangeNotifier {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  static const String _keyFacts = 'notif_daily_facts';
  static const String _keyLearning = 'notif_learning_reminders';
  static const String _keyQuiz = 'notif_quiz_alerts';

  static const List<String> dailyFacts = [
    'Article 32 was called the "Heart and Soul" of the Indian Constitution by Dr. B. R. Ambedkar.',
    'The Right to Information (RTI) Act, 2005 generally requires public authorities to reply within 30 days.',
    'Fundamental Duties were added to the Constitution in 1976 by the 42nd Amendment (Article 51A).',
    'The 61st Amendment (1988) lowered the voting age in India from 21 years to 18 years.',
    'Article 21A guarantees free and compulsory education for children aged 6 to 14 years.',
    'Under the Consumer Protection Act, 2019, citizens can file complaints online using e-Daakhil.',
    'Constitution Day is celebrated every year in India on 26 November.',
    'Giving way to an ambulance is both a civic duty and a legal requirement.',
  ];

  bool _dailyFactsEnabled = true;
  bool _learningRemindersEnabled = false;
  bool _quizNotificationsEnabled = true;
  bool _loaded = false;

  bool get dailyFactsEnabled => _dailyFactsEnabled;
  bool get learningRemindersEnabled => _learningRemindersEnabled;
  bool get quizNotificationsEnabled => _quizNotificationsEnabled;

  String get todayFact {
    final dayIndex = DateTime.now().day % dailyFacts.length;
    return dailyFacts[dayIndex];
  }

  Future<void> init() async {
    if (_loaded) return;
    _loaded = true;
    final prefs = await SharedPreferences.getInstance();
    _dailyFactsEnabled = prefs.getBool(_keyFacts) ?? true;
    _learningRemindersEnabled = prefs.getBool(_keyLearning) ?? false;
    _quizNotificationsEnabled = prefs.getBool(_keyQuiz) ?? true;
    notifyListeners();
  }

  Future<void> setDailyFacts(bool value) async {
    _dailyFactsEnabled = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyFacts, value);
  }

  Future<void> setLearningReminders(bool value) async {
    _learningRemindersEnabled = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLearning, value);
  }

  Future<void> setQuizNotifications(bool value) async {
    _quizNotificationsEnabled = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyQuiz, value);
  }
}
