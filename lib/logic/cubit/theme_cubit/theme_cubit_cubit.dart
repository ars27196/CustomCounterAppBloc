import 'package:bloc/bloc.dart';
import 'package:bloc_architecture_app/core/themes/app_theme.dart';
import 'package:flutter/material.dart';

part 'theme_cubit_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(themeMode: ThemeMode.system));

void updateAppTheme(BuildContext context){
  final brightness = AppTheme.getBrightness(context);
  final ThemeMode themeMode = brightness == Brightness.light ? ThemeMode.light : ThemeMode.dark;
  emit(ThemeState(themeMode: themeMode));
}
}
