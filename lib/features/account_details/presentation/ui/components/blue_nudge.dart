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
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(
            Constants.kBorderRadius10,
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
            padding: const EdgeInsets.fromLTRB(
              Constants.kPadding20,
              Constants.kPadding16,
              Constants.kPadding20,
              Constants.kPadding10,
            ),
            child: Flexible(
              child: Text(
                description ?? '',
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.left,
              ),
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
              : SizedBox(),
        ],
      ),
    );
  }
}
