import 'package:dls/assets/constants.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:flutter/material.dart';

class BlueNudge extends StatelessWidget {
  const BlueNudge({
    super.key,
    this.description = '',
    this.linkText = '',
    this.onTap,
  });

  final String? description;
  final String? linkText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        border: Border.all(
            color: context.getColor(
          AppColor.primary_light_grey1,
        )),
        borderRadius: const BorderRadius.all(
          Radius.circular(
            Constants.kBorderRadius4,
          ),
        ),
        color: context.getColor(
          AppColor.secondary_light_blue2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(
              Constants.kPadding12,
            ),
            child: Text(
              description ?? '',
              style: theme.textTheme.labelMedium?.copyWith(
                color: context.getColor(AppColor.primary_shadow_black),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          (linkText != null && linkText!.isNotEmpty)
              ? Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: Constants.kPadding10,
                      right: Constants.kPadding20,
                    ),
                    child: InkWell(
                      onTap: onTap,
                      child: Text(
                        linkText!,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: context.getColor(
                            AppColor.secondary_blue,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
