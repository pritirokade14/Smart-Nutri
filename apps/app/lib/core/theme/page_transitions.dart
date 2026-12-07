import 'package:flutter/material.dart';

/// One page transition for every route: a fade-through. The new page fades
/// in and settles from a slight zoom once the old one has faded out, so the
/// two never overlap. With "Remove animations" on (the platform setting) the
/// page appears at once.
class SnPageTransitionsBuilder extends PageTransitionsBuilder {
  const SnPageTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 260);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 220);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    return FadeThroughTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
    );
  }
}

/// The fade-through itself: out in the first 35%, in (from 94% scale) in the
/// rest.
class FadeThroughTransition extends StatelessWidget {
  const FadeThroughTransition({
    super.key,
    required this.animation,
    required this.secondaryAnimation,
    required this.child,
  });

  final Animation<double> animation;
  final Animation<double> secondaryAnimation;
  final Widget child;

  static final _fadeIn = CurveTween(
    curve: const Interval(0.35, 1, curve: Curves.easeOut),
  );
  static final _scaleIn = Tween<double>(
    begin: 0.94,
    end: 1,
  ).chain(CurveTween(curve: const Interval(0.35, 1, curve: Curves.easeOut)));
  static final _fadeOut = Tween<double>(
    begin: 1,
    end: 0,
  ).chain(CurveTween(curve: const Interval(0, 0.35, curve: Curves.easeIn)));

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _fadeOut.animate(secondaryAnimation),
    child: FadeTransition(
      opacity: _fadeIn.animate(animation),
      child: ScaleTransition(scale: _scaleIn.animate(animation), child: child),
    ),
  );
}
