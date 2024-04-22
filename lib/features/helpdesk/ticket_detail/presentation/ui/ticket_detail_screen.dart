import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../common/attachments_viewer/attachment_view_screen.dart";
import "../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../../disposition/history_details/presentation/ui/components/attachment_widget.dart";
import "../../../../disposition/record_ptp/presentation/ui/components/textarea_with_character_count.dart";
import "package:localization/localization.dart";
import "../../../../../core/constants/app_colors.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../raise_ticket/presentation/ui/component/media_widget.dart";
import "../../../raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../data/model/ticket_detail_response_model.dart";
import "../bloc/ticket_detail_bloc.dart";

class TicketDetailScreen extends StatelessWidget {
  final String ticketId;
  const TicketDetailScreen({super.key, required this.ticketId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TicketDetailBloc(),
      child: TicketDetailView(ticketId: ticketId),
    );
  }
}

class TicketDetailView extends StatefulWidget {
  TicketDetailView({super.key, required this.ticketId});
  TextEditingController addCommentsController = TextEditingController();
  final String ticketId;

  @override
  State<TicketDetailView> createState() => _TicketDetailViewState();
}

class _TicketDetailViewState extends State<TicketDetailView> {
  bool? isShowSubmit = true;
  bool _showAddAdditionWidget = true;
  @override
  void initState() {
    context
        .read<TicketDetailBloc>()
        .add(GetUserTicketDetailEvent(ticketId: widget.ticketId));
    super.initState();
  }

  void showAddAdditonDataWidget() {
    setState(() {
      _showAddAdditionWidget = !_showAddAdditionWidget;
    });
  }

