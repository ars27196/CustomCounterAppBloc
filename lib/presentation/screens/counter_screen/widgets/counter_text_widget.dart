import 'package:animate_do/animate_do.dart';
import 'package:bloc_architecture_app/logic/cubit/counter/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class CounterTextWidget extends StatefulWidget {
  const CounterTextWidget({super.key});

  @override
  State<CounterTextWidget> createState() => _CounterTextWidgetState();
}

class _CounterTextWidgetState extends State<CounterTextWidget> {
    AnimationController? _controller;

@override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    _controller?.forward(from: 0.0);
    return Align(
      alignment: Alignment.center,
      child: ZoomIn(
        duration: const Duration(milliseconds: 500),
        controller: (con)=> _controller = con,
        child: Text(
          context
              .select<CounterCubit, int>((cubit) => cubit.state.counter)
              .toString(),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}
