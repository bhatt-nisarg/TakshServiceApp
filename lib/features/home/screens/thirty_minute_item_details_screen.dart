import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/home/controllers/thirty_minute_delivery_controller.dart';
import 'package:sixam_mart/features/home/domain/models/thirty_minute_delivery_models.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class ThirtyMinuteItemDetailsScreen extends StatefulWidget {
  final ThirtyMinuteItemModel item;
  const ThirtyMinuteItemDetailsScreen({super.key, required this.item});

  @override
  State<ThirtyMinuteItemDetailsScreen> createState() => _ThirtyMinuteItemDetailsScreenState();
}

class _ThirtyMinuteItemDetailsScreenState extends State<ThirtyMinuteItemDetailsScreen> {
  int _selectedUnitIndex = 1; // Default to middle option
  int _selectedImageIndex = 0;
  final PageController _imageController = PageController();

  // Demo unit options
  final List<Map<String, dynamic>> _unitOptions = [
    {'size': '38 g', 'price': 30.0, 'originalPrice': 30.0, 'discount': 0},
    {'size': '2 x 38 g', 'price': 57.0, 'originalPrice': 60.0, 'discount': 5},
    {'size': '3 x 38 g', 'price': 84.0, 'originalPrice': 90.0, 'discount': 6},
  ];

  // Demo images
  final List<String> _images = [];

  @override
  void initState() {
    super.initState();
    _images.add(widget.item.imagePath);
    // Add more demo images if needed
    if (widget.item.imagePath.contains('unsplash') || widget.item.imagePath.contains('amazon')) {
      _images.add(widget.item.imagePath);
      _images.add(widget.item.imagePath);
    }
  }

  @override
  void dispose() {
    _imageController.dispose();
    super.dispose();
  }

  int _getRatingCount(int itemId) {
    final counts = [45291, 105000, 1234, 5678, 9012, 3456, 7890, 2345, 6789, 4567, 8901, 3456];
    return counts[itemId % counts.length];
  }

