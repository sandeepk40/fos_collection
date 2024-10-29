import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../../core/utils/user_session_info.dart";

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
                    getMobileNumber(index: index),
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

  String getMobileNumber({required int index}) {
    if (UserSessionInfo().userInfoEntity.isUserHasLimitedAccess) {
      return CommonUtils.getMaskedNumber(
          contactNumberEntity?[index].phoneNumber ?? "");
    }
    return contactNumberEntity?[index].phoneNumber ?? "";
  }
}
