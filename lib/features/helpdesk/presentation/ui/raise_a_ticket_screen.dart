import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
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

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../disposition/record_ptp/presentation/ui/components/textarea_with_character_count.dart";
import "../ui/component/media_widget.dart";
import "../bloc/helpdesk_create_ticket_bloc.dart";

class RaiseATicketScreen extends StatelessWidget {
  const RaiseATicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HelpDeskBloc()..add(GetInitialValues()),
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
  //TODO - Mathi/Dinesh remove TextEditingController
  late TextEditingController addCommentTextController;

  @override
  void initState() {
    super.initState();
    addCommentTextController = TextEditingController();
  }
  @override
  void dispose() {
    super.dispose();
    addCommentTextController.dispose();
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
          trailingIcons: <Widget>[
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
        body: SingleChildScrollView(
          child: BlocConsumer<HelpDeskBloc, HelpDeskLoadedState>(
            listener: (context, state) {
              if(state is HelpDeskLoadedState){
                if(state.status==HelpDeskCreateTicketStatus.popScreen){
                  Navigator.pop(context);
                }
                if(state.data?.ticketId.isNotEmpty ?? false){
                  _showSuccessPopUp(state.data?.ticketId??"");
                }
              }
            },
            builder: (context, state) {
              if (state is HelpDeskLoadedState && state.status != HelpDeskCreateTicketStatus.loading) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: Container(
                          padding: const EdgeInsets.all(Constants.kSize24),
                          child: Column(
                            children: [
                              DropdownWidget(
                                dropdownItems: state.data?.issueList
                                    .map((element) => element.issueName)
                                    .toList()??[],
                                selectedItem: state.data?.selectedIssue??"",
                                labelText: context.dispositionAndDepositionLocalization.issueType,
                                jsonKey: kEmptyString,
                                isEditable: true,
                                isMandatory: true,
                                onDropDownSelection: (String? selected) {
                                  int index = state.data?.issueList
                                      .map((element) => element.issueName)
                                      .toList()
                                      .indexOf(selected ?? kEmptyString)??-1;
                                  context.read<HelpDeskBloc>().add(
                                      OnSelectedIssue(
                                          selected ?? kEmptyString, index));
                                },
                              ),
                              DropdownWidget(
                                dropdownItems:
                                (state.data?.selectedIssuePosition??-1) >= 0
                                        ? state
                                            .data?.issueList[state
                                                .data?.selectedIssuePosition ?? 0].subIssues??[]
                                        : [],
                                selectedItem: state.data?.selectedSubIssue??"",
                                labelText: context.dispositionAndDepositionLocalization.subIssueType,
                                jsonKey: kEmptyString,
                                isEditable: true,
                                isMandatory: true,
                                onDropDownSelection: (String? selected) {
                                  context.read<HelpDeskBloc>().add(
                                      OnSelectedSubIssue(
                                          selected ?? kEmptyString));
                                },
                              ),
                              TextAreaWithCharacterCountWidget(
                                key: const ValueKey("k_add_comments"),
                                textValue: addCommentTextController.text,
                                maxLines: kAddCommentsMinLength,
                                maxLength: kAddCommentsMaxLength,
                                labelText: kAddComments,
                                isMandatory:
                                    state.data?.selectedSubIssue == kOtherIssue
                                        ? true
                                        : false,
                                onSelected: (selectedValue) {
                                  context
                                      .read<HelpDeskBloc>()
                                      .add(OnCommentUpdated(selectedValue));
                                },
                              ),
                              Divider(
                                height: Constants.kSize10,
                              ),
                              (state.data?.files.isNotEmpty??false)
                                  ? MediaWidget(state.data?.files??[],
                                      onDeleted: (value, files) {
                                      onDeleted(value, files);
                                    })
                                  : SizedBox(),
                              Divider(
                                height: Constants.kSize10,
                              ),
                              (state.data?.files.length??0) < kMaxFileLength
                                  ? ImageCaptureWidget(
                                      isFileUpload: true,
                                      title: context.dispositionAndDepositionLocalization.addAttachmentText,
                                      toolTiptext: context.dispositionAndDepositionLocalization.acceptableTooltipText,
                                      subTitle: context.collectionCommonLocalization.captureAdditionalImagesText,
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
                                            .read<HelpDeskBloc>()
                                            .add(UpdateMediaList(imageList));
                                      },
                                      onImageDeleted: (imageList) {},
                                      imageList: [],
                                    )
                                  : SizedBox(),
                              Divider(
                                height: Constants.kSize10,
                              ),
                              (state.data?.files.length??0) < kMaxFileLength
                                  ? Text(
                                      context.dispositionAndDepositionLocalization.acknowledgmentImageTooltipText,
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
                        child: BlocBuilder<HelpDeskBloc, HelpDeskLoadedState>(
                          builder: (context, state) {
                            bool? isShowSubmit;
                              isShowSubmit = state.data?.isSubmitEnabled;
                            return FilledButtonWidget(
                              key: const ValueKey("k_submit"),
                              onButtonPress: isShowSubmit == true
                                  ? () {
                                      context
                                          .read<HelpDeskBloc>()
                                          .add(OnSubmitEvent());
                                      // _showSuccessPopUp();
                                    }
                                  : null,
                              title: context.collectionCommonLocalization.submitText,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              } else if(state is HelpDeskLoadedState && state.status == HelpDeskCreateTicketStatus.loading){
                return Positioned.fill(
                  child: Container(
                    height: double.infinity,
                    padding: const EdgeInsets.all(Constants.kSize24),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                );
              } else {
                return Positioned.fill(
                  child: Center(
                    child: Text(
                      context.collectionCommonLocalization.failureText,
                      style: TextStyle(
                          color: context.getColor(
                            AppColor.primary_disabled_grey,
                          ),
                          fontSize: Constants.kSize16),
                    ),
                  ),
                );
              }
            },
          ),
        ),
      );
  }

  void onDeleted(int index, List<XFile> files) {
    context.read<HelpDeskBloc>().add(OnMediaItemRemoved(index, files));
  }

  void _showSuccessPopUp(String ticketId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.application_success,
          title: context.dispositionAndDepositionLocalization.yourTicketHasBeenRaisedSuccessfullyText,
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: kTicketId+ticketId,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: Constants.kSize16,
                        color: context.getColor(AppColor.primary_black)),
                  ),
                ],
              )),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            //context.read<HelpDeskBloc>().add(OnSuccessPopDismiss());
            _navigateToPreviousScreen();
            Navigator.pop(context);
          },
        );
      },
      barrierDismissible: false,
    );
  }

  void _navigateToPreviousScreen(){
    Future.delayed(const Duration(milliseconds: 100), () {
      Navigator.pop(context);
    });
  }

}
