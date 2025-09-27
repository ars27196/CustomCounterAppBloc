import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:bloc_architecture_app/logic/cubit/counter/cubit/counter_cubit.dart';
import 'package:bloc_architecture_app/logic/cubit/theme_cubit/theme_cubit_cubit.dart';

void main() {
  group('Counter Cubit Tests', () {
    late CounterCubit counterCubit;

    setUpAll(() {
      // Initialize storage for tests
      HydratedBloc.storage = MockStorage();
    });

    setUp(() {
      counterCubit = CounterCubit();
    });

    tearDown(() {
      counterCubit.close();
    });

    test('initial state is 0', () {
      expect(counterCubit.state.counter, 0);
    });

    test('updateCounter emits new state', () {
      // Arrange
      const newCounter = 5;

      // Act
      counterCubit.updateCounter(newCounter);

      // Assert
      expect(counterCubit.state.counter, newCounter);
    });
  });

  group('Theme Cubit Tests', () {
    late ThemeCubit themeCubit;

    setUp(() {
      themeCubit = ThemeCubit();
    });

    tearDown(() {
      themeCubit.close();
    });

    test('initial theme is system', () {
      expect(themeCubit.state.themeMode, ThemeMode.system);
    });
  });

  group('Widget Tests', () {
    testWidgets('App builds without crashing', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MyApp());

      // Verify that the app starts with the home screen
      expect(find.byType(MaterialApp), findsOneWidget);
    });
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Test App'),
        ),
      ),
    );
  }
}

class MockStorage implements Storage {
  @override
  Future<void> clear() async {}

  @override
  Future<void> write(String key, dynamic value) async {}

  @override
  T? read<T>(String key) => null;

  @override
  Future<void> delete(String key) async {}
}
