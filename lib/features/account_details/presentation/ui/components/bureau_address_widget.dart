import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";

class BureauAddressWidget extends StatelessWidget {
  final List<ContactAddressEntity>? addressEntity;
  const BureauAddressWidget({Key? key, this.addressEntity}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding16),
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: addressEntity?.length ?? 0,
          itemBuilder: (BuildContext context, int index) {
            return Column(
              children: [
                ListTile(
                  title: Text(
                    "Address ${index + 1}",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  subtitle: Text(
                    "${addressEntity?[index].address()}",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                Divider(
                  thickness: 1,
                  color: AppColors.primaryLightGrey1,
                )
              ],
            );
          }),
    );
  }
}
