import 'package:bloc_architecture_app/presentation/screens/counter_screen/widgets/animation_widget.dart';
import 'package:bloc_architecture_app/presentation/screens/counter_screen/widgets/stepper_widget.dart';
import 'package:flutter/material.dart';


class CounterScreen extends StatelessWidget {
  CounterScreen({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimationWidget(),
            Positioned(
              bottom: 49,
                child: StepperWidget(
              initialValue: 0,
              onChanged: (value) {
                print(value);
              },
            ))
          ],
        ),
      ),
    );
  }
}
