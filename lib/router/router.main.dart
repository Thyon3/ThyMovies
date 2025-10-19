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
      path: '/verifyPassword',
      builder: (context, state) {
        return VerifyOtp();
      },
    ),
    GoRoute(
      path: '/resetPassword',
      builder: (context, state) => ResetPassword(),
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
