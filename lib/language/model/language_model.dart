import 'dart:ui';

enum Language {
  english(Locale('en'), 'English'),
  hindi(Locale('hi'), 'हिंदी'),
  marathi(Locale('mr'), 'मराठी');

  const Language(this.value, this.text);
  final Locale value;
  final String text;
}
