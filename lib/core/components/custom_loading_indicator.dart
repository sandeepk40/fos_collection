import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";

class CustomLoadingIndicator extends StatelessWidget {
  const CustomLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white10,
      child: Center(
        child: ImageViewWidget(
          asset: AppAsset.circular_loader,
          height: 60,
          width: 60,
        ),
      ),
    );
  }
}
