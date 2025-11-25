import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:url_launcher/url_launcher_string.dart';

class CreateWebsiteScreen extends StatelessWidget {
  const CreateWebsiteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Create Website'.tr),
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
                      Icons.language,
                      size: 80,
                      color: Theme.of(context).cardColor,
                    ),
                    const SizedBox(height: Dimensions.paddingSizeDefault),
                    Text(
                      'Build Your Professional Website'.tr,
                      style: robotoBold.copyWith(
                        fontSize: Dimensions.fontSizeExtraLarge,
                        color: Theme.of(context).cardColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: Dimensions.paddingSizeSmall),
                    Text(
                      'Create a stunning online presence for your business'.tr,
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
                'Why Choose Our Website Development Service?'.tr,
                style: robotoBold.copyWith(
                  fontSize: Dimensions.fontSizeLarge,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              _buildFeatureCard(
                context,
                icon: Icons.devices,
                title: 'Responsive Design'.tr,
                description: 'Beautiful websites that look perfect on all devices - desktop, tablet, and mobile.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.search,
                title: 'SEO Optimized'.tr,
                description: 'Built with SEO best practices to help your website rank higher in search engines.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.speed,
                title: 'Fast Loading'.tr,
                description: 'Optimized for speed with fast page load times and excellent performance.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.shopping_bag,
                title: 'E-Commerce Integration'.tr,
                description: 'Full online store functionality with secure payment processing and inventory management.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.admin_panel_settings,
                title: 'Easy Content Management'.tr,
                description: 'User-friendly admin panel to manage your website content easily.'.tr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              _buildFeatureCard(
                context,
                icon: Icons.security,
                title: 'Secure & Protected'.tr,
                description: 'SSL certificates and security measures to keep your website and customer data safe.'.tr,
              ),

              const SizedBox(height: Dimensions.paddingSizeExtremeLarge),

              // Services Section
              Text(
                'Our Website Services'.tr,
                style: robotoBold.copyWith(
                  fontSize: Dimensions.fontSizeLarge,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              _buildServiceCard(
                context,
                'Business Website'.tr,
                'Professional websites for businesses of all sizes.'.tr,
                Icons.business,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildServiceCard(
                context,
                'E-Commerce Store'.tr,
                'Complete online stores with shopping cart and payment integration.'.tr,
                Icons.store,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildServiceCard(
                context,
                'Portfolio Website'.tr,
                'Showcase your work and attract clients with a stunning portfolio.'.tr,
                Icons.work,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildServiceCard(
                context,
                'Blog Platform'.tr,
                'Content management systems for blogs and news websites.'.tr,
                Icons.article,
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

              _buildProcessStep(context, '1', 'Discovery'.tr, 'Understanding your business needs and goals.'.tr),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildProcessStep(context, '2', 'Design & Prototype'.tr, 'Creating visual designs and interactive prototypes.'.tr),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildProcessStep(context, '3', 'Development'.tr, 'Building your website with modern technologies.'.tr),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              _buildProcessStep(context, '4', 'Launch & Support'.tr, 'Deploying your website and providing ongoing support.'.tr),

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
                      query: 'subject=Website Development Inquiry',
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

  Widget _buildServiceCard(BuildContext context, String title, String description, IconData icon) {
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

