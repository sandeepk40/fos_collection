import 'package:flutter/material.dart';
import 'package:mfin/core/constants/app_colors.dart';
import 'package:mfin/core/constants/app_sizes.dart';
import 'package:mfin/core/constants/app_strings.dart';
import 'package:mfin/core/styles/app_styles.dart';
import 'package:mfin/feature/filter/domain/entities/mainfiltercategory.dart';

class PriceRangeSlider extends StatefulWidget {
  final Price? price;
 // Price? modifiedPrice;
  const PriceRangeSlider(this.price,{Key? key}) : super(key: key);

  @override
  State<PriceRangeSlider> createState() => _PriceRangeSliderState();
}

class _PriceRangeSliderState extends State<PriceRangeSlider> {
  RangeValues _currentRangeValues = const RangeValues(0.0, 0.0);

  @override
  Widget build(BuildContext context) {
    _currentRangeValues = RangeValues(widget.price?.minPriceValue ?? 0.0, widget.price?.maxPriceValue ?? 10.0);
    var minPriceText = "${AppStrings.min}.\n ${AppStrings.inrIconCode}";
    var maxPriceText = "${AppStrings.max}.\n ${AppStrings.inrIconCode}";
  //  widget.modifiedPrice = widget.price;
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${widget.price?.minPriceRange} - ${AppStrings.inrIconCode}${widget.price?.maxPriceRange}', style: AppStyles.semiBoldTextStyle(fSize: AppSizes.size12)),
          const SizedBox(height: AppSizes.size20,),
          SliderTheme(
            data: _buildSliderTheme(context),
            child: RangeSlider(
              values: _currentRangeValues,
              min: widget.price?.minPriceRange ?? 0.0,
              max: widget.price?.maxPriceRange ?? 100.0,
              onChanged: (RangeValues values) {
                setState(() {
                  widget.price?.minPriceValue = values.start;
                  widget.price?.maxPriceValue = values.end;
                  _currentRangeValues = values;
                });
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 5.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$minPriceText${_currentRangeValues.start.round()}', style: AppStyles.regularTextStyle()),
                Text('$maxPriceText${_currentRangeValues.end.round()}', style: AppStyles.regularTextStyle())
              ],
            ),
          )
        ],
      ),
    );
  }

  SliderThemeData _buildSliderTheme(BuildContext context) {
    return SliderTheme.of(context).copyWith(
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: AppSizes.size12),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: AppSizes.size20),
            thumbColor: AppColors.primaryColor,
            trackHeight: 1.5,
            activeTrackColor: AppColors.primaryColor,
            inactiveTrackColor: AppColors.sliderInActiveTrackColor,
            overlappingShapeStrokeColor: Colors.black54,
            overlayColor: Colors.black12,
          );
  }
}
