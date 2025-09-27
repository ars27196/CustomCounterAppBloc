import 'package:bloc/bloc.dart';
import 'package:bloc_architecture_app/core/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:meta/meta.dart';

part 'theme_cubit_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(themeMode: ThemeMode.system));

updateAppTheme(BuildContext context){
  final brightness = AppTheme.getBrightness(context);
  final themeMode = brightness == Brightness.light ? ThemeMode.light : ThemeMode.dark;
  emit(ThemeState(themeMode: themeMode));
}
}
