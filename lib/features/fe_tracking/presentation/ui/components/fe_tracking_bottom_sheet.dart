
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class FETrackingBottomSheet extends StatelessWidget {

  bool isSwipeUp;

  FETrackingBottomSheet({super.key,this.isSwipeUp = false});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return AnimatedPositioned(
      curve: Curves.decelerate,
      duration: const Duration(milliseconds: 400),
      top: !isSwipeUp
          ? size.height *0.6
          : size.height * 0.8,
      child: GestureDetector(
        onPanEnd: (details) {
          final isSwipeUp = details.velocity.pixelsPerSecond.dy >
              -100;
         /* context
              .read<SRPBloc>()
              .add(OnSRPBottomSheetSwipeEvent(isSwipeUp: isSwipeUp));*/
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              width: size.width,
              decoration: BoxDecoration(
                  color: context.getColor(AppColor.primary_white),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Constants.kSize20),
                      topRight: Radius.circular(Constants.kSize20))),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: Constants.kSize12,
                        horizontal: Constants.kSize80),
                    child: Container(
                      width: Constants.kSize88,
                      height: Constants.kSize4,
                      color: context.getColor(AppColor.primary_light_grey1),
                    ),
                  ),
                  if (!isSwipeUp)
                    Row(
                      children: [

                      ],
                    )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
