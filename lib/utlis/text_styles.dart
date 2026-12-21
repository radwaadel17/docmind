import 'package:docmind/utlis/layouts/size_config.dart';

double getResponsiveFontSize(context, {required double fontSize}) {
  double scaleFactor = getScaleFactor(context);
  double responsiveFontSize = fontSize * scaleFactor;
  double lowerLimit = fontSize * .8;
  double upperLimit = fontSize * 1;
  return responsiveFontSize.clamp(lowerLimit, upperLimit);
}

double getScaleFactor(context) {
  SizeConfig.init(context);
  double width = SizeConfig.screenWidth;
  if (width < SizeConfig.tablet) {
    return width / 400;
  } else if (width < SizeConfig.tablet) {
    return width / 800;
  } else {
    return width / 1100;
  }
} 