import '../../generated/assets.dart';

class OnBoardingModel {
  final String imageAsset;
  final String mainTitle;
  final String description;

  OnBoardingModel._(this.imageAsset, this.mainTitle, this.description);

  static List<OnBoardingModel> screens = [
    OnBoardingModel._(Assets.imagesWelcomeImage, "Welcome To Islmi App", ""),
    OnBoardingModel._(
      Assets.imagesMosqueImage,
      "Welcome To Islami",
      "We Are Very Excited To Have You In Our Community",
    ),
    OnBoardingModel._(
      Assets.imagesQuranImage,
      "Reading the Quran",
      "Read, and your Lord is the Most Generous",
    ),
    OnBoardingModel._(
      Assets.imagesPrayingImage,
      "Bearish",
      "Praise the name of your Lord, the Most High",
    ),
    OnBoardingModel._(
      Assets.imagesVoiceImage,
      "Holy Quran Radio",
      "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];
}
