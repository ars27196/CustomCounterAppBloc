import 'package:bloc_architecture_app/logic/cubit/counter/cubit/counter_cubit.dart';
import 'package:bloc_architecture_app/presentation/screens/counter_screen/widgets/animation_widget.dart';
import 'package:bloc_architecture_app/presentation/screens/counter_screen/widgets/counter_text_widget.dart';
import 'package:bloc_architecture_app/presentation/screens/counter_screen/widgets/stepper_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rive/rive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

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
              bottom: 10.0.h,
              child: StepperWidget(
                initialValue: context.read<CounterCubit>().state.counter,
                 onChanged: (value) {
                  context.read<CounterCubit>().updateCounter(value);
                  print('updated value: $value');
                },
              ),
            ),
            Positioned(
              top: 10.0.h,
              child: Container(
                height: 40.0.h,
                width: 40.0.w,
                child: Stack(
                  children: [
                    RiveAnimation.asset(
                      'assets/flare/pulsing_circle.riv',
                    ),
                   CounterTextWidget(),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
