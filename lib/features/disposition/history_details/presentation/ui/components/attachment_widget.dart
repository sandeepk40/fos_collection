import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";

class AttachmentWidget extends StatelessWidget {
  Function(String, String)? onTapAttachment;
  String imageName;
  String imagePath;

  AttachmentWidget(
      {Key? key,
      required this.onTapAttachment,
      required this.imageName,
      required this.imagePath})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: Constants.kSize3),
      child: Row(
        children: [
          Icon(
            FOSIcons.paperclip,
            color: AppColors.primaryGrey,
            size: Constants.kSize15,
          ),
          SizedBox(width: Constants.kSize10),
          GestureDetector(
            onTap: () {
              onTapAttachment?.call(imageName, imagePath);
            },
            child: Text(
              imageName,
              style: AppFonts.georamaRegular12
                  .copyWith(color: AppColors.secondaryBlue),
            ),
          ),
        ],
      ),
    );
  }
}
