import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class DepositionScreenCardWidget extends StatelessWidget {
  const DepositionScreenCardWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Constants.kSize10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.13),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Card(
        color: context.getColor(AppColor.primary_white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Constants.kSize10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Constants.kSize16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Receipt no. 1004260261",
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.w600, color: AppColors.primaryBlack),
              ),
              Padding(
                padding: const EdgeInsets.only(top: Constants.kSize2),
                child: Text("HPA: 6564049",
                    style: Theme.of(context).textTheme.bodySmall),
              ),
              Divider(thickness: 1, color: AppColors.primaryLightGrey1),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Receipt amount",
                            style: Theme.of(context).textTheme.bodySmall),
                        Padding(
                          padding: const EdgeInsets.only(top: Constants.kSize2),
                          child: Text(
                            "₹10,0000",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryBlack),
                          ),
                        ),
                        SizedBox(
                          height: Constants.kPadding16,
                        ),
                        Text("Customer name",
                            style: Theme.of(context).textTheme.bodySmall),
                        Padding(
                          padding: const EdgeInsets.only(top: Constants.kSize2),
                          child: Text(
                            "Vaibhav Dubey",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryBlack),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Receipt date",
                            style: Theme.of(context).textTheme.bodySmall),
                        Padding(
                          padding: const EdgeInsets.only(top: Constants.kSize2),
                          child: Text(
                            "19 Jun 2023",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryBlack),
                          ),
                        ),
                        SizedBox(
                          height: Constants.kPadding16,
                        ),
                        Text("Branch",
                            style: Theme.of(context).textTheme.bodySmall),
                        Padding(
                          padding: const EdgeInsets.only(top: Constants.kSize2),
                          child: Text(
                            "JNP",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryBlack),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
