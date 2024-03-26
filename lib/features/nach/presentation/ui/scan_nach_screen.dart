import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/components/contact_list_bottom_sheet.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "package:fos_collection/features/nach/presentation/bloc/scan_natch_bloc.dart";
import "package:fos_collection/features/nach/presentation/ui/components/upload_nach_bottom_sheet.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../helpdesk/presentation/bloc/helpdesk_create_ticket_bloc.dart";
import "../../../nach/presentation/bloc/select_bank_account_state.dart";
import "package:flutter/material.dart";

import "components/bank_account_widget.dart";
import "components/penny_drop_dialog_widget.dart";

class ScanNatchScreen extends StatelessWidget {
  const ScanNatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ScanNatchBloc()
      ..add(ScanNatchInitialEvent()),
      child: ScanNatchView(
      ),
    );
  }

}

class ScanNatchView extends StatelessWidget {
  const ScanNatchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ScanNatchBloc, ScanNatchState>(
        listener: (context, state) {
          /*switch (state.status) {
            case ScanNatchStatus.failure:
              CommonUtils.showSnackBar(state.errorMessage, context);
              break;
            default:
              break;
          }*/
        },
      builder: (context, snapshot) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: context.getColor(AppColor.primary_background_white),
          appBar: AppBarFullScreenWidget(
            titleWidget: Text(
              context.allocatedAccountLocalization.scanNach,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
            trailingIcons: <Widget>[
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [
                    context.allocatedAccountLocalization.download
                  ],
                  onItemSelected: (onItemSelected) {
                    switch (onItemSelected) {
                      case 0:
                        {

                        }
                    }
                  }),
            ],
            leadingIcon: IconButton(
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel:
                context.collectionCommonLocalization.backButtonLabelText,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(Constants.kPadding18),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.allocatedAccountLocalization.uploadNachForm,
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        verticalSpace16,
                        ImageCaptureWidget(
                          isImageMandatory: true,
                          title: context.allocatedAccountLocalization.nachForm,
                          toolTiptext: context.dispositionAndDepositionLocalization
                              .acceptableTooltipText,
                          subTitle: context.collectionCommonLocalization
                              .captureAdditionalImagesText,
                          onCaptureSuccess: (imageList) {
                            for (var element in imageList) {
                              if (element.mimeType == kVideoMime ||
                                  element.mimeType == kTextMime) {
                                imageList.remove(element);
                                context.showSnackBarView(kUnsupportedFormat);
                              }
                            }
                            context
                                .read<ScanNatchBloc>()
                                .add(ScanNatchUploadNachEvent(imageList));
                          },
                          onImageDeleted: (imageList) {
                            context
                                .read<ScanNatchBloc>()
                                .add(ScanNatchDeleteNachEvent());
                          },
                          isMultipleImageRequired:false,
                          imageList: snapshot.selectedNachFormFile,
                        ),
                        verticalSpace16,
                        Text(
                          context.allocatedAccountLocalization
                              .uploadBankStatementCancelledCheque,
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        verticalSpace16,

                        ImageCaptureWidget(
                          //isImageMandatory: true,
                          title: context.allocatedAccountLocalization
                              .bankStatementCancelledCheque,
                          //context.dispositionAndDepositionLocalization.nachForm,
                          isMultipleImageRequired:false,
                          toolTiptext: context.dispositionAndDepositionLocalization
                              .acceptableTooltipText,
                          subTitle: context.collectionCommonLocalization
                              .captureAdditionalImagesText,
                          onCaptureSuccess: (imageList) {
                            for (var element in imageList) {
                              if (element.mimeType == kVideoMime ||
                                  element.mimeType == kTextMime) {
                                imageList.remove(element);
                                context.showSnackBarView(kUnsupportedFormat);
                              }
                            }
                            context
                                .read<ScanNatchBloc>()
                                .add(ScanNatchUploadBankStatementEvent(imageList));
                          },
                          onImageDeleted: (imageList) {
                            context
                                .read<ScanNatchBloc>()
                                .add(ScanNatchDeleteBankStatementEvent());
                          },

                          imageList: snapshot.selectedBankStatementFile,
                        ),
                        verticalSpace16
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      top: Constants.kPadding20,
                      right: Constants.kPadding12,
                      bottom: Constants.kPadding12),
                  child: FilledButtonWidget(
                    title: context.allocatedAccountLocalization.proceed,
                    width: Constants.kSize128,
                    onButtonPress: (snapshot.selectedNachFormFile.isEmpty||snapshot.selectedBankStatementFile.isEmpty)?null:() {
                      showDialog(
                        useRootNavigator: false,
                        context: context,
                        builder: (BuildContext context) {
                          return PennyDropDialogWidget(
                              image: AppAsset.document_success,
                              title: context.allocatedAccountLocalization
                                  .documentsUploadedSuccessfully,
                              secondaryButtonTitle:
                              context.allocatedAccountLocalization.ok,
                              onSecondaryButtonClick: () {
                                Navigator.pop(context);
                                _showBottomSheet(context);
                              },
                              additionalText: context.allocatedAccountLocalization
                                  .yourScanProcessHasBeenInitiatedUpdatedDays);
                        },
                        barrierDismissible: true,
                      );

                      /*showDialog(context: context, builder: (context){
                        return BankAccountWidget();
                      });*/
                    },
                  ),
                )
              ],
            ),
          ),
        );
      }
    );
  }

  Widget get verticalSpace16 => const SizedBox(
    height: 16,
  );

  void _showBottomSheet(BuildContext buildContext) {
    showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kPadding16),
            topRight: Radius.circular(Constants.kPadding16)),
      ),
      context: buildContext,
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.8,
          child: UploadNachBottomSheet(),
        );
      },
    );
  }
}
