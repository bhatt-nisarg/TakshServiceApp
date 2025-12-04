import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_text_field.dart';
import 'package:sixam_mart/features/auth/controllers/auth_controller.dart';
import 'package:sixam_mart/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart/features/support/controllers/support_controller.dart';
import 'package:sixam_mart/helper/auth_helper.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class CallBackDialogWidget extends StatefulWidget {
  const CallBackDialogWidget({super.key});

  @override
  State<CallBackDialogWidget> createState() => _CallBackDialogWidgetState();
}

class _CallBackDialogWidgetState extends State<CallBackDialogWidget> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _messageFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    // Pre-fill email if user is logged in
    if (AuthHelper.isLoggedIn()) {
      final profileController = Get.find<ProfileController>();
      if (profileController.userInfoModel != null && 
          profileController.userInfoModel!.email != null) {
        _emailController.text = profileController.userInfoModel!.email!;
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    _emailFocus.dispose();
    _messageFocus.dispose();
    super.dispose();
  }

  void _submitRequest() {
    String email = _emailController.text.trim();
    String message = _messageController.text.trim();

    if (email.isEmpty) {
      Get.snackbar('error'.tr, 'enter_email_address'.tr);
      return;
    }

    if (!GetUtils.isEmail(email)) {
      Get.snackbar('error'.tr, 'enter_a_valid_email_address'.tr);
      return;
    }

    if (message.isEmpty) {
      Get.snackbar('error'.tr, 'enter_message'.tr);
      return;
    }

    final supportController = Get.find<SupportController>();
    supportController.submitCallBackRequest(email, message).then((response) {
      if (response.isSuccess) {
        Get.back();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SupportController>(
      builder: (supportController) {
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
            maxWidth: ResponsiveHelper.isDesktop(context) ? 500 : double.infinity,
          ),
          padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: ResponsiveHelper.isDesktop(context) 
                ? BorderRadius.circular(Dimensions.radiusDefault)
                : const BorderRadius.only(
                    topLeft: Radius.circular(Dimensions.radiusExtraLarge),
                    topRight: Radius.circular(Dimensions.radiusExtraLarge),
                  ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'call_me_back'.tr,
                      style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Get.back(),
                    ),
                  ],
                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),
                
                Text(
                  'call_back_request_description'.tr,
                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall),
                ),
                const SizedBox(height: Dimensions.paddingSizeLarge),

                CustomTextField(
                  titleText: 'email'.tr,
                  hintText: 'enter_email_address'.tr,
                  controller: _emailController,
                  focusNode: _emailFocus,
                  nextFocus: _messageFocus,
                  inputType: TextInputType.emailAddress,
                  inputAction: TextInputAction.next,
                  required: true,
                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),

                CustomTextField(
                  titleText: 'message'.tr,
                  hintText: 'enter_your_message_optional'.tr,
                  controller: _messageController,
                  focusNode: _messageFocus,
                  maxLines: 4,
                  inputAction: TextInputAction.done,
                  required: true,
                ),
                const SizedBox(height: Dimensions.paddingSizeLarge),

                CustomButton(
                  buttonText: 'submit'.tr,
                  isLoading: supportController.isLoading,
                  onPressed: _submitRequest,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

