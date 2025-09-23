import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthentication();
  }

  Future<void> _checkAuthentication() async {
    // Debug: Log initial state
    final initialState = ref.read(authControllerProvider);
    print('SplashScreen - Initial authState: $initialState');

    // Wait for auth state to resolve
    try {
      final authState = await ref.watch(authControllerProvider.future);
      print('SplashScreen - Resolved authState: $authState');

      // Minimum splash time (3 seconds)
      await Future.delayed(const Duration(seconds: 3));

      if (!mounted) return;

      // Navigate based on auth state
      switch (authState) {
        case AuthState.firstTime:
          context.go('/onBoardingScreen');
          break;
        case AuthState.loggedIn:
          context.go('/home');
          break;
        case AuthState.loggedOut:
          context.go('/login');
          break;
      }
    } catch (e, stack) {
      print('SplashScreen - Error: $e, Stack: $stack');
      if (mounted) context.go('/login'); // Fallback on error
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.primary,
            ],
          ),
        ),
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 1500),
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: Opacity(opacity: value, child: child),
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 12,
                        spreadRadius: 2,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Icon(
                    Icons.movie_outlined,
                    color: Theme.of(context).colorScheme.primary,
                    size: MediaQuery.sizeOf(context).height * 0.08,
                  ),
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.009),
                Text(
                  'MOVIES',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: MediaQuery.sizeOf(context).width * 0.09,
                      height: 1.3,
                      letterSpacing: 15.0,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
