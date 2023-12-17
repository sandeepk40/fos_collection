import "dart:io";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:dls/colors/app_color.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_pdfview/flutter_pdfview.dart";
import "package:image_picker/image_picker.dart";

import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../account_details/presentation/ui/components/custom_button.dart";
import "../../../record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../record_ptp/presentation/ui/components/textarea_with_character_count.dart";
import "../bloc/helpdesc_bloc.dart";
import "media_widget.dart";

class RaiseATicket extends StatelessWidget {
  const RaiseATicket({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HelpDescBloc(),
      child: RaiseATicketView(),
    );
  }
}

class RaiseATicketView extends StatefulWidget {
  const RaiseATicketView({Key? key}) : super(key: key);

  @override
  State<RaiseATicketView> createState() => RaiseATicketViewState();
}

class RaiseATicketViewState extends State<RaiseATicketView> {
  bool showBackToTopButton = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController addCommentTextController =
        TextEditingController();
    return BlocProvider(
      create: (context) => HelpDescBloc()..add(GetInitialValues()),
      child: Scaffold(
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            kRaiseATicket,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            IconButton(
              icon: Icon(
                FOSIcons.kebab_menu,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: "menuIcon",
              ),
              onPressed: () {},
            ),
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
          child: BlocConsumer<HelpDescBloc, HelpDescState>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state is HelpDescLoadedState) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: Container(
                          padding: const EdgeInsets.all(Constants.kSize24),
                          child: Column(
                            children: [
                              DropdownWidget(
                                dropdownItems: state.data.issueList
                                    .map((element) => element.issueName)
                                    .toList(),
                                selectedItem: state.data.selectedIssue,
                                labelText: "Issue Type",
                                jsonKey: "",
                                isEditable: true,
                                isMandatory: true,
                                onDropDownSelection: (String? selected) {
                                  int index = state.data.issueList
                                      .map((element) => element.issueName)
                                      .toList()
                                      .indexOf(selected ?? "");
                                  context.read<HelpDescBloc>().add(
                                      SetSelectedIssue(selected ?? "", index));
                                },
                              ),
                              DropdownWidget(
                                dropdownItems:
                                    state.data.selectedIssuePosition >= 0
                                        ? state
                                            .data
                                            .issueList[state
                                                .data.selectedIssuePosition]
                                            .subIssues
                                        : [],
                                selectedItem: state.data.selectedSubIssue,
                                labelText: "Sub Issue Type",
                                jsonKey: "",
                                isEditable: true,
                                isMandatory: true,
                                onDropDownSelection: (String? selected) {
                                  context
                                      .read<HelpDescBloc>()
                                      .add(SetSelectedSubIssue(selected ?? ""));
                                },
                              ),
                              TextAreaWithCharacterCountWidget(
                                textEditingController: addCommentTextController,
                                maxLines: kAddCommentsMinLength,
                                maxLength: kAddCommentsMaxLength,
                                labelText: kAddComments,
                                isMandatory:
                                    state.data.selectedSubIssue == otherIssue
                                        ? true
                                        : false,
                                onSelected: (selectedValue) {},
                              ),
                              Divider(
                                height: Constants.kSize10,
                              ),
                           state.data.files.isNotEmpty ? MediaWidget(state.data.files, onDeleted:(value,files){
                             onDeleted(value,files);
                           }) : SizedBox(),
                              Divider(height: Constants.kSize10,),
                              (state.data.files.length < kMaxFileLength) ?
                              ImageCaptureWidget(
                                isFileUpload: true,
                                title: kAddAttachment,
                                toolTiptext: kInsuranceImageToolTip,
                                subTitle: kCaptureAdditionalImages,
                                onCaptureSuccess: (imageList) {
                                  if (kDebugMode) {
                                    print(imageList.length);
                                  }
                                  context
                                      .read<HelpDescBloc>()
                                      .add(SetMediaList(imageList));
                                },
                                onImageDeleted: (imageList) {},
                                imageList: [],
                              ) : SizedBox(),
                              Divider(height: Constants.kSize10,),
                              (state.data.files.length < kMaxFileLength) ?
                              Text(
                                "$kAcceptedFormats $kPdfFormats, $kJPGFormats, $kPNGFormats, $kTiffFormats . Maximum size per image: ${Constants.kSize2} MB",
                                style: TextStyle(
                                    fontSize: Constants.kSize8,
                                    color: context
                                        .getColor(AppColor.dark_error_red)),
                              ): SizedBox()
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          borderColor: kLightGreyColor,
                          label: kSubmit,
                          style: TextStyle(
                              color: context.getColor(AppColor.primary_white)),
                          backgroundColor: MaterialStateColor.resolveWith(
                              (states) =>
                                  context.getColor(AppColor.primary_red)),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is HelpDescInitialState) {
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
                      kFailedText,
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
      ),
    );
  }

  void onDeleted(int index, List<XFile> files){
    context
        .read<HelpDescBloc>()
        .add(RemovedMediaItem(index,files));
  }

  @override
  void dispose() {
    super.dispose();
  }
}
