import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_strings.dart';

class NoDataFoundWidget extends StatelessWidget {
  const NoDataFoundWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(kNoDataFound),
    );
  }
}
