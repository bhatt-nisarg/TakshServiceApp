import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/footer_view.dart';
import 'package:sixam_mart/common/widgets/menu_drawer.dart';
import 'package:sixam_mart/common/widgets/web_page_title_widget.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class ServicesCategoryView extends StatelessWidget {
  const ServicesCategoryView({super.key});

  static const List<ServiceCategory> services = [
    ServiceCategory(
      name: 'Courier/Logistics/Parcel Booking',
      icon: Icons.local_shipping_outlined,
      color: Color(0xFF2196F3),
    ),
    ServiceCategory(
      name: 'Electrician',
      icon: Icons.electrical_services_outlined,
      color: Color(0xFFFF9800),
    ),
    ServiceCategory(
      name: 'Plumber',
      icon: Icons.plumbing_outlined,
      color: Color(0xFF00BCD4),
    ),
    ServiceCategory(
      name: 'Housekeeping',
      icon: Icons.cleaning_services_outlined,
      color: Color(0xFF4CAF50),
    ),
    ServiceCategory(
      name: 'Salon/Parlour',
      icon: Icons.content_cut_outlined,
      color: Color(0xFFE91E63),
    ),
    ServiceCategory(
      name: 'Tailoring Services\n(Male/Female)',
      icon: Icons.checkroom_outlined,
      color: Color(0xFF9C27B0),
    ),
    ServiceCategory(
      name: 'Bike/Car/Truck Booking',
      icon: Icons.directions_car_outlined,
      color: Color(0xFFF44336),
    ),
    ServiceCategory(
      name: 'Hotels Booking',
      icon: Icons.hotel_outlined,
      color: Color(0xFF3F51B5),
    ),
    ServiceCategory(
      name: 'Bill Payment',
      icon: Icons.receipt_long_outlined,
      color: Color(0xFF009688),
    ),
    ServiceCategory(
      name: 'Day Care\n(Aaya) Elderly & Children',
      icon: Icons.child_care_outlined,
      color: Color(0xFFFF5722),
    ),
    ServiceCategory(
      name: 'Job Placement',
      icon: Icons.work_outline,
      color: Color(0xFF795548),
    ),
    ServiceCategory(
      name: 'Healthcare\n(Doctor/Nursing/Ambulance)',
      icon: Icons.medical_services_outlined,
      color: Color(0xFFE53935),
    ),
    ServiceCategory(
      name: 'Mechanic\n(Car/Bike)',
      icon: Icons.build_outlined,
      color: Color(0xFF607D8B),
    ),
    ServiceCategory(
      name: 'Insurance Consultant',
      icon: Icons.shield_outlined,
      color: Color(0xFF1976D2),
    ),
    ServiceCategory(
      name: 'IT Services\n(Web/App Development & Management)',
      icon: Icons.computer_outlined,
      color: Color(0xFF00ACC1),
    ),
    ServiceCategory(
      name: 'Education Services',
      icon: Icons.school_outlined,
      color: Color(0xFF7B1FA2),
    ),
    ServiceCategory(
      name: 'Carpenter\n(Furniture)',
      icon: Icons.chair_outlined,
      color: Color(0xFF5D4037),
    ),
    ServiceCategory(
      name: 'Construction Services',
      icon: Icons.construction_outlined,
      color: Color(0xFFFF6F00),
    ),
    ServiceCategory(
      name: 'Tax & Legal Consultant Services',
      icon: Icons.gavel_outlined,
      color: Color(0xFF424242),
    ),
    ServiceCategory(
      name: 'UPI, Online Payment Services',
      icon: Icons.payment_outlined,
      color: Color(0xFF388E3C),
    ),
    ServiceCategory(
      name: 'Fashion Designing',
      icon: Icons.palette_outlined,
      color: Color(0xFFC2185B),
    ),
    ServiceCategory(
      name: 'Confectionery\n(हलवाई) Booking',
      icon: Icons.cake_outlined,
      color: Color(0xFFFF6D00),
    ),
    ServiceCategory(
      name: 'Finance Consultant Services',
      icon: Icons.account_balance_outlined,
      color: Color(0xFF1565C0),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: CustomAppBar(title: 'services'.tr),
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      body: SafeArea(
        child: SingleChildScrollView(
          child: FooterView(
            child: Column(
              children: [
                const WebScreenTitleWidget(title: 'services'),
                SizedBox(
                  width: Dimensions.webMaxWidth,
                  child: Padding(
                    padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: ResponsiveHelper.isDesktop(context)
                            ? 6
                            : ResponsiveHelper.isTab(context)
                                ? 4
                                : 3,
                        childAspectRatio: ResponsiveHelper.isDesktop(context)
                            ? 0.95
                            : ResponsiveHelper.isTab(context)
                                ? 0.9
                                : 0.85,
                        mainAxisSpacing: Dimensions.paddingSizeDefault,
                        crossAxisSpacing: Dimensions.paddingSizeDefault,
                      ),
                      itemCount: services.length,
                      itemBuilder: (context, index) {
                        final service = services[index];
                        return InkWell(
                          onTap: () {
                            // TODO: Navigate to service details or booking screen
                            Get.snackbar(
                              service.name.split('\n').first,
                              'coming_soon'.tr,
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              boxShadow: [
                                BoxShadow(
                                  color: service.color.withValues(alpha: 0.1),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                              border: Border.all(
                                color: service.color.withValues(alpha: 0.2),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                                  decoration: BoxDecoration(
                                    color: service.color.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    service.icon,
                                    size: ResponsiveHelper.isDesktop(context) ? 40 : 32,
                                    color: service.color,
                                  ),
                                ),
                                const SizedBox(height: Dimensions.paddingSizeSmall),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: Dimensions.paddingSizeExtraSmall,
                                  ),
                                  child: Text(
                                    service.name,
                                    textAlign: TextAlign.center,
                                    style: robotoMedium.copyWith(
                                      fontSize: ResponsiveHelper.isDesktop(context)
                                          ? Dimensions.fontSizeDefault
                                          : Dimensions.fontSizeSmall,
                                      color: Theme.of(context).textTheme.bodyLarge!.color,
                                    ),
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: Dimensions.paddingSizeLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ServiceCategory {
  final String name;
  final IconData icon;
  final Color color;

  const ServiceCategory({
    required this.name,
    required this.icon,
    required this.color,
  });
}

