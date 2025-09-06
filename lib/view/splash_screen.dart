import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/authentication.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() {
    // TODO: implement createState
    return _SplashScreenState();
  }
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _canNavigate = false;
  bool _hasNavigated = false;
  late ProviderSubscription<AsyncValue<AuthState>> _disposeListener;

  @override
  void initState() {
    super.initState();

    // Set up manual listener in initState
    _disposeListener = ref.listenManual<AsyncValue<AuthState>>(
      authControllerProvider,
      (previous, next) {
        if (_hasNavigated) return;

        next.when(
          loading: () {
            // Optional: Handle prolonged loading if needed
          },
          error: (error, stack) {
            _navigate('/onBoardingScreen'); // Fallback on error
          },
          data: (authState) {
            if (!_canNavigate) return;
            _hasNavigated = true;
            switch (authState) {
              case AuthState.firstTime:
                _navigate('/onBoardingScreen');
                break;
              case AuthState.loggedIn:
                _navigate('/home');
                break;
              case AuthState.loggedOut:
                _navigate('/onBoardingScreen');
                break;
            }
          },
        );
      },
      fireImmediately: true, // Fire with current state right away
    );

    // Delay for minimum splash time
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _canNavigate = true;
      });

      // Explicitly check current state after delay (covers if listener didn't fire yet)
      final currentAuth = ref.read(authControllerProvider);
      currentAuth.when(
        loading: () {
          // Optional: Force navigate if still loading after delay (e.g., to error or login)
          // _navigate('/login');
        },
        error: (error, stack) {
          _navigate('/login');
        },
        data: (authState) {
          if (_hasNavigated) return;
          _hasNavigated = true;
          switch (authState) {
            case AuthState.firstTime:
              _navigate('/onBoardingScreen');
              break;
            case AuthState.loggedIn:
              _navigate('/home');
              break;
            case AuthState.loggedOut:
              _navigate('/login');
              break;
          }
        },
      );
    });
  }

  // Helper to navigate safely
  void _navigate(String path) {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.go(path);
    });
  }

  @override
  void dispose() {
    _disposeListener; // Clean up the manual listener
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authAsync = ref.watch(authControllerProvider);

    if (_canNavigate && !_hasNavigated) {
      authAsync.whenData((authState) {
        _hasNavigated = true;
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
          default:
            // Optionally handle unknown state, e.g., go to login as fallback
            context.go('/login');
            break;
        }
      });
    }
    return Scaffold(
      body: Container(
        // decoration: BoxDecoration(
        //   gradient: LinearGradient(
        //     colors: [
        //       Theme.of(context).colorScheme.primary,
        //       Theme.of(context).colorScheme.primary,
        //       Theme.of(context).colorScheme.primary,
        //     ],
        //   ),
        // ),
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
                        color: Colors.black.withOpacity(0.1), // soft shadow
                        blurRadius: 12, // how soft the shadow edge is
                        spreadRadius: 2, // how far the shadow spreads
                        offset: Offset(
                          0,
                          6,
                        ), // x=0 (centered), y=6 (slight drop)
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(20),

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
