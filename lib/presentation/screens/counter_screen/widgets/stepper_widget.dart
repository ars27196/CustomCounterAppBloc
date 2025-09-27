import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class StepperWidget extends StatefulWidget {
  const StepperWidget({
    super.key,
    required this.initialValue,
    required this.onChanged,
    this.direction = Axis.horizontal,
    this.withSpring = true,
    this.counterColor,
    this.dragButtonColor,
    this.buttonsColor,
  });

  final Axis direction;
  final int initialValue;
  final ValueChanged<int> onChanged;
  final bool withSpring;

  /// Optional colors (if not provided, theme-based defaults are used)
  final Color? counterColor;
  final Color? dragButtonColor;
  final Color? buttonsColor;

  @override
  _Stepper2State createState() => _Stepper2State();
}

class _Stepper2State extends State<StepperWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;
  late int _value;
  late double _startAnimationPosX;
  late double _startAnimationPosY;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
    _controller = AnimationController(
      vsync: this,
      lowerBound: -0.5,
      upperBound: 0.5,
    )..value = 0.0;

    _setAnimation();
  }

  void _setAnimation() {
    if (widget.direction == Axis.horizontal) {
      _animation = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(1.5, 0.0),
      ).animate(_controller);
    } else {
      _animation = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(0.0, 1.5),
      ).animate(_controller);
    }
  }

  @override
  void didUpdateWidget(covariant StepperWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _setAnimation();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    // 🎨 Themed colors
    final bgColor = isLight
        ? const Color(0xFFE3F2FD) // Light soft blue
        : const Color(0xFF0D47A1); // Dark navy
    final dragColor = widget.dragButtonColor ?? Colors.white;
    final counterColor = widget.counterColor ??
        (isLight ? const Color(0xFF1E3A8A) : Colors.white);
    final buttonsColor = widget.buttonsColor ??
        (isLight ? const Color(0xFF1E3A8A) : Colors.white);

    return FittedBox(
      child: Container(
        width: widget.direction == Axis.horizontal ? 280.0 : 120.0,
        height: widget.direction == Axis.horizontal ? 120.0 : 280.0,
        child: Material(
          type: MaterialType.canvas,
          clipBehavior: Clip.antiAlias,
          borderRadius: BorderRadius.circular(60.0),
          color: bgColor.withOpacity(0.9),
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              _buildMinusIcon(buttonsColor),
              _buildPlusIcon(buttonsColor),
              _buildValueIndicator(dragColor, counterColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildValueIndicator(Color dragColor, Color counterColor) {
    return GestureDetector(
      onHorizontalDragStart: _onPanStart,
      onHorizontalDragUpdate: _onPanUpdate,
      onHorizontalDragEnd: _onPanEnd,
      child: SlideTransition(
        position: _animation,
        child: Material(
          color: dragColor,
          shape: const CircleBorder(),
          elevation: 5.0,
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Text(
                '$_value',
                key: ValueKey<int>(_value),
                style: TextStyle(
                  color: counterColor,
                  fontSize: 56.0,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlusIcon(Color buttonsColor) {
    return Positioned(
      right: widget.direction == Axis.horizontal ? 10.0 : null,
      top: widget.direction == Axis.horizontal ? null : 10.0,
      child: Icon(Icons.add, size: 40.0, color: buttonsColor),
    );
  }

  Widget _buildMinusIcon(Color buttonsColor) {
    return Positioned(
      left: widget.direction == Axis.horizontal ? 10.0 : null,
      bottom: widget.direction == Axis.horizontal ? null : 10.0,
      child: Icon(Icons.remove, size: 40.0, color: buttonsColor),
    );
  }

  double offsetFromGlobalPos(Offset globalPosition) {
    RenderBox box = context.findRenderObject() as RenderBox;
    Offset local = box.globalToLocal(globalPosition);
    _startAnimationPosX = ((local.dx * 0.75) / box.size.width) - 0.4;
    _startAnimationPosY = ((local.dy * 0.75) / box.size.height) - 0.4;
    return widget.direction == Axis.horizontal
        ? _startAnimationPosX
        : _startAnimationPosY;
  }

  void _onPanStart(DragStartDetails details) {
    _controller.stop();
    _controller.value = offsetFromGlobalPos(details.globalPosition);
  }

  void _onPanUpdate(DragUpdateDetails details) {
    _controller.value = offsetFromGlobalPos(details.globalPosition);
  }

  void _onPanEnd(DragEndDetails details) {
    _controller.stop();
    bool isHor = widget.direction == Axis.horizontal;
    bool changed = false;

    if (_controller.value <= -0.20) {
      setState(() => isHor ? _value-- : _value++);
      changed = true;
    } else if (_controller.value >= 0.20) {
      setState(() => isHor ? _value++ : _value--);
      changed = true;
    }

    if (widget.withSpring) {
      final spring = SpringDescription.withDampingRatio(
        mass: 0.9,
        stiffness: 250.0,
        ratio: 0.6,
      );
      _controller.animateWith(
        SpringSimulation(
          spring,
          widget.direction == Axis.horizontal
              ? _startAnimationPosX
              : _startAnimationPosY,
          0.0,
          0.0,
        ),
      );
    } else {
      _controller.animateTo(0.0,
          curve: Curves.bounceOut, duration: const Duration(milliseconds: 500));
    }

    if (changed) widget.onChanged(_value);
  }
}