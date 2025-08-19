part of 'app_router.dart';

final router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/onBoardingScreen',
      builder: (context, state) => OnBoardingScreen(),
    ),
    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    GoRoute(path: '/home', builder: (context, state) => HomeScreen()),
    GoRoute(path: '/splash', builder: (context, state) => SplashScreen()),
    GoRoute(path: '/signUp', builder: (context, state) => SignUpScreen()),
    GoRoute(path: '/mainScreen', builder: (context, state) => MainScreen()),
    GoRoute(
      path: '/shoppingScreen',
      builder: (context, state) => ShoppingScreen(),
    ),
    GoRoute(
      path: '/profileScreen',
      builder: (context, state) => ProfileScreen(),
    ),
    GoRoute(
      path: '/wishListScreen',
      builder: (context, state) => WishlistScreen(),
    ),
    GoRoute(
      path: '/forgotPassword',
      builder: (context, state) => ForgotPassword(),
    ),
    GoRoute(path: '/allProducts', builder: (context, state) => AllProducts()),
    GoRoute(path: '/cartScreen', builder: (context, state) => CartScreen()),

    GoRoute(
      path: '/settingsScreen',
      builder: (context, state) => SettingsScreen(),
    ),
  ],
);
