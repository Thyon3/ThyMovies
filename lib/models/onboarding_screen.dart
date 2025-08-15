import 'package:responsive_online_shopping_uil/view/on_boarding_screen.dart';

class onBoardingScreen {
  final String headline;
  final String description;
  final String imageAddress;

  onBoardingScreen({
    required this.headline,
    required this.description,
    required this.imageAddress,
  });
}

final List<onBoardingScreen> onBoardingScreenItemsList = [
  onBoardingScreen(
    headline: 'Various collection of the latest products',
    description: ' the latest productsVarious collection of the latest ',
    imageAddress: 'assets/images/image.png',
  ),
  onBoardingScreen(
    headline: 'Complete collection of colors and sizes',
    description:
        'Various collection of the latest products Various collection of the latest products',
    imageAddress: 'assets/images/image copy.png',
  ),
  onBoardingScreen(
    headline: 'find the Most stuitable outfit for your',
    description:
        'Various collection of the latest productsVarious collection of the latest products',
    imageAddress: 'assets/images/image copy 2.png',
  ),
  onBoardingScreen(
    headline: 'Various collection of the latest products',
    description: ' the latest productsVarious collection of the latest ',
    imageAddress: 'assets/images/image.png',
  ),
  onBoardingScreen(
    headline: 'Complete collection of colors and sizes',
    description:
        'Various collection of the latest products Various collection of the ',
    imageAddress: 'assets/images/image copy.png',
  ),
  onBoardingScreen(
    headline: 'find the Most stuitable outfit for your',
    description:
        'Various collection of the latest productsVarious collection of the ',
    imageAddress: 'assets/images/image copy 2.png',
  ),
];
