import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/home/controllers/thirty_minute_delivery_controller.dart';
import 'package:sixam_mart/features/location/controllers/location_controller.dart';
import 'package:sixam_mart/features/location/screens/pick_map_screen.dart';
import 'package:sixam_mart/helper/address_helper.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class ThirtyMinuteAddressScreen extends StatelessWidget {
  const ThirtyMinuteAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: '30-Minute Delivery'.tr),
      body: SafeArea(
        child: Center(
          child: Container(
            width: ResponsiveHelper.isDesktop(context) ? Dimensions.webMaxWidth : double.infinity,
            padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'select_address_option'.tr,
                  style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeExtraLarge,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                
                // Pickup Location Option
                CustomButton(
                  buttonText: 'pickup_location'.tr,
                  icon: Icons.location_on,
                  onPressed: () {
                    _handlePickupLocation(context);
                  },
                  width: double.infinity,
                  height: 60,
                ),
                
                const SizedBox(height: Dimensions.paddingSizeDefault),
                
                // Add Manually Address Option
                CustomButton(
                  buttonText: 'add_manually_address'.tr,
                  icon: Icons.edit_location_alt,
                  onPressed: () {
                    _handleManualAddress(context);
                  },
                  width: double.infinity,
                  height: 60,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handlePickupLocation(BuildContext context) {
    Get.find<LocationController>().checkPermission(() async {
      if (ResponsiveHelper.isDesktop(context)) {
        showGeneralDialog(
          context: context,
          pageBuilder: (_, __, ___) {
            return SizedBox(
              height: 300,
              width: 300,
              child: PickMapScreen(
                fromSignUp: false,
                canRoute: false,
                fromAddAddress: false,
                route: 'home',
                onPicked: (AddressModel address) {
                  _saveAddressAndNavigate(address);
                },
              ),
            );
          },
        );
      } else {
        Get.toNamed(
          RouteHelper.getPickMapRoute('home', false),
          arguments: PickMapScreen(
            fromSignUp: false,
            fromAddAddress: false,
            canRoute: false,
            route: 'home',
            onPicked: (AddressModel address) {
              _saveAddressAndNavigate(address);
            },
          ),
        );
      }
    });
  }

  void _handleManualAddress(BuildContext context) {
    Get.toNamed(
      RouteHelper.getAddAddressRoute(
        false,
        false,
        AddressHelper.getUserAddressFromSharedPref()?.zoneId ?? 0,
      ),
    )?.then((value) {
      // After adding address, navigate back to home
      Get.offAllNamed(RouteHelper.getMainRoute('home'));
      Get.find<ThirtyMinuteDeliveryController>()
          .setAddressIfAvailable(AddressHelper.getUserAddressFromSharedPref());
    });
  }

  void _saveAddressAndNavigate(AddressModel address) {
    Get.find<LocationController>().saveAddressAndNavigate(
      address,
      false,
      'home',
      false,
      ResponsiveHelper.isDesktop(Get.context!),
    );
    // Navigate back to home after saving address
    Get.offAllNamed(RouteHelper.getMainRoute('home'));
    Get.find<ThirtyMinuteDeliveryController>().enableMode(address);
  }
}

