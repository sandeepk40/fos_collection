import "dart:io";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/constants/app_constants.dart";
import '../bloc/attachments_bloc.dart';

class TransparentImageViewWidget extends StatelessWidget {
  const TransparentImageViewWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttachmentsBloc, AttachmentsDataState>(
      listener: (context, state) {},
      builder: (context, state) {
        PaintingBinding.instance.imageCache.clear();
        return Padding(
          padding: const EdgeInsets.only(
            left: Constants.kSize20,
            right: Constants.kSize20,
          ),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: Constants.kSize40),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          state.filename ?? "",
                          style: AppFonts.georamaSemiBold16.copyWith(
                              color: context.getColor(AppColor.primary_white)),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          FOSIcons.close,
                          size: Constants.kSize24,
                          color: context.getColor(AppColor.primary_white),
                          semanticLabel: "close_button",
                        ),
                        onPressed: () {
                          collectionGlobalNavigatorKey.currentState?.pop();
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(Constants.kSize4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: Constants.kSize10,
                          ),
                        ],
                      ),
                      width: double.infinity,
                      child: state.filePath != null
                          ? Image.file(
                              File(state.filePath ?? ""),
                              fit: BoxFit.cover,
                              key: UniqueKey(),
                            )
                          : IgnorePointer(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
