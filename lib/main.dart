import 'package:bloc_architecture_app/logic/cubit/theme_cubit/theme_cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/strings.dart';
import 'core/themes/app_theme.dart';
import 'logic/debug/app_bloc_observer.dart';
import 'presentation/router/app_router.dart';

void main() {
  Bloc.observer = AppBlocObserver();
  runApp(App());
}

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeCubit(),
      child: counterWidget(),
    );
  }
}

class counterWidget extends StatefulWidget {
  const counterWidget({
    super.key,
  });

  @override
  State<counterWidget> createState() => _counterWidgetState();
}

class _counterWidgetState extends State<counterWidget> with WidgetsBindingObserver  {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

@override
  void didChangePlatformBrightness() {
    context.read<ThemeCubit>().updateAppTheme(context);
    super.didChangePlatformBrightness();
  }
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Strings.appTitle,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouter.counter,
      onGenerateRoute: AppRouter.onGenerateRoute,
      themeMode: context.select((ThemeCubit themeCubit) => themeCubit.state.themeMode),
    );
  }
}
