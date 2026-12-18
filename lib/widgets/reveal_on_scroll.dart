import 'dart:async';

import 'package:flutter/material.dart';

class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({
    this.child,
    this.builder,
    this.delay = Duration.zero,
    super.key,
  }) : assert(child != null || builder != null);

  final Widget? child;
  final Widget Function(BuildContext context, bool revealed)? builder;
  final Duration delay;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  ScrollPosition? _position;
  Timer? _fallback;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _attach());
    _fallback = Timer(const Duration(seconds: 4), _reveal);
  }

  void _attach() {
    if (!mounted || _revealed) {
      return;
    }
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_check);
    _check();
  }

  void _check() {
    if (!mounted || _revealed) {
      return;
    }
    final RenderObject? renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return;
    }
    final double top = renderObject.localToGlobal(Offset.zero).dy;
    final double viewportHeight = MediaQuery.of(context).size.height;
    if (top < viewportHeight * 0.92 && top + renderObject.size.height > 0) {
      _reveal();
    }
  }

  void _reveal() {
    if (!mounted || _revealed) {
      return;
    }
    _revealed = true;
    _fallback?.cancel();
    _position?.removeListener(_check);
    setState(() {});
    Future<void>.delayed(widget.delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _fallback?.cancel();
    _position?.removeListener(_check);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget child =
        widget.builder?.call(context, _revealed) ?? widget.child!;
    return AnimatedBuilder(
      animation: _animation,
      child: child,
      builder: (BuildContext context, Widget? animatedChild) {
        final double value = _animation.value;
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 38 * (1 - value)),
            child: Transform.scale(
              scale: 0.98 + 0.02 * value,
              child: animatedChild,
            ),
          ),
        );
      },
    );
  }
}
