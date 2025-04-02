import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:dls/colors/app_color.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "package:localization/localization.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../../disposition/record_ptp/presentation/ui/components/textarea_with_character_count.dart";
import "../ui/component/media_widget.dart";
import "../bloc/helpdesk_create_ticket_bloc.dart";

class RaiseATicketScreen extends StatelessWidget {
  const RaiseATicketScreen({super.key, this.isBusiness});
  final bool? isBusiness;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RaiseTicketHelpDeskBloc()
        ..add(GetInitialValues(isBusiness: isBusiness)),
      child: RaiseATicketScreenView(),
    );
  }
}

class RaiseATicketScreenView extends StatefulWidget {
  const RaiseATicketScreenView({Key? key}) : super(key: key);

  @override
  State<RaiseATicketScreenView> createState() => RaiseATicketScreenViewState();
}

class RaiseATicketScreenViewState extends State<RaiseATicketScreenView> {
  bool showBackToTopButton = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.collectionCommonLocalization.raiseATicketText,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[],
        leadingIcon: IconButton(
          key: const Key("back_button"),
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
      body: SingleChildScrollView(
        child: BlocConsumer<RaiseTicketHelpDeskBloc, HelpDeskLoadedState>(
          listener: (context, state) {
            if (state.status == HelpDeskCreateTicketStatus.popScreen) {
              Navigator.pop(context);
            }
            if (state.alert != null) {
              _showSuccessPopUp(state.alert!);
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(Constants.kPadding16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Card(
                        color: AppColors.primaryWhite,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: Container(
                          padding: const EdgeInsets.all(Constants.kSize24),
                          child: Column(
                            children: [
                              DropdownWidget(
                                dropdownItems: state.data?.issueList
                                        .map((element) => element.issueName)
                                        .toList() ??
                                    [],
                                selectedItem: state.data?.selectedIssue ?? "",
                                labelText: context
                                    .dispositionAndDepositionLocalization
                                    .issueType,
                                jsonKey: kEmptyString,
                                isEditable: true,
                                isMandatory: true,
                                onDropDownSelection: (String? selected) {
                                  int index = state.data?.issueList
                                          .map((element) => element.issueName)
                                          .toList()
                                          .indexOf(selected ?? kEmptyString) ??
                                      -1;
                                  context.read<RaiseTicketHelpDeskBloc>().add(
                                      OnSelectedIssue(
                                          selectedIssue:
                                              selected ?? kEmptyString,
                                          selectedIndex: index));
                                },
                              ),
                              DropdownWidget(
                                dropdownItems: (state
                                                .data?.selectedIssuePosition ??
                                            -1) >=
                                        0
                                    ? state
                                            .data
                                            ?.issueList[state.data
                                                    ?.selectedIssuePosition ??
                                                0]
                                            .subIssues ??
                                        []
                                    : [],
                                selectedItem:
                                    state.data?.selectedSubIssue ?? "",
                                labelText: context
                                    .dispositionAndDepositionLocalization
                                    .subIssueType,
                                jsonKey: kEmptyString,
                                isEditable: true,
                                isMandatory: true,
                                onDropDownSelection: (String? selected) {
                                  context.read<RaiseTicketHelpDeskBloc>().add(
                                      OnSelectedSubIssue(
                                          selectedSubIssue:
                                              selected ?? kEmptyString));
                                },
                              ),
                              TextAreaWithCharacterCountWidget(
                                key: ValueKey(state.isReset == true
                                    ? "k_add_comments_"
                                    : "k_add_comments"),
                                textValue: state.data?.comments ?? "",
                                maxLines: kAddCommentsMinLength,
                                maxLength: kAddCommentsMaxLength,
                                labelText: kAddComments,
                                isMandatory:
                                    state.data?.selectedSubIssue == kOtherIssue
                                        ? true
                                        : false,
                                onSelected: (selectedValue) {
                                  context.read<RaiseTicketHelpDeskBloc>().add(
                                      OnCommentUpdated(
                                          comments: selectedValue));
                                },
                              ),
                              Divider(
                                height: Constants.kSize10,
                              ),
                              (state.data?.files.isNotEmpty ?? false)
                                  ? MediaWidget(state.data?.files ?? [],
                                      onDeleted: (value, files) {
                                      onDeleted(value, files);
                                    })
                                  : SizedBox(),
                              Divider(
                                height: Constants.kSize10,
                              ),
                              (state.data?.files.length ?? 0) < kMaxFileLength
                                  ? ImageCaptureWidget(
                                      isFileUpload: true,
                                      title: context
                                          .dispositionAndDepositionLocalization
                                          .addAttachmentText,
                                      toolTiptext: context
                                          .dispositionAndDepositionLocalization
                                          .acknowledgmentImageTooltipText,
                                      subTitle: context
                                          .collectionCommonLocalization
                                          .captureAdditionalImagesText,
                                      onCaptureSuccess: (imageList) {
                                        for (var element in imageList) {
                                          if (element.mimeType == kVideoMime ||
                                              element.mimeType == kTextMime) {
                                            imageList.remove(element);
                                            context.showSnackBarView(
                                                kUnsupportedFormat);
                                          }
                                        }
                                        context
                                            .read<RaiseTicketHelpDeskBloc>()
                                            .add(UpdateMediaList(
                                                fileList: imageList));
                                      },
                                      onImageDeleted: (imageList) {},
                                      imageList: [],
                                    )
                                  : SizedBox(),
                              Divider(
                                height: Constants.kSize10,
                              ),
                              (state.data?.files.length ?? 0) < kMaxFileLength
                                  ? Text(
                                      context
                                          .dispositionAndDepositionLocalization
                                          .acknowledgmentImageTooltipText,
                                      style: TextStyle(
                                          fontSize: Constants.kSize8,
                                          color: context.getColor(
                                              AppColor.dark_error_red)),
                                    )
                                  : SizedBox()
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: Constants.kPadding20,
                            right: Constants.kPadding20,
                            bottom: Constants.kPadding20),
                        child: BlocBuilder<RaiseTicketHelpDeskBloc,
                            HelpDeskLoadedState>(
                          builder: (context, state) {
                            bool? isShowSubmit;
                            isShowSubmit = state.data?.isSubmitEnabled;
                            return FilledButtonWidget(
                              key: const ValueKey("k_submit"),
                              onButtonPress: isShowSubmit == true
                                  ? () {
                                      context
                                          .read<RaiseTicketHelpDeskBloc>()
                                          .add(OnSubmitEvent());
                                      // _showSuccessPopUp();
                                    }
                                  : null,
                              title: context
                                  .collectionCommonLocalization.submitText,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.isShowLoader == true) ...[
                  Positioned.fill(
                    child: Container(
                      key: ValueKey("k_showLoader_ImageViewWidget"),
                      color: Colors.transparent,
                      child: Center(
                        child: CustomLoadingIndicator(),
                      ),
                    ),
                  )
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  void onDeleted(int index, List<XFile> files) {
    context
        .read<RaiseTicketHelpDeskBloc>()
        .add(OnMediaItemRemoved(index: index, fileList: files));
  }

  void _showSuccessPopUp(RecordPtpAlert alert) {
    showDialog(
      context: context,
      builder: (BuildContext buildContext) {
        return DialogBoxWidget(
          image: alert.image,
          title: alert.title,
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: alert.description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: Constants.kSize16,
                        color: context.getColor(AppColor.primary_black)),
                  ),
                ],
              )),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.pop(buildContext);
            context.read<RaiseTicketHelpDeskBloc>().add(ResetDataEvent());
          },
        );
      },
      barrierDismissible: false,
    );
  }
}
