import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/constants/app_constants.dart';
import 'package:intl/intl.dart';
import 'package:localization/localization.dart';
import 'package:storage/storage_manager.dart';

class OfflineWidget extends StatelessWidget {
  const OfflineWidget({super.key, required this.localStorage});

  final Storage localStorage;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kOfflineCardBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: Constants.kSize20, vertical: Constants.kSize16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Currently you re in an Offline Mode.',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 5.0),
            FutureBuilder<String>(
              future: getLastSyncDate(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return SizedBox();
                } else if (snapshot.hasError) {
                  return SizedBox();
                } else {
                  return Text(
                    '${getTranslated(context, 'last_sync')} ${snapshot.requireData}',
                    style: Theme.of(context).textTheme.labelMedium,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<String> getLastSyncDate() async {
    DateTime? lastSyncDate =
        await localStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate);
    return lastSyncDate != null
        ? DateFormat('dd MMM yyyy').format(lastSyncDate)
        : '';
  }
}
