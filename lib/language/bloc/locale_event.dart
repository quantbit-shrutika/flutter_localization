
part of 'locale_bloc.dart';

abstract class LocaleEvent extends Equatable {
  const LocaleEvent();
  @override List<Object> get props => [];
}

class ChangeLocale extends LocaleEvent{
  const ChangeLocale(this.locale);
  final Locale locale;
  @override List<Object> get props => [locale];
}

class ToggleLocale extends LocaleEvent {
  const ToggleLocale();
  @override List<Object> get props => [];
}

