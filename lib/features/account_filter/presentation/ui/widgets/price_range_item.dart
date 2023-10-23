import 'package:flutter/material.dart';
import 'package:mfin/core/constants/app_colors.dart';
import 'package:mfin/core/constants/app_strings.dart';
import 'package:mfin/core/styles/app_styles.dart';
import 'package:mfin/feature/filter/domain/entities/mainfiltercategory.dart';
import 'package:mfin/feature/filter/presentation/ui/widgets/price_slider_widget.dart';
import 'package:udaan_collections/uc_fields/uc_text_field.dart';

class PriceRangeWidget extends StatefulWidget {
  final Price? price;
  const PriceRangeWidget(this.price,{Key? key}) : super(key: key);

  @override
  State<PriceRangeWidget> createState() => _PriceRangeWidgetState();
}

class _PriceRangeWidgetState extends State<PriceRangeWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.selectOrInputRange, style: AppStyles.regularTextStyle(fSize: 12.0,fWeight: FontWeight.w200)),
          const SizedBox(height: 14.0,),
          PriceRangeSlider(widget.price),
          const SizedBox(height: 24.0,),
          UCTextField(
            text: AppStrings.inrIconCode,
            hintTextString: AppStrings.hintMinimumValue,
            backgroundColor: AppColors.tertiaryColor,
            inputType: TextInputType.number,
            onChanged: (minValue){
              final str = minValue.replaceAll(AppStrings.inrIconCode, ''); // .replaceAll('₹ ', '');
              if (str.trim().isNotEmpty) {
                widget.price?.minPriceValue = double.parse(str);
              }
            },
          ),
          const SizedBox(height: 24.0,),
          UCTextField(
            text: AppStrings.inrIconCode,
            hintTextString: AppStrings.hintMaxValue,
            backgroundColor: AppColors.tertiaryColor,
            inputType: TextInputType.number,
            onChanged: (maxValue){
              final str = maxValue.replaceAll(AppStrings.inrIconCode, ''); // .replaceAll('₹ ', '');
              if (str.trim().isNotEmpty) {
                widget.price?.maxPriceValue = double.parse(str);
              }
            } ,
          ),
          const SizedBox(height: 24.0,),
         // Text('12 cases found', style: AppTextStyles.regularTextStyle(fSize: 12.0,fWeight: FontWeight.w200)),
        ],
      ),
    );
  }
}
