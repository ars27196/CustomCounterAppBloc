import 'dart:io';

import 'package:bloc_architecture_app/logic/cubit/counter/cubit/counter_cubit.dart';
import 'package:bloc_architecture_app/logic/cubit/theme_cubit/theme_cubit_cubit.dart';
import 'package:bloc_architecture_app/presentation/screens/home_screen/home_screen.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'logic/debug/app_bloc_observer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorage.webStorageDirectory
        : await getTemporaryDirectory(),
  );
  Bloc.observer = AppBlocObserver();
  runApp(DevicePreview(
    enabled: true,
    builder: (context) => App()));
}

Future<Directory> getTemporaryDirectory() async {
  return getApplicationDocumentsDirectory();
}

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider (
      providers: [
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => CounterCubit()),
      ],
      child: HomeWidget(),
    );
  }
}
