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
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../../disposition/record_ptp/presentation/ui/components/textarea_with_character_count.dart";
import "../../../../../core/constants/app_colors.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../helpdesk/helpdesk_constants.dart";
import "../../../raise_ticket/presentation/ui/component/media_widget.dart";
import "../bloc/ticket_detail_bloc.dart";
import "components/list_of_document_widget.dart";
import "../ticket_detail_widget_keys.dart";
import "components/ticket_data_widget.dart";
import "ticket_detail_action.dart";

class TicketDetailScreen extends StatelessWidget {
  final String ticketId;
  final TicketDetailActions? ticketDetailActions;
  final bool? isBussiness;

  const TicketDetailScreen({
    super.key,
    this.isBussiness,
    this.ticketDetailActions,
    required this.ticketId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TicketDetailBloc(),
      child: TicketDetailView(
        ticketId: ticketId,
        isBusiness: isBussiness ?? false,
        ticketDetailActions: ticketDetailActions ?? TicketDetailActions(),
      ),
    );
  }
}

class TicketDetailView extends StatefulWidget {
  TicketDetailView(
      {super.key,
      required this.ticketId,
      this.ticketDetailActions,
      this.isBusiness});
  final TicketDetailActions? ticketDetailActions;
  final String ticketId;
  final bool? isBusiness;

  @override
  State<TicketDetailView> createState() => _TicketDetailViewState();
}

class _TicketDetailViewState extends State<TicketDetailView> {
  bool isShowSubmit = false;
  @override
  void initState() {
    context
        .read<TicketDetailBloc>()
        .add(GetUserTicketDetailEvent(ticketId: widget.ticketId));
    super.initState();
  }

