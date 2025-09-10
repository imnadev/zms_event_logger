import 'package:flutter/material.dart';

class Rotator extends StatefulWidget {
  final bool loading;
  final Widget child;

  const Rotator({super.key, required this.loading, required this.child});

  @override
  State<Rotator> createState() => _RotatorState();
}

class _RotatorState extends State<Rotator> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();

    if (!widget.loading) {
      _controller.stop();
    }
  }

  @override
  void didUpdateWidget(covariant Rotator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.loading) {
      _controller.repeat();
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: widget.child,
    );
  }
}
