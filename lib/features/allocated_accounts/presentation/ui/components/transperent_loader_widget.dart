import "package:flutter/material.dart";

import "../../../../../core/components/custom_loading_indicator.dart";

class TransparentLoaderWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: Colors.grey.withOpacity(0.5),
      child: const Center(
        child: CustomLoadingIndicator(),
      ),
    );
  }
}
