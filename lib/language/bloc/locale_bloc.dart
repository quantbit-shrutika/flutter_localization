import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:ui';
import 'package:equatable/equatable.dart';
part 'locale_event.dart';
part 'locale_state.dart';

class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  LocaleBloc() : super(const LocaleState(Locale('hi'))) {
    on<ChangeLocale>(_onChangeLocale);
    on<ToggleLocale>(_onToggleLocale);  // Add this
    _loadSavedLocale();
  }

  Future<void> _onChangeLocale(ChangeLocale event, Emitter<LocaleState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', event.locale.languageCode);
    emit(LocaleState(event.locale));
  }

  Future<void> _loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('locale');
    if (saved != null) add(ChangeLocale(Locale(saved)));
  }

  Future<void> _onToggleLocale(ToggleLocale event, Emitter<LocaleState> emit) async {
    final newLocale = state.locale.languageCode == 'en'
        ? const Locale('hi')
        : const Locale('en');
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', newLocale.languageCode);
    emit(LocaleState(newLocale));
  }
}
