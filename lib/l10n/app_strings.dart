class AppStrings {
  AppStrings._();

  static const Map<String, Map<String, String>> _translations = {
    'en': {
      'home': 'Home',
      'explore': 'Explore',
      'scenarios': 'Scenarios',
      'quiz': 'Quiz',
      'profile': 'Profile',
      'settings': 'Account Settings',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'notifications': 'Notifications & Facts',
      'bookmarks': 'Saved Bookmarks',
      'sign_out': 'Sign Out',
      'welcome': 'Welcome back',
      'done': 'Done',
      'learning_progress': 'Learning Progress',
      'quiz_history': 'Quiz History',
    },
    'ta': {
      'home': 'முகப்பு',
      'explore': 'ஆராய்க',
      'scenarios': 'நிகழ்வுகள்',
      'quiz': 'வினாடி வினா',
      'profile': 'சுயவிவரம்',
      'settings': 'கணக்கு அமைப்புகள்',
      'dark_mode': 'இருள் பயன்முறை',
      'language': 'மொழி',
      'notifications': 'அறிவிப்புகள் & தகவல்கள்',
      'bookmarks': 'சேமித்த புக்மார்க்குகள்',
      'sign_out': 'வெளியேறு',
      'welcome': 'மீண்டும் வருக',
      'done': 'முடிந்தது',
      'learning_progress': 'கற்றல் முன்னேற்றம்',
      'quiz_history': 'வினாடி வினா வரலாறு',
    },
    'hi': {
      'home': 'होम',
      'explore': 'खोजें',
      'scenarios': 'परिदृश्य',
      'quiz': 'क्विज़',
      'profile': 'प्रोफ़ाइल',
      'settings': 'खाता सेटिंग्स',
      'dark_mode': 'डार्क मोड',
      'language': 'भाषा',
      'notifications': 'सूचनाएं और तथ्य',
      'bookmarks': 'सहेजे गए बुकमार्क',
      'sign_out': 'साइन आउट',
      'welcome': 'वापसी पर स्वागत है',
      'done': 'पूर्ण',
      'learning_progress': 'सीखने की प्रगति',
      'quiz_history': 'क्विज़ इतिहास',
    },
  };

  static String tr(String key, String languageCode) {
    return _translations[languageCode]?[key] ??
        _translations['en']?[key] ??
        key;
  }
}
