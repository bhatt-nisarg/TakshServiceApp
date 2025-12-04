import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/home/domain/models/thirty_minute_delivery_models.dart';
import 'package:sixam_mart/features/home/widgets/thirty_minute/thirty_minute_delivery_view.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';

class ThirtyMinuteOrderWidget extends StatelessWidget {
  final ThirtyMinuteOrderModel order;
  final List<String> timelineLabels;
  final bool isRunning;

  const ThirtyMinuteOrderWidget({
    super.key,
    required this.order,
    required this.timelineLabels,
    required this.isRunning,
  });

  @override
  Widget build(BuildContext context) {
    final int safeIndex = order.statusIndex.clamp(0, timelineLabels.length - 1);
    final progressLabel = order.isCancelled
        ? 'Order Cancelled'
        : timelineLabels[safeIndex];

    return Container(
      padding: ResponsiveHelper.isDesktop(context) 
          ? const EdgeInsets.all(Dimensions.paddingSizeSmall) 
          : null,
      margin: ResponsiveHelper.isDesktop(context) 
          ? const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall) 
          : null,
      decoration: ResponsiveHelper.isDesktop(context) 
          ? BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            )
          : null,
      child: CustomInkWell(
        onTap: () {
          if (isRunning && !order.isCancelled) {
            _showTrackingBottomSheet(context);
          }
        },
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Stack(
                  children: [
                    Container(
                      height: ResponsiveHelper.isDesktop(context) ? 80 : 60,
                      width: ResponsiveHelper.isDesktop(context) ? 80 : 60,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        color: Colors.lightBlue.shade50,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        child: CustomImage(
                          image: order.item.imagePath,
                          height: ResponsiveHelper.isDesktop(context) ? 80 : 60,
                          width: ResponsiveHelper.isDesktop(context) ? 80 : 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.horizontal(
                            right: Radius.circular(Dimensions.radiusSmall),
                          ),
                          color: Colors.lightBlue.shade300,
                        ),
                        child: Text(
                          '30 Min',
                          style: robotoMedium.copyWith(
                            fontSize: Dimensions.fontSizeExtraSmall,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'order_id'.tr + ':',
                            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall),
                          ),
                          const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                          Flexible(
                            child: Text(
                              '#${order.orderNumber}',
                              style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Dimensions.paddingSizeSmall),
                      ResponsiveHelper.isDesktop(context)
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Dimensions.paddingSizeSmall,
                                  vertical: Dimensions.paddingSizeExtraSmall,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  color: order.isCancelled
                                      ? Colors.red.withValues(alpha: 0.1)
                                      : Colors.lightBlue.withValues(alpha: 0.1),
                                ),
                                child: Text(
                                  progressLabel,
                                  style: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeExtraSmall,
                                    color: order.isCancelled
                                        ? Colors.red
                                        : Colors.lightBlue.shade700,
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox(),
                      Text(
                        order.item.name,
                        style: robotoRegular.copyWith(
                          color: Theme.of(context).disabledColor,
                          fontSize: Dimensions.fontSizeSmall,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        DateConverter.dateToDateAndTime(order.createdAt),
                        style: robotoRegular.copyWith(
                          color: Theme.of(context).disabledColor,
                          fontSize: Dimensions.fontSizeSmall,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    !ResponsiveHelper.isDesktop(context)
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: Dimensions.paddingSizeSmall,
                              vertical: Dimensions.paddingSizeExtraSmall,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                              color: order.isCancelled
                                  ? Colors.red.withValues(alpha: 0.1)
                                  : Colors.lightBlue.withValues(alpha: 0.1),
                            ),
                            child: Text(
                              progressLabel,
                              style: robotoMedium.copyWith(
                                fontSize: Dimensions.fontSizeExtraSmall,
                                color: order.isCancelled
                                    ? Colors.red
                                    : Colors.lightBlue.shade700,
                              ),
                            ),
                          )
                        : const SizedBox(),
                    const SizedBox(height: Dimensions.paddingSizeSmall),
                    isRunning && !order.isCancelled
                        ? InkWell(
                            onTap: () => _showTrackingBottomSheet(context),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: Dimensions.paddingSizeSmall,
                                vertical: ResponsiveHelper.isDesktop(context)
                                    ? Dimensions.fontSizeSmall
                                    : Dimensions.paddingSizeExtraSmall,
                              ),
                              decoration: ResponsiveHelper.isDesktop(context)
                                  ? BoxDecoration(
                                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                      color: Colors.lightBlue.shade700,
                                    )
                                  : BoxDecoration(
                                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                      border: Border.all(
                                        width: 1,
                                        color: Colors.lightBlue.shade700,
                                      ),
                                    ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.track_changes,
                                    size: 15,
                                    color: ResponsiveHelper.isDesktop(context)
                                        ? Colors.white
                                        : Colors.lightBlue.shade700,
                                  ),
                                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                  Text(
                                    'track_order'.tr,
                                    style: robotoMedium.copyWith(
                                      fontSize: Dimensions.fontSizeExtraSmall,
                                      color: ResponsiveHelper.isDesktop(context)
                                          ? Colors.white
                                          : Colors.lightBlue.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : Text(
                            '₹${order.item.price.toStringAsFixed(0)}',
                            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall),
                          ),
                  ],
                ),
              ],
            ),
            (ResponsiveHelper.isDesktop(context))
                ? const SizedBox()
                : Padding(
                    padding: const EdgeInsets.only(left: 70),
                    child: Divider(
                      color: Theme.of(context).disabledColor,
                      height: Dimensions.paddingSizeLarge,
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  void _showTrackingBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ThirtyMinuteTrackingSheet(
        order: order,
        timelineLabels: timelineLabels,
        onCancel: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }
}