  void onDeleted(int index, List<XFile> files) {
    context
        .read<TicketDetailBloc>()
        .add(OnMediaItemRemoved(index: index, fileList: files));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: TicketDetailWidgetKeys.scaffold,
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.collectionCommonLocalization.ticketDetail,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            kebabMenuButton(
                key: GlobalKey(),
                popList: widget.isBusiness == false
                    ? [
                        context.collectionCommonLocalization.raiseATicketText,
                        context
                            .allocatedAccountLocalization.addContactNumberText,
                        context.allocatedAccountLocalization.addAddressText
                      ]
                    : [context.collectionCommonLocalization.raiseATicketText],
                onItemSelected: (onItemSelected) {
                  switch (onItemSelected) {
                    case 0:
                      {
                        widget.ticketDetailActions?.onHelpDeskKebabMenuTap(
                            context,
                            isBusiness: widget.isBusiness ?? false);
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
              return state.additionalData?.isExpanded == true
                  ? FilledButtonWidget(
                      key: TicketDetailWidgetKeys.submitButton,
                      onButtonPress: isShowSubmit == true
                          ? () {
                              context
                                  .read<TicketDetailBloc>()
                                  .add(UpdateTicketEvent());
                            }
                          : null,
                      title: context.collectionCommonLocalization.submitText,
                    )
                  : IgnorePointer();
            },
          ),
        ),
        body: BlocListener<TicketDetailBloc, GetUserTicketDataState>(
          listener: (context, state) {
            if (state.status == TicketDetailStateStatus.updateFail) {
              _showFailurePopup(context);
            }
            if (state.status == TicketDetailStateStatus.updated) {
              _updatedTicketDetailPopup(context, state.showMessage);
            }
          },
          child: BlocBuilder<TicketDetailBloc, GetUserTicketDataState>(
            builder: (context, state) {
              if (state.status == TicketDetailStateStatus.failure ||
                  state.status == TicketDetailStateStatus.noDataFound) {
                return NoDataFoundWidget();
              } else if (state.status == TicketDetailStateStatus.loading ||
                  state.status == TicketDetailStateStatus.initial) {
                return const CustomLoadingIndicator();
              } else if (state.status == TicketDetailStateStatus.success ||
                  state.status == TicketDetailStateStatus.addAdditionalData) {
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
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
                                              "${context.collectionCommonLocalization.ticketId}: ${state.ticketDetailModel?.ticketId}",
                                              style: AppFonts.georamaMedium14
                                                  .copyWith(
                                                      fontSize: Constants
                                                          .kPadding16)),
                                          Text(
                                              state.ticketDetailModel
                                                      ?.createdOn ??
                                                  "",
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
                                      (state.ticketDetailModel?.issueType != ""
                                          ? TicketDetailInfoWidget(
                                              title: context
                                                  .collectionCommonLocalization
                                                  .issueType,
                                              subTitle: state.ticketDetailModel
                                                      ?.issueType ??
                                                  "")
                                          : IgnorePointer()),
                                      (state.ticketDetailModel?.issueSubType !=
                                              ""
                                          ? TicketDetailInfoWidget(
                                              title: context
                                                  .collectionCommonLocalization
                                                  .issueSubType,
                                              subTitle: state.ticketDetailModel
                                                      ?.issueSubType ??
                                                  "")
                                          : IgnorePointer()),
                                      (state.ticketDetailModel
                                                  ?.initialComment !=
                                              ""
                                          ? TicketDetailInfoWidget(
                                              title: context
                                                  .collectionCommonLocalization
                                                  .initialComments,
                                              subTitle: state.ticketDetailModel
                                                      ?.initialComment ??
                                                  "")
                                          : IgnorePointer()),
                                      (state.ticketDetailModel?.finalComment !=
                                              ""
                                          ? TicketDetailInfoWidget(
                                              title: context
                                                  .collectionCommonLocalization
                                                  .latestComment,
                                              subTitle: state.ticketDetailModel
                                                      ?.finalComment ??
                                                  "")
                                          : IgnorePointer()),
                                      (state.ticketDetailModel?.attachments
                                                  ?.isEmpty ==
                                              false
                                          ? Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                    "${context.collectionCommonLocalization.attachments}",
                                                    style: AppFonts
                                                        .georamaSemiBold16
                                                        .copyWith(
                                                            fontSize: Constants
                                                                .kPadding16)),
                                                SizedBox(
                                                  height: Constants.kSize4,
                                                ),
                                                ListOfDocumentWidget(
                                                    ticketdetailList: state
                                                            .ticketDetailModel
                                                            ?.attachments ??
                                                        []),
                                                SizedBox(
                                                  height: Constants.kSize8,
                                                ),
                                              ],
                                            )
                                          : IgnorePointer()),
                                    ],
                                  ),
                                ),
                                (state.ticketDetailModel?.status ==
                                        HelpdeskConstants.kOpen)
                                    ? state.additionalData?.isExpanded == false
                                        ? Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: Constants.kSize14,
                                                vertical: Constants.kSize10),
                                            child: TextButton.icon(
                                              key: TicketDetailWidgetKeys
                                                  .addCommentAndAttachment,
                                              onPressed: () {
                                                context
                                                    .read<TicketDetailBloc>()
                                                    .add(
                                                        ViewCommetDocumentUploadEvent(
                                                            isExpanded: true));
                                              },
                                              style: TextButton.styleFrom(),
                                              icon: Icon(
                                                FOSIcons.plus_icon,
                                                size: Constants.kPadding12,
                                                color: context.getColor(
                                                    AppColor.secondary_blue),
                                              ),
                                              label: Text(
                                                "${context.collectionCommonLocalization.addCommentsAndAttachments}",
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
                                        : Column(
                                            children: [
                                              TextAreaWithCharacterCountWidget(
                                                key: TicketDetailWidgetKeys
                                                    .kaddComments,
                                                maxLines: kAddCommentsMinLength,
                                                maxLength:
                                                    kAddCommentsMaxLength,
                                                textValue: state.additionalData
                                                        ?.comments ??
                                                    "",
                                                labelText: kAddComments,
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
                                                            key: TicketDetailWidgetKeys
                                                                .addMediaWidget,
                                                            state.additionalData
                                                                    ?.files ??
                                                                [],
                                                            onDeleted:
                                                                (value, files) {
                                                            onDeleted(
                                                                value, files);
                                                          })
                                                        : IgnorePointer(),
                                                    (state.additionalData?.files
                                                                    .length ??
                                                                0) <
                                                            kMaxFileLength
                                                        ? ImageCaptureWidget(
                                                            key: TicketDetailWidgetKeys
                                                                .addImageCaptureWidget,
                                                            isFileUpload: true,
                                                            title: context
                                                                .collectionCommonLocalization
                                                                .addAttachmentText,
                                                            toolTiptext: context
                                                                .collectionCommonLocalization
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
                                                        : IgnorePointer(),
                                                    Divider(
                                                      height: Constants.kSize10,
                                                    ),
                                                    (state.additionalData?.files
                                                                    .length ??
                                                                0) <
                                                            kMaxFileLength
                                                        ? Text(
                                                            context
                                                                .collectionCommonLocalization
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
                                                        : IgnorePointer()
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: Constants.kSize20,
                                              ),
                                            ],
                                          )
                                    : SizedBox(
                                        height: Constants.kPadding20,
                                      )
                              ])),
                    ],
                  ),
                );
              } else {
                return Expanded(child: NoDataFoundWidget());
              }
            },
          ),
        ));
  }

  void _updatedTicketDetailPopup(BuildContext context, String? message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          image: AppAsset.document_success,
          title: "$message",
          primaryButtonTitle: context.collectionCommonLocalization.okText,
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
            title: context.collectionCommonLocalization.technicalError,
            primaryButtonTitle: context.collectionCommonLocalization.okText,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
            });
      },
      barrierDismissible: false,
    );
  }
}