  void onDeleted(int index, List<XFile> files) {
    context
        .read<TicketDetailBloc>()
        .add(OnMediaItemRemoved(index: index, fileList: files));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            "Ticket Detail",
            // context.helpDeskLocalizationsEn.ticketDetail,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            kebabMenuButton(
                key: GlobalKey(),
                popList: [
                  context.collectionCommonLocalization.raiseATicketText,
                  context.allocatedAccountLocalization.addContactNumberText,
                  context.allocatedAccountLocalization.addAddressText
                ],
                onItemSelected: (onItemSelected) {
                  switch (onItemSelected) {
                    case 0:
                      {
                        collectionGlobalNavigatorKey.currentState
                            ?.push(MaterialPageRoute(builder: (context) {
                          return RaiseATicketScreen();
                        }));
                      }
                  }
                }),
          ],
          leadingIcon: IconButton(
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "backButton",
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(
              left: Constants.kPadding20,
              right: Constants.kPadding20,
              bottom: Constants.kPadding20),
          child: BlocBuilder<TicketDetailBloc, GetUserTicketDataState>(
            builder: (context, state) {
              bool? isShowSubmit = state.additionalData?.isSubmitEnabled;
              return !_showAddAdditionWidget
                  ? FilledButtonWidget(
                      key: const ValueKey("k_submit"),
                      onButtonPress: isShowSubmit == true
                          ? () {
                              context
                                  .read<TicketDetailBloc>()
                                  .add(UpdateTicketEvent());
                            }
                          : null,
                      title: context.collectionCommonLocalization.submitText,
                    )
                  : SizedBox();
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocListener<TicketDetailBloc, GetUserTicketDataState>(
                listener: (context, state) {
                  if (state.status == TicketDetailStateStatus.updateFail) {
                    _showFailurePopup(context);
                  } else if (state.status == TicketDetailStateStatus.updated) {
                    _updatedTicketDetailPopup(context, state.showMessage);
                  }
                },
                child: BlocConsumer<TicketDetailBloc, GetUserTicketDataState>(
                  listener: (context, state) {
                    if (state.status == TicketDetailStateStatus.updateFail) {
                      _showFailurePopup(context);
                    } else if (state.status ==
                        TicketDetailStateStatus.updated) {
                      _updatedTicketDetailPopup(context, state.showMessage);
                    }
                  },
                  builder: (context, state) {
                    if (state.status == TicketDetailStateStatus.failure) {
                      return Expanded(child: NoDataFoundWidget());
                    } else if (state.status ==
                        TicketDetailStateStatus.noDataFound) {
                      return Expanded(child: NoDataFoundWidget());
                    } else if (state.status ==
                            TicketDetailStateStatus.loading ||
                        state.status == TicketDetailStateStatus.initial) {
                      return const CustomLoadingIndicator();
                    } else if (state.status ==
                            TicketDetailStateStatus.success ||
                        state.status ==
                            TicketDetailStateStatus.addAdditionalData) {
                      return Card(
                          shadowColor: context.getColor(
                            AppColor.primary_dark_grey,
                          ),
                          margin: const EdgeInsets.all(Constants.kSize20),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(Constants.kSize10),
                          ),
                          color: context.getColor(AppColor.primary_white),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Constants.kSize18),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: Constants.kSize24,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                              // "${context.helpDeskLocalizationsEn.ticketDetail}: ${widget.ticketId}",
                                              "${"ticket id"}: ${state.ticketDetailModel?.ticketId ?? widget.ticketId}",
                                              style: AppFonts.georamaMedium14
                                                  .copyWith(
                                                      fontSize: Constants
                                                          .kPadding16)),
                                          Text("29 May 2020",
                                              style: AppFonts.georamaRegular12
                                                  .copyWith(
                                                      fontSize: Constants
                                                          .kPadding12)),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: Constants.kSize10),
                                        child: Divider(
                                          thickness: Constants.kSize1,
                                          color: kLightGreyColor,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: Constants.kSize14,
                                            vertical: Constants.kSize6),
                                        decoration: BoxDecoration(
                                            color: context.getColor(
                                              AppColor.primary_light_grey2,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                                Constants.kSize4)),
                                        child: Text(
                                            "${state.ticketDetailModel?.status}",
                                            style: AppFonts.georamaMedium14
                                                .copyWith(
                                                    fontSize:
                                                        Constants.kPadding14)),
                                      ),
                                      SizedBox(
                                        height: Constants.kSize24,
                                      ),
                                      Text(
                                          // "${context.helpDeskLocalizationsEn.issueType}",
                                          "${"Issuetype"}",
                                          style: AppFonts.georamaSemiBold16
                                              .copyWith(
                                                  fontSize:
                                                      Constants.kPadding16)),
                                      SizedBox(
                                        height: Constants.kSize8,
                                      ),
                                      Text(
                                          "${state.ticketDetailModel?.issueType}",
                                          style: AppFonts.georamaRegular14
                                              .copyWith(
                                                  fontSize:
                                                      Constants.kPadding14)),
                                      SizedBox(
                                        height: Constants.kSize20,
                                      ),
                                      Text(
                                          // "${context.helpDeskLocalizationsEn.issueSubType}",
                                          "IssueSubType",
                                          style: AppFonts.georamaSemiBold16
                                              .copyWith(
                                                  fontSize:
                                                      Constants.kPadding16)),
                                      SizedBox(
                                        height: Constants.kSize8,
                                      ),
                                      Text(
                                          "${state.ticketDetailModel?.issueSubType}",
                                          style: AppFonts.georamaRegular14
                                              .copyWith(
                                                  fontSize:
                                                      Constants.kPadding14)),
                                      SizedBox(
                                        height: Constants.kSize20,
                                      ),
                                      Text(
                                          // "${context.helpDeskLocalizationsEn.issueType}",
                                          "${"Initial comments"}",
                                          style: AppFonts.georamaSemiBold16
                                              .copyWith(
                                                  fontSize:
                                                      Constants.kPadding16)),
                                      SizedBox(
                                        height: Constants.kSize8,
                                      ),
                                      Text(
                                          "${state.ticketDetailModel?.intialComment}",
                                          style: AppFonts.georamaRegular14
                                              .copyWith(
                                                  fontSize:
                                                      Constants.kPadding14)),
                                      SizedBox(
                                        height: Constants.kSize20,
                                      ),
                                      Text(
                                          // "${context.helpDeskLocalizationsEn.attachments}",
                                          "${"Attactment"}",
                                          style: AppFonts.georamaSemiBold16
                                              .copyWith(
                                                  fontSize:
                                                      Constants.kPadding16)),
                                      SizedBox(
                                        height: Constants.kSize4,
                                      ),
                                      _getListAttachmentDocumentWidget(state
                                              .ticketDetailModel?.attachments ??
                                          []),
                                      SizedBox(
                                        height: Constants.kSize8,
                                      ),
                                    ],
                                  ),
                                ),
                                (state.ticketDetailModel?.status ==
                                        "Open") //Constant
                                    ? !_showAddAdditionWidget
                                        ? Column(
                                            children: [
                                              TextAreaWithCharacterCountWidget(
                                                key: ValueKey("k_add_comments"),
                                                maxLines: kAddCommentsMinLength,
                                                maxLength:
                                                    kAddCommentsMaxLength,
                                                textValue: state.additionalData
                                                        ?.comments ??
                                                    "",
                                                labelText: kAddComments,
                                                isMandatory: true,
                                                onSelected: (selectedValue) {
                                                  context
                                                      .read<TicketDetailBloc>()
                                                      .add(OnCommentUpdated(
                                                          comments:
                                                              selectedValue));
                                                },
                                              ),
                                              SizedBox(
                                                height: Constants.kSize12,
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical:
                                                            Constants.kPadding6,
                                                        horizontal:
                                                            Constants.kSize18),
                                                child: Column(
                                                  children: [
                                                    (state.additionalData?.files
                                                                .isNotEmpty ??
                                                            false)
                                                        ? MediaWidget(
                                                            state.additionalData
                                                                    ?.files ??
                                                                [],
                                                            onDeleted:
                                                                (value, files) {
                                                            onDeleted(
                                                                value, files);
                                                          })
                                                        : SizedBox(),
                                                    (state.additionalData?.files
                                                                    .length ??
                                                                0) <
                                                            kMaxFileLength
                                                        ? ImageCaptureWidget(
                                                            isFileUpload: true,
                                                            title: context
                                                                .dispositionAndDepositionLocalization
                                                                .addAttachmentText,
                                                            toolTiptext: context
                                                                .dispositionAndDepositionLocalization
                                                                .acceptableTooltipText,
                                                            subTitle: context
                                                                .collectionCommonLocalization
                                                                .captureAdditionalImagesText,
                                                            onCaptureSuccess:
                                                                (imageList) {
                                                              for (var element
                                                                  in imageList) {
                                                                if (element.mimeType ==
                                                                        kVideoMime ||
                                                                    element.mimeType ==
                                                                        kTextMime) {
                                                                  imageList.remove(
                                                                      element);
                                                                  context.showSnackBarView(
                                                                      kUnsupportedFormat);
                                                                }
                                                              }
                                                              context
                                                                  .read<
                                                                      TicketDetailBloc>()
                                                                  .add(UpdateMediaList(
                                                                      fileList:
                                                                          imageList));
                                                            },
                                                            onImageDeleted:
                                                                (imageList) {},
                                                            imageList: [],
                                                          )
                                                        : SizedBox(),
                                                    Divider(
                                                      height: Constants.kSize10,
                                                    ),
                                                    (state.additionalData?.files
                                                                    .length ??
                                                                0) <
                                                            kMaxFileLength
                                                        ? Text(
                                                            context
                                                                .dispositionAndDepositionLocalization
                                                                .acknowledgmentImageTooltipText,
                                                            style: TextStyle(
                                                                fontSize:
                                                                    Constants
                                                                        .kSize8,
                                                                color: context
                                                                    .getColor(
                                                                        AppColor
                                                                            .dark_error_red)),
                                                          )
                                                        : SizedBox()
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: Constants.kSize20,
                                              ),
                                            ],
                                          )
                                        : Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: Constants.kSize14,
                                                vertical: Constants.kSize10),
                                            child: TextButton.icon(
                                              onPressed: () {
                                                showAddAdditonDataWidget();
                                                // context
                                                //     .read<TicketDetailBloc>()
                                                //     .add(
                                                //         ViewCommetDocumentUploadEvent());
                                              },
                                              style: TextButton.styleFrom(),
                                              icon: Icon(
                                                FOSIcons.plus_icon,
                                                size: Constants.kPadding12,
                                                color: context.getColor(
                                                    AppColor.secondary_blue),
                                              ),
                                              label: Text(
                                                "Add Comments/Attachments", //locallization
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: context.getColor(
                                                          AppColor
                                                              .secondary_blue),
                                                    ),
                                              ),
                                            ),
                                          )
                                    : SizedBox(
                                        height: Constants.kPadding20,
                                      )
                              ]));
                    } else {
                      return Expanded(child: NoDataFoundWidget());
                    }
                  },
                ),
              ),
            ],
          ),
        ));
  }

  Widget _getListAttachmentDocumentWidget(List<Attachments> ticketdetailList) {
    return Column(
        children: ticketdetailList
            .map(
              (value) => AttachmentWidget(
                imageName: value.name ?? "",
                imagePath: value.attachmentUrl ?? "",
                onTapAttachment: (imageName, imagePath) {
                  collectionGlobalNavigatorKey.currentState
                      ?.push(MaterialPageRoute(builder: (context) {
                    return AttachmentViewerScreen(
                      fileType: imageName.contains("pdf")
                          ? FileType.pdf
                          : FileType.image,
                      base64Data: imagePath,
                      fileName: imageName,
                    );
                  }));
                },
              ),
            )
            .toList());
  }

  void _updatedTicketDetailPopup(BuildContext context, String? message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          image: AppAsset.document_success,
          title: "$message",
          primaryButtonTitle:
              context.dispositionAndDepositionLocalization.okText,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }

  void _showFailurePopup(BuildContext buildContext) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return DialogBoxWidget(
            image: AppAsset.technical_error,
            title: getTranslated(context, "technical_error"),
            primaryButtonTitle: getTranslated(context, "close"),
            onPrimaryButtonClick: () {
              Navigator.of(context).pop();
            });
      },
      barrierDismissible: false,
    );
  }
}
