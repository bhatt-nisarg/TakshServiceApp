import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:sixam_mart/features/banner/controllers/banner_controller.dart';
import 'package:sixam_mart/features/brands/controllers/brands_controller.dart';
import 'package:sixam_mart/features/home/controllers/advertisement_controller.dart';
import 'package:sixam_mart/features/home/controllers/home_controller.dart';
import 'package:sixam_mart/features/home/controllers/thirty_minute_delivery_controller.dart';
import 'package:sixam_mart/features/home/widgets/all_store_filter_widget.dart';
import 'package:sixam_mart/features/home/widgets/cashback_logo_widget.dart';
import 'package:sixam_mart/features/home/widgets/cashback_dialog_widget.dart';
import 'package:sixam_mart/features/home/widgets/refer_bottom_sheet_widget.dart';
import 'package:sixam_mart/features/item/controllers/campaign_controller.dart';
import 'package:sixam_mart/features/category/controllers/category_controller.dart';
import 'package:sixam_mart/features/coupon/controllers/coupon_controller.dart';
import 'package:sixam_mart/features/flash_sale/controllers/flash_sale_controller.dart';
import 'package:sixam_mart/features/language/controllers/language_controller.dart';
import 'package:sixam_mart/features/location/controllers/location_controller.dart';
import 'package:sixam_mart/features/notification/controllers/notification_controller.dart';
import 'package:sixam_mart/features/item/controllers/item_controller.dart';
import 'package:sixam_mart/features/store/controllers/store_controller.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart/features/address/controllers/address_controller.dart';
import 'package:sixam_mart/features/home/screens/modules/food_home_screen.dart';
import 'package:sixam_mart/features/home/screens/modules/grocery_home_screen.dart';
import 'package:sixam_mart/features/home/screens/modules/pharmacy_home_screen.dart';
import 'package:sixam_mart/features/home/screens/modules/shop_home_screen.dart';
import 'package:sixam_mart/features/parcel/controllers/parcel_controller.dart';
import 'package:sixam_mart/features/rental_module/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/rental_module/home/screens/taxi_home_screen.dart';
import 'package:sixam_mart/features/rental_module/rental_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:sixam_mart/helper/address_helper.dart';
import 'package:sixam_mart/helper/auth_helper.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/common/widgets/item_view.dart';
import 'package:sixam_mart/common/widgets/menu_drawer.dart';
import 'package:sixam_mart/common/widgets/paginated_list_view.dart';
import 'package:sixam_mart/common/widgets/web_menu_bar.dart';
import 'package:sixam_mart/features/home/screens/web_new_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/home/widgets/module_view.dart';
import 'package:sixam_mart/features/home/widgets/category_view.dart';
import 'package:sixam_mart/features/home/widgets/category_tab_widget.dart';
import 'package:sixam_mart/features/home/widgets/thirty_minute/thirty_minute_delivery_view.dart';
import 'package:sixam_mart/features/parcel/screens/parcel_category_screen.dart';
import 'package:sixam_mart/features/location/screens/pick_map_screen.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});


  static Future<void> loadData(bool reload, {bool fromModule = false}) async {
    Get.find<LocationController>().syncZoneData();
    Get.find<FlashSaleController>().setEmptyFlashSale(fromModule: fromModule);
    // print('------------call from home');
    // await Get.find<CartController>().getCartDataOnline();
    if(AuthHelper.isLoggedIn()) {
      Get.find<StoreController>().getVisitAgainStoreList(fromModule: fromModule);
    }
    if(Get.find<SplashController>().module != null && !Get.find<SplashController>().configModel!.moduleConfig!.module!.isParcel! && !Get.find<SplashController>().configModel!.moduleConfig!.module!.isTaxi!) {
      Get.find<BannerController>().getBannerList(reload);
      Get.find<StoreController>().getRecommendedStoreList();
      if(Get.find<SplashController>().module!.moduleType.toString() == AppConstants.grocery) {
        Get.find<FlashSaleController>().getFlashSale(reload, false);
      }
      if(Get.find<SplashController>().module!.moduleType.toString() == AppConstants.ecommerce) {
        Get.find<ItemController>().getFeaturedCategoriesItemList(false, false);
        Get.find<FlashSaleController>().getFlashSale(reload, false);
        Get.find<BrandsController>().getBrandList();
      }
      Get.find<BannerController>().getPromotionalBannerList(reload);
      Get.find<ItemController>().getDiscountedItemList(reload, false, 'all');
      Get.find<CategoryController>().getCategoryList(reload);
      Get.find<StoreController>().getPopularStoreList(reload, 'all', false);
      Get.find<CampaignController>().getBasicCampaignList(reload);
      Get.find<CampaignController>().getItemCampaignList(reload);
      Get.find<ItemController>().getPopularItemList(reload, 'all', false);
      Get.find<StoreController>().getLatestStoreList(reload, 'all', false);
      Get.find<StoreController>().getTopOfferStoreList(reload, false);
      Get.find<ItemController>().getReviewedItemList(reload, 'all', false);
      Get.find<ItemController>().getRecommendedItemList(reload, 'all', false);
      Get.find<StoreController>().getStoreList(1, reload);
      Get.find<AdvertisementController>().getAdvertisementList();
    }
    if(AuthHelper.isLoggedIn()) {
      // Get.find<StoreController>().getVisitAgainStoreList(fromModule: fromModule);
      await Get.find<ProfileController>().getUserInfo();
      Get.find<NotificationController>().getNotificationList(reload);
      Get.find<CouponController>().getCouponList();
    }
    Get.find<SplashController>().getModules();
    if(Get.find<SplashController>().module == null && Get.find<SplashController>().configModel!.module == null) {
      Get.find<BannerController>().getFeaturedBanner();
      Get.find<StoreController>().getFeaturedStoreList();
      if(AuthHelper.isLoggedIn()) {
        Get.find<AddressController>().getAddressList();
      }
    }
    if(Get.find<SplashController>().module != null && Get.find<SplashController>().configModel!.moduleConfig!.module!.isParcel!) {
      Get.find<ParcelController>().getParcelCategoryList();
    }
    if(Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.pharmacy) {
      Get.find<ItemController>().getBasicMedicine(reload, false);
      Get.find<StoreController>().getFeaturedStoreList();
      await Get.find<ItemController>().getCommonConditions(false);
      if(Get.find<ItemController>().commonConditions!.isNotEmpty) {
        Get.find<ItemController>().getConditionsWiseItem(Get.find<ItemController>().commonConditions![0].id!, false);
      }
    }
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _headerKey = GlobalKey();
  String? _selectedButton; // '30mins', '1day', or 'services'

  @override
  void initState() {
    super.initState();
    // Check if 30-minute mode is enabled and set button state accordingly
    final thirtyController = Get.find<ThirtyMinuteDeliveryController>();
    if (thirtyController.modeEnabled) {
      _selectedButton = '30mins';
    }
    
    HomeScreen.loadData(false).then((value) {
      Get.find<SplashController>().getReferBottomSheetStatus();

      if((Get.find<ProfileController>().userInfoModel?.isValidForDiscount??false) && Get.find<SplashController>().showReferBottomSheet) {
        _showReferBottomSheet();
      }
    });

    if(!ResponsiveHelper.isWeb()) {
      Get.find<LocationController>().getZone(
          AddressHelper.getUserAddressFromSharedPref()!.latitude,
          AddressHelper.getUserAddressFromSharedPref()!.longitude, false, updateInAddress: true
      );
    }

    _scrollController.addListener(() {
      if(_scrollController.position.userScrollDirection == ScrollDirection.reverse){
        if(Get.find<HomeController>().showFavButton){
          Get.find<HomeController>().changeFavVisibility();
          Future.delayed(const Duration(milliseconds: 800), () => Get.find<HomeController>().changeFavVisibility());
        }
      }else {
        if(Get.find<HomeController>().showFavButton){
          Get.find<HomeController>().changeFavVisibility();
          Future.delayed(const Duration(milliseconds: 800), () => Get.find<HomeController>().changeFavVisibility());
        }
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  void _showReferBottomSheet() {
    ResponsiveHelper.isDesktop(context) ? Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge)),
        insetPadding: const EdgeInsets.all(22),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: const ReferBottomSheetWidget(),
      ),
      useSafeArea: false,
    ).then((value) => Get.find<SplashController>().saveReferBottomSheetStatus(false))
        : showModalBottomSheet(
      isScrollControlled: true, useRootNavigator: true, context: Get.context!,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusExtraLarge), topRight: Radius.circular(Dimensions.radiusExtraLarge)),
      ),
      builder: (context) {
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.8),
          child: const ReferBottomSheetWidget(),
        );
      },
    ).then((value) => Get.find<SplashController>().saveReferBottomSheetStatus(false));
  }

  void _showThirtyMinDeliveryOptions() {
    showModalBottomSheet(
      isScrollControlled: true,
      useRootNavigator: true,
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Dimensions.radiusExtraLarge),
          topRight: Radius.circular(Dimensions.radiusExtraLarge),
        ),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),
              Text(
                'Choose Delivery Option',
                style: robotoBold.copyWith(
                  fontSize: Dimensions.fontSizeLarge,
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),
              InkWell(
                onTap: () {
                  Get.back();
                  _handlePickupLocation(enableThirtyMode: true);
                },
                child: Container(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.location_on, color: Theme.of(context).primaryColor, size: 28),
                      const SizedBox(width: Dimensions.paddingSizeDefault),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pickup Location',
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Select location from map',
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              InkWell(
                onTap: () {
                  Get.back();
                  _handleManualAddress(enableThirtyMode: true);
                },
                child: Container(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.edit_location_alt, color: Theme.of(context).primaryColor, size: 28),
                      const SizedBox(width: Dimensions.paddingSizeDefault),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Add Address Manually',
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Enter address details manually',
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom + Dimensions.paddingSizeDefault),
            ],
          ),
        );
      },
    );
  }

  void _showOneDayDeliveryOptions() {
    showModalBottomSheet(
      isScrollControlled: true,
      useRootNavigator: true,
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Dimensions.radiusExtraLarge),
          topRight: Radius.circular(Dimensions.radiusExtraLarge),
        ),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),
              Text(
                'Choose Delivery Option',
                style: robotoBold.copyWith(
                  fontSize: Dimensions.fontSizeLarge,
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),
              InkWell(
                onTap: () {
                  Get.back();
                  _handlePickupLocation();
                },
                child: Container(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.location_on, color: Theme.of(context).primaryColor, size: 28),
                      const SizedBox(width: Dimensions.paddingSizeDefault),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pickup Location',
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Select location from map',
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              InkWell(
                onTap: () {
                  Get.back();
                  _handleManualAddress();
                },
                child: Container(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.edit_location_alt, color: Theme.of(context).primaryColor, size: 28),
                      const SizedBox(width: Dimensions.paddingSizeDefault),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Add Address Manually',
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Enter address details manually',
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom + Dimensions.paddingSizeDefault),
            ],
          ),
        );
      },
    );
  }

  void _handlePickupLocation({bool enableThirtyMode = false}) {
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
                  _saveAddressAndNavigate(address, enableThirtyMode: enableThirtyMode);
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
              _saveAddressAndNavigate(address, enableThirtyMode: enableThirtyMode);
            },
          ),
        );
      }
    });
  }

  void _handleManualAddress({bool enableThirtyMode = false}) {
    Get.toNamed(
      RouteHelper.getAddAddressRoute(
        false,
        false,
        AddressHelper.getUserAddressFromSharedPref()?.zoneId ?? 0,
      ),
    )?.then((value) {
      // After adding address, navigate back to home
      Get.offAllNamed(RouteHelper.getMainRoute('home'));
      if(enableThirtyMode) {
        _toggleThirtyMinuteMode(true);
      } else {
        _toggleThirtyMinuteMode(false);
      }
    });
  }

  void _saveAddressAndNavigate(AddressModel address, {bool enableThirtyMode = false}) {
    Get.find<LocationController>().saveAddressAndNavigate(
      address,
      false,
      'home',
      false,
      ResponsiveHelper.isDesktop(context),
    );
    // Navigate back to home after saving address
    Get.offAllNamed(RouteHelper.getMainRoute('home'));
    _toggleThirtyMinuteMode(enableThirtyMode, address: address);
  }

  void _toggleThirtyMinuteMode(bool enable, {AddressModel? address}) {
    final controller = Get.find<ThirtyMinuteDeliveryController>();
    if(enable) {
      if(address != null) {
        controller.enableMode(address);
      } else {
        // Try to get address from shared pref, but enable mode even if not available
        final userAddress = AddressHelper.getUserAddressFromSharedPref();
        controller.setAddressIfAvailable(userAddress);
      }
    } else {
      controller.disableMode();
    }
  }

  Future<void> loadTaxiApis() async{
    await Get.find<TaxiHomeController>().getTaxiBannerList(true);
    await Get.find<TaxiHomeController>().getTopRatedCarList(1, true);
    if (AuthHelper.isLoggedIn()) {
      await Get.find<AddressController>().getAddressList();
      await Get.find<TaxiHomeController>().getTaxiCouponList(true);
      await Get.find<TaxiCartController>().getCarCartList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(builder: (splashController) {
      if(splashController.moduleList != null && splashController.moduleList!.length == 1) {
        splashController.switchModule(0, true);
      }
      bool showMobileModule = !ResponsiveHelper.isDesktop(context) && splashController.module == null && splashController.configModel!.module == null;
      // bool isParcel = splashController.module != null && splashController.configModel!.moduleConfig!.module!.isParcel!;
      bool isParcel = splashController.module != null && splashController.module!.moduleType.toString() == AppConstants.parcel;
      bool isPharmacy = splashController.module != null && splashController.module!.moduleType.toString() == AppConstants.pharmacy;
      bool isFood = splashController.module != null && splashController.module!.moduleType.toString() == AppConstants.food;
      bool isShop = splashController.module != null && splashController.module!.moduleType.toString() == AppConstants.ecommerce;
      bool isGrocery = splashController.module != null && splashController.module!.moduleType.toString() == AppConstants.grocery;
      bool isTaxi = splashController.module != null && splashController.module!.moduleType.toString() == AppConstants.taxi;
      bool canSwitchModule = splashController.module != null && splashController.configModel!.module == null && splashController.moduleList != null && splashController.moduleList!.length != 1;

      return GetBuilder<HomeController>(builder: (homeController) {
        final theme = Theme.of(context);
        final bool isDarkTheme = theme.brightness == Brightness.dark;
        // Use orange from light theme (0xFFea8300) and green from dark theme (0xFF118244)
        const Color lightThemeOrange = Color(0xFFea8300);
        const Color darkThemeGreen = Color(0xFF118244);
        // Solid background color (no gradient) - darker for light theme, lighter for dark theme
        final Color quickActionsBackgroundColor = isDarkTheme 
            ? darkThemeGreen.withOpacity(0.75) // More lighter green for dark theme
            : const Color(0xFFFFD0A0); // Darker orange for light theme
        final Color heroForeground = Colors.black87;
        final Color heroMutedForeground = Colors.black54;
        final Color quickActionsBorder = Colors.black.withOpacity(0.08);
        final Color heroIconBackground = Colors.white.withOpacity(isDarkTheme ? 0.15 : 0.25);
        final Color searchFieldColor = isDarkTheme
            ? theme.colorScheme.surface.withOpacity(0.9)
            : Colors.white;
        final Color searchFieldBorder = Colors.black.withOpacity(0.05);
        final Color heroShadowColor = Colors.black.withOpacity(isDarkTheme ? 0.35 : 0.18);

        return Scaffold(
          appBar: ResponsiveHelper.isDesktop(context) ? const WebMenuBar() : null,
          endDrawer: const MenuDrawer(),
          endDrawerEnableOpenDragGesture: false,
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: isParcel ? const ParcelCategoryScreen() : SafeArea(
            child: RefreshIndicator(
              onRefresh: () async {
                splashController.setRefreshing(true);
                if (Get.find<SplashController>().module != null && !isTaxi) {
                  await Get.find<LocationController>().syncZoneData();
                  await Get.find<BannerController>().getBannerList(true);
                  if (isGrocery) {
                    await Get.find<FlashSaleController>().getFlashSale(true, true);
                  }
                  await Get.find<BannerController>().getPromotionalBannerList(true);
                  await Get.find<ItemController>().getDiscountedItemList(true, false, 'all');
                  await Get.find<CategoryController>().getCategoryList(true);
                  await Get.find<StoreController>().getPopularStoreList(true, 'all', false);
                  await Get.find<CampaignController>().getItemCampaignList(true);
                  Get.find<CampaignController>().getBasicCampaignList(true);
                  await Get.find<ItemController>().getPopularItemList(true, 'all', false);
                  await Get.find<StoreController>().getLatestStoreList(true, 'all', false);
                  await Get.find<StoreController>().getTopOfferStoreList(true, false);
                  await Get.find<ItemController>().getReviewedItemList(true, 'all', false);
                  await Get.find<StoreController>().getStoreList(1, true);
                  Get.find<AdvertisementController>().getAdvertisementList();
                  if (AuthHelper.isLoggedIn()) {
                    await Get.find<ProfileController>().getUserInfo();
                    await Get.find<NotificationController>().getNotificationList(true);
                    Get.find<CouponController>().getCouponList();
                  }
                  if (isPharmacy) {
                    Get.find<ItemController>().getBasicMedicine(true, true);
                    Get.find<ItemController>().getCommonConditions(true);
                  }
                  if (isShop) {
                    await Get.find<FlashSaleController>().getFlashSale(true, true);
                    Get.find<ItemController>().getFeaturedCategoriesItemList(true, true);
                    Get.find<BrandsController>().getBrandList();
                  }
                } else if(isTaxi) {
                  await loadTaxiApis();
                } else {
                  await Get.find<BannerController>().getFeaturedBanner();
                  await Get.find<SplashController>().getModules();
                  if (AuthHelper.isLoggedIn()) {
                    await Get.find<AddressController>().getAddressList();
                  }
                  await Get.find<StoreController>().getFeaturedStoreList();
                }
                splashController.setRefreshing(false);
              },
              child: ResponsiveHelper.isDesktop(context) ? WebNewHomeScreen(
                scrollController: _scrollController,
              ) : CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [

                  /// Location & Quick Actions
                  SliverToBoxAdapter(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: isDarkTheme
                              ? [
                                  darkThemeGreen.withOpacity(0.9),
                                  const Color(0xFFD0D0D0).withOpacity(0.3), // Darker off-white
                                  darkThemeGreen.withOpacity(0.75),
                                ]
                              : [
                                  const Color(0xFFea8300), // Orange on top-left
                                  const Color(0xFFD0D0D0), // Darker off-white in center
                                  const Color(0xFF118244), // Green on bottom-right
                                ],
                          stops: const [0.0, 0.5, 1.0], // Orange at 0%, Darker off-white at 50%, Green at 100%
                        ),
                        borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                      ),
                      child: Column(
                        children: [
                          // Top row: Logo (left), Location (middle), Notification (right)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if(canSwitchModule)
                                  InkWell(
                                    onTap: () {
                                      splashController.removeModule();
                                      Get.find<StoreController>().resetStoreData();
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                                      child: Image.asset(
                                        Images.moduleIcon,
                                        height: 30,
                                        width: 30,
                                        color: heroForeground,
                                      ),
                                    ),
                                  ),
                                // Logo - 70%
                                Expanded(
                                  flex: 7,
                                  child: InkWell(
                                    onTap: () {
                                      // Optional: Add logo tap action if needed
                                    },
                                    borderRadius: BorderRadius.circular(30),
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 0,
                                          right: Dimensions.paddingSizeSmall,
                                          top: Dimensions.paddingSizeExtraSmall,
                                          bottom: Dimensions.paddingSizeExtraSmall,
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                          child: Image.asset(
                                            Images.logo,
                                            height: 75,
                                            fit: BoxFit.fitWidth,
                                            alignment: Alignment.centerLeft,
                                          ),
                                        ),
                                      ),
                                  ),
                                ),
                                const SizedBox(width: Dimensions.paddingSizeSmall),
                                // Location info - 20%
                                Expanded(
                                  flex: 2,
                                  child: InkWell(
                                    onTap: () => Get.find<LocationController>().navigateToLocationScreen('home'),
                                    child: GetBuilder<LocationController>(builder: (_) {
                                      final userAddress = AddressHelper.getUserAddressFromSharedPref();
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Your Location',
                                            style: robotoBold.copyWith(
                                              fontSize: Dimensions.fontSizeLarge,
                                              color: heroForeground,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.location_pin,
                                                size: 16,
                                                color: heroForeground,
                                              ),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                child: Text(
                                                  userAddress?.address ?? 'Unknown Location Found',
                                                  style: robotoRegular.copyWith(
                                                    fontSize: Dimensions.fontSizeSmall,
                                                    color: heroMutedForeground,
                                                  ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      );
                                    }),
                                  ),
                                ),
                                const SizedBox(width: Dimensions.paddingSizeSmall),
                                // Notification - 10%
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () => Get.toNamed(RouteHelper.getNotificationRoute()),
                                    borderRadius: BorderRadius.circular(30),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeExtraSmall),
                                      child: GetBuilder<NotificationController>(builder: (notificationController) {
                                        return Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Icon(
                                              CupertinoIcons.bell,
                                              size: 26,
                                              color: heroForeground,
                                            ),
                                            if(notificationController.hasNotification)
                                              Positioned(
                                                right: -2,
                                                top: -2,
                                                child: Container(
                                                  height: 10,
                                                  width: 10,
                                                  decoration: BoxDecoration(
                                                    color: heroForeground,
                                                    shape: BoxShape.circle,
                                                    border: Border.all(color: quickActionsBorder, width: 1),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        );
                                      }),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: Dimensions.paddingSizeSmall),
                            // Middle row: Full-width search bar
                            InkWell(
                              onTap: () => Get.toNamed(RouteHelper.getSearchRoute()),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Dimensions.paddingSizeDefault,
                                  vertical: Dimensions.paddingSizeSmall,
                                ),
                                decoration: BoxDecoration(
                                  color: searchFieldColor,
                                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                  border: Border.all(color: searchFieldBorder),
                                  boxShadow: [
                                    BoxShadow(
                                      color: theme.shadowColor,
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.search,
                                      size: 18,
                                      color: Colors.black,
                                    ),
                                    const SizedBox(width: Dimensions.paddingSizeSmall),
                                    Expanded(
                                      child: Text(
                                        'Search your desired items or stores',
                                        style: robotoRegular.copyWith(
                                          fontSize: Dimensions.fontSizeSmall,
                                          color: Theme.of(context).hintColor,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                            Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 60,
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          _selectedButton = '30mins';
                                        });
                                        // Always show location selection first (like 1 day delivery)
                                        _showThirtyMinDeliveryOptions();
                                      },
                                      child: _InfoPill(
                                        icon: Icons.bolt,
                                        label: '30 Min Delivery',
                                        isSelected: _selectedButton == '30mins',
                                        buttonType: '30mins',
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: Dimensions.paddingSizeSmall),
                                Expanded(
                                  child: SizedBox(
                                    height: 60,
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          _selectedButton = '1day';
                                        });
                                        // Disable 30-minute mode and show default home
                                        _toggleThirtyMinuteMode(false);
                                        // Navigate to home to show default view
                                        Get.offAllNamed(RouteHelper.getMainRoute('home'));
                                      },
                                      child: _InfoPill(
                                        icon: Icons.local_shipping,
                                        label: '1 Day Delivery',
                                        isSelected: _selectedButton == '1day',
                                        buttonType: '1day',
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: Dimensions.paddingSizeSmall),
                                Expanded(
                                  child: SizedBox(
                                    height: 60,
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          _selectedButton = 'services';
                                        });
                                        _toggleThirtyMinuteMode(false);
                                        Get.toNamed(RouteHelper.getServicesRoute());
                                      },
                                      child: _InfoPill(
                                        icon: Icons.design_services_outlined,
                                        label: 'Services  ',
                                        isSelected: _selectedButton == 'services',
                                        buttonType: 'services',
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: Center(child: SizedBox(
                      width: Dimensions.webMaxWidth,
                      child: GetBuilder<ThirtyMinuteDeliveryController>(builder: (thirtyController) {
                        if(thirtyController.modeEnabled) {
                          return ThirtyMinuteDeliveryView(controller: thirtyController);
                        }
                        return !showMobileModule ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                          isGrocery ? const GroceryHomeScreen()
                              : isPharmacy ? const PharmacyHomeScreen()
                              : isFood ? const FoodHomeScreen()
                              : isShop ? const ShopHomeScreen()
                              : isTaxi ? const TaxiHomeScreen()
                              : const SizedBox(),

                        ]) : ModuleView(splashController: splashController);
                      }),
                    )),
                  ),

                  !showMobileModule && !isTaxi ? SliverPersistentHeader(
                    key: _headerKey,
                    pinned: true,
                    delegate: SliverDelegate(
                      height: 85,
                      child: const AllStoreFilterWidget(),
                    ),
                  ) : const SliverToBoxAdapter(),

                  SliverToBoxAdapter(child: !showMobileModule && !isTaxi ? Center(child: GetBuilder<StoreController>(builder: (storeController) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: ResponsiveHelper.isDesktop(context) ? 0 : 100),
                      child: PaginatedListView(
                        scrollController: _scrollController,
                        totalSize: storeController.storeModel?.totalSize,
                        offset: storeController.storeModel?.offset,
                        onPaginate: (int? offset) async => await storeController.getStoreList(offset!, false),
                        itemView: ItemsView(
                          isStore: true,
                          items: null,
                          isFoodOrGrocery: (isFood || isGrocery),
                          stores: storeController.storeModel?.stores,
                          padding: EdgeInsets.symmetric(
                            horizontal: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeExtraSmall : Dimensions.paddingSizeSmall,
                            vertical: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeExtraSmall : Dimensions.paddingSizeDefault,
                          ),
                        ),
                      ),
                    );
                  })) : const SizedBox()),

                ],
              ),
            ),
          ),

          bottomNavigationBar: !showMobileModule && !isTaxi && !isParcel
              ? const CategoryTabWidget()
              : null,

        );
      });
    });
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? textColor;
  final bool isSelected;
  final String? buttonType;

  const _InfoPill({
    required this.icon, 
    required this.label,
    this.backgroundColor,
    this.iconColor,
    this.textColor,
    this.isSelected = false,
    this.buttonType,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDarkTheme = theme.brightness == Brightness.dark;
    final Color searchFieldColor = isDarkTheme
        ? theme.colorScheme.surface.withOpacity(0.9)
        : Colors.white;
    
    // Determine background color based on selection and button type
    Color pillBackgroundColor;
    if (isSelected && buttonType == '30mins') {
      pillBackgroundColor = const Color(0xFFea8300); // Orange for 30 mins
    } else if (isSelected && buttonType == 'services') {
      pillBackgroundColor = const Color(0xFF118244); // Green for services
    } else {
      pillBackgroundColor = backgroundColor ?? searchFieldColor; // Default for 1 day or unselected
    }
    
    final bool hasCustomColor = backgroundColor != null || (isSelected && (buttonType == '30mins' || buttonType == 'services'));
    final Color borderColor = hasCustomColor 
        ? (isSelected && (buttonType == '30mins' || buttonType == 'services') 
            ? pillBackgroundColor.withOpacity(0.3)
            : backgroundColor?.withOpacity(0.3) ?? Colors.black.withOpacity(0.05))
        : Colors.black.withOpacity(0.05);
    final Color finalIconColor = iconColor ?? Colors.black;
    final Color finalTextColor = textColor ?? Colors.black;

    return SizedBox.expand(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeSmall,
          vertical: Dimensions.paddingSizeSmall,
        ),
        decoration: BoxDecoration(
          color: pillBackgroundColor,
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor,
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: finalIconColor),
            SizedBox(width: buttonType == 'services' ? 2 : Dimensions.paddingSizeExtraSmall),
            Expanded(
              child: Text(
                label,
                style: robotoMedium.copyWith(
                  fontSize: Dimensions.fontSizeExtraSmall,
                  color: finalTextColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.visible,
                textAlign: TextAlign.center,
                softWrap: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Color _shiftColor(Color color, double amount) {
  final HSLColor hsl = HSLColor.fromColor(color);
  final double lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
  return hsl.withLightness(lightness).toColor();
}

class SliverDelegate extends SliverPersistentHeaderDelegate {
  Widget child;
  double height;
  Function(bool isPinned)? callback;
  bool isPinned = false;

  SliverDelegate({required this.child, this.height = 50, this.callback});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    isPinned = shrinkOffset == maxExtent /*|| shrinkOffset < maxExtent*/;
    if(callback != null) {
      callback!(isPinned);
    }
    return child;
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(SliverDelegate oldDelegate) {
    return oldDelegate.maxExtent != height || oldDelegate.minExtent != height || child != oldDelegate.child;
  }
}

