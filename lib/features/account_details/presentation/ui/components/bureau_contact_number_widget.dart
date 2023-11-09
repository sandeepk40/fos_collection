import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";

class BureauContactNumberWidget extends StatelessWidget {
  final List<ContactNumberEntity>? contactNumberEntity;
  const BureauContactNumberWidget({Key? key, this.contactNumberEntity})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding16),
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: contactNumberEntity?.length ?? 0,
          itemBuilder: (BuildContext context, int index) {
            return Column(
              children: [
                ListTile(
                  title: Text(
                    "Contact no.${index + 1}",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  trailing: Text(
                    "${contactNumberEntity?[index].phoneNumber}",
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