  String _formatRatingCount(int count) {
    if (count >= 100000) {
      return '${(count / 100000).toStringAsFixed(2)} lac';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  String _extractDeliveryTime(String etaLabel) {
    final match = RegExp(r'(\d+)').firstMatch(etaLabel);
    if (match != null) {
      return '${match.group(1)} MINS';
    }
    return '30 MINS';
  }

  @override
  Widget build(BuildContext context) {
    final ratingCount = _getRatingCount(widget.item.id);
    final deliveryTime = _extractDeliveryTime(widget.item.etaLabel);
    final selectedUnit = _unitOptions[_selectedUnitIndex];
    final controller = Get.find<ThirtyMinuteDeliveryController>();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          color: Theme.of(context).textTheme.bodyLarge?.color,
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Theme.of(context).cardColor,
        surfaceTintColor: Theme.of(context).cardColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              Icons.favorite_border,
              color: Theme.of(context).textTheme.bodyLarge?.color,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.search,
              color: Theme.of(context).textTheme.bodyLarge?.color,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.share,
              color: Theme.of(context).textTheme.bodyLarge?.color,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image carousel
                  SizedBox(
                    height: 300,
                    child: Stack(
                      children: [
                        PageView.builder(
                          controller: _imageController,
                          itemCount: _images.length,
                          onPageChanged: (index) {
                            setState(() {
                              _selectedImageIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return CustomImage(
                              image: _images[index],
                              fit: BoxFit.contain,
                            );
                          },
                        ),
                        if (_images.length > 1)
                          Positioned(
                            bottom: 20,
                            left: 0,
                            right: 0,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                _images.length,
                                (index) => Container(
                                  width: 8,
                                  height: 8,
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _selectedImageIndex == index
                                        ? Colors.white
                                        : Colors.white.withOpacity(0.4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Delivery time and rating
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: Dimensions.paddingSizeSmall,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.access_time, size: 16, color: Colors.green.shade700),
                                  const SizedBox(width: 4),
                                  Text(
                                    deliveryTime,
                                    style: robotoMedium.copyWith(
                                      fontSize: Dimensions.fontSizeExtraSmall,
                                      color: Colors.green.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: Dimensions.paddingSizeDefault),
                            ...List.generate(5, (index) => Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 16,
                            )),
                            const SizedBox(width: 4),
                            Text(
                              '(${_formatRatingCount(ratingCount)})',
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeExtraSmall,
                                color: Theme.of(context).disabledColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        // Product title
                        Text(
                          widget.item.name,
                          style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),

                        // Dietary indicator
                        Row(
                          children: [
                            Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(2),
                              ),
                              child: const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 12,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Vegetarian',
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).textTheme.bodyLarge?.color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),

                        // Select Unit section
                        Text(
                          'Select Unit',
                          style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Row(
                          children: List.generate(
                            _unitOptions.length,
                            (index) => Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: index < _unitOptions.length - 1
                                      ? Dimensions.paddingSizeSmall
                                      : 0,
                                ),
                                child: CustomInkWell(
                                  onTap: () {
                                    setState(() {
                                      _selectedUnitIndex = index;
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                                    decoration: BoxDecoration(
                                      color: _selectedUnitIndex == index
                                          ? Colors.green.shade50
                                          : Theme.of(context).cardColor,
                                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                      border: Border.all(
                                        color: _selectedUnitIndex == index
                                            ? Colors.green
                                            : Theme.of(context).dividerColor,
                                        width: _selectedUnitIndex == index ? 2 : 1,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (_unitOptions[index]['discount'] > 0)
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 4,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.orange,
                                              borderRadius: BorderRadius.circular(2),
                                            ),
                                            child: Text(
                                              '${_unitOptions[index]['discount']}% OFF',
                                              style: robotoMedium.copyWith(
                                                fontSize: 8,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        if (_unitOptions[index]['discount'] > 0)
                                          const SizedBox(height: 4),
                                        Text(
                                          _unitOptions[index]['size'],
                                          style: robotoMedium.copyWith(
                                            fontSize: Dimensions.fontSizeSmall,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              '₹${_unitOptions[index]['price'].toStringAsFixed(0)}',
                                              style: robotoBold.copyWith(
                                                fontSize: Dimensions.fontSizeDefault,
                                              ),
                                            ),
                                            if (_unitOptions[index]['discount'] > 0) ...[
                                              const SizedBox(width: 4),
                                              Text(
                                                'MRP ₹${_unitOptions[index]['originalPrice'].toStringAsFixed(0)}',
                                                style: robotoRegular.copyWith(
                                                  fontSize: Dimensions.fontSizeExtraSmall,
                                                  color: Colors.grey,
                                                  decoration: TextDecoration.lineThrough,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        // View product details
                        CustomInkWell(
                          onTap: () {
                            // Show product details dialog or expand
                          },
                          child: Row(
                            children: [
                              Text(
                                'View product details',
                                style: robotoMedium.copyWith(
                                  fontSize: Dimensions.fontSizeSmall,
                                  color: Colors.green,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.keyboard_arrow_down,
                                size: 20,
                                color: Colors.green,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),

                        // Brand section
                        Container(
                          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                ),
                                child: Icon(
                                  Icons.store,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              const SizedBox(width: Dimensions.paddingSizeDefault),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.item.storeName,
                                      style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),
                                    ),
                                    Text(
                                      'Explore all products',
                                      style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeSmall,
                                        color: Theme.of(context).disabledColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right,
                                color: Theme.of(context).disabledColor,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),

                        // Similar products section
                        Text(
                          'Similar products',
                          style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        SizedBox(
                          height: 150,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 3,
                            itemBuilder: (context, index) {
                              return Container(
                                width: 120,
                                margin: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(Dimensions.radiusDefault),
                                            topRight: Radius.circular(Dimensions.radiusDefault),
                                          ),
                                          child: CustomImage(
                                            image: widget.item.imagePath,
                                            height: 100,
                                            width: 120,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: Icon(
                                            Icons.favorite_border,
                                            size: 18,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                      child: Text(
                                        'Similar Item ${index + 1}',
                                        style: robotoMedium.copyWith(
                                          fontSize: Dimensions.fontSizeExtraSmall,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 100), // Space for bottom bar
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom persistent bar
          Container(
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          selectedUnit['size'],
                          style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Flexible(
                              child: Text(
                                '₹${selectedUnit['price'].toStringAsFixed(0)}',
                                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (selectedUnit['discount'] > 0) ...[
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  'MRP ₹${selectedUnit['originalPrice'].toStringAsFixed(0)}',
                                  style: robotoRegular.copyWith(
                                    fontSize: Dimensions.fontSizeSmall,
                                    color: Colors.grey,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                            const SizedBox(width: 4),
                            if (selectedUnit['discount'] > 0)
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade50,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                  child: Text(
                                    '${selectedUnit['discount']}% OFF',
                                    style: robotoMedium.copyWith(
                                      fontSize: Dimensions.fontSizeExtraSmall,
                                      color: Colors.blue,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        Text(
                          'Inclusive of all taxes',
                          style: robotoRegular.copyWith(
                            fontSize: Dimensions.fontSizeExtraSmall,
                            color: Theme.of(context).disabledColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Dimensions.paddingSizeDefault),
                  ElevatedButton(
                    onPressed: () {
                      controller.placeDemoOrder(widget.item);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: Dimensions.paddingSizeLarge,
                        vertical: Dimensions.paddingSizeDefault,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      ),
                    ),
                    child: Text(
                      'Add to cart',
                      style: robotoBold.copyWith(
                        fontSize: Dimensions.fontSizeDefault,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

