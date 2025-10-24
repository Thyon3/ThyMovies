part of 'router.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => SplashScreen()),
    GoRoute(
      path: '/onBoardingScreen',
      builder: (context, state) => OnboardingScreen(),
    ),
    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    GoRoute(path: '/home', builder: (context, state) => SignupScreen()),
    GoRoute(path: '/singUp', builder: (context, state) => SignupScreen()),
    GoRoute(
      path: '/forgotPassword',
      builder: (context, state) => ForgotPassword(),
    ),
    GoRoute(
      path: '/verifyPassword/:email',
      builder: (context, state) {
        final email = state.pathParameters['email']!;
        return VerifyOtp(email: email);
      },
    ),
    GoRoute(
      path: '/resetPassword/:email',
      builder: (context, state) {
        final email = state.pathParameters['email']!;
        return ResetPassword(email: email);
      },
    ),
    GoRoute(
      path: '/appMainScreen',
      builder: (context, state) => AppMainScreen(),
    ),
    GoRoute(
      path: '/editProrileScreen',
      builder: (context, value) => EditProfile(),
    ),
  ],
);
