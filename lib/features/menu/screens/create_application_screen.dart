import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:url_launcher/url_launcher_string.dart';

class CreateApplicationScreen extends StatelessWidget {
  const CreateApplicationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Create Application'.tr),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtremeLarge),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).primaryColor,
                      Theme.of(context).primaryColor.withValues(alpha: 0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.phone_android,
                      size: 80,
                      color: Theme.of(context).cardColor,
                    ),
                    const SizedBox(height: Dimensions.paddingSizeDefault),
                    Text(
                      'Build Your Mobile Application'.tr,
                      style: robotoBold.copyWith(
                        fontSize: Dimensions.fontSizeExtraLarge,
                        color: Theme.of(context).cardColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: Dimensions.paddingSizeSmall),
                    Text(
                      'Transform your business with a custom mobile app'.tr,
                      style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeDefault,
                        color: Theme.of(context).cardColor.withValues(alpha: 0.9),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: Dimensions.paddingSizeExtremeLarge),

              // Features Section
              Text(
                'Why Choose Our App Development Service?'.tr,
                style: robotoBold.copyWith(
                  fontSize: Dimensions.fontSizeLarge,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              _buildFeatureCard(
                context,
                icon: Icons.design_services,
                title: 'Custom Design'.tr,
                description: 'Unique and tailored app design that matches your brand identity and user preferences.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.speed,
                title: 'High Performance'.tr,
                description: 'Lightning-fast apps optimized for speed and efficiency across all devices.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.security,
                title: 'Secure & Reliable'.tr,
                description: 'Enterprise-grade security with regular updates and reliable infrastructure.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.shopping_cart,
                title: 'E-Commerce Ready'.tr,
                description: 'Full-featured shopping experience with payment integration and order management.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.analytics,
                title: 'Analytics & Insights'.tr,
                description: 'Track user behavior, sales, and performance with comprehensive analytics dashboard.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.support_agent,
                title: '24/7 Support'.tr,
                description: 'Round-the-clock technical support to help you succeed.'.tr,
              ),

              const SizedBox(height: Dimensions.paddingSizeExtremeLarge),

              // Process Section
              Text(
                'Our Development Process'.tr,
                style: robotoBold.copyWith(
                  fontSize: Dimensions.fontSizeLarge,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              _buildProcessStep(context, '1', 'Consultation'.tr, 'We discuss your requirements and business goals.'.tr),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildProcessStep(context, '2', 'Design & Planning'.tr, 'Create wireframes and design mockups for approval.'.tr),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildProcessStep(context, '3', 'Development'.tr, 'Build your app with cutting-edge technology.'.tr),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildProcessStep(context, '4', 'Testing & Launch'.tr, 'Thorough testing and deployment to app stores.'.tr),

              const SizedBox(height: Dimensions.paddingSizeExtremeLarge),

              // CTA Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    // You can add contact functionality here
                    final Uri emailLaunchUri = Uri(
                      scheme: 'mailto',
                      path: 'support@example.com',
                      query: 'subject=App Development Inquiry',
                    );
                    if (await canLaunchUrlString(emailLaunchUri.toString())) {
                      launchUrlString(emailLaunchUri.toString(), mode: LaunchMode.externalApplication);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
                    backgroundColor: Theme.of(context).primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    ),
                  ),
                  child: Text(
                    'Get Started Today'.tr,
                    style: robotoBold.copyWith(
                      fontSize: Dimensions.fontSizeLarge,
                      color: Theme.of(context).cardColor,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: Dimensions.paddingSizeExtremeLarge),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, {required IconData icon, required String title, required String description}) {
    return Container(
      padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).primaryColor,
              size: 30,
            ),
          ),
          const SizedBox(width: Dimensions.paddingSizeLarge),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                Text(
                  description,
                  style: robotoRegular.copyWith(
                    fontSize: Dimensions.fontSizeSmall,
                    color: Theme.of(context).textTheme.bodyLarge?.color?.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessStep(BuildContext context, String step, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                step,
                style: robotoBold.copyWith(
                  fontSize: Dimensions.fontSizeLarge,
                  color: Theme.of(context).cardColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: Dimensions.paddingSizeLarge),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                Text(
                  description,
                  style: robotoRegular.copyWith(
                    fontSize: Dimensions.fontSizeSmall,
                    color: Theme.of(context).textTheme.bodyLarge?.color?.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

