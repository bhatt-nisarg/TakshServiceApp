import 'package:sixam_mart/main.dart';
import 'package:sixam_mart/services/utils/colors.dart';
import 'package:sixam_mart/services/utils/configs.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

Future<Color> getMaterialYouData() async {
  if (appStore.useMaterialYouTheme && await isAndroid12Above()) {
    // here we are sure that the returned color will not be null other wise it will take default black
    primaryColor = await getMaterialYouPrimaryColor() ?? Colors.black;
  } else {
    primaryColor = defaultPrimaryColor;
  }

  return primaryColor;
}
