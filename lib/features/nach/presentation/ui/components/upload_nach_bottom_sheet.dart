

import "package:dls/assets/constants.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/nach/presentation/bloc/upload_nach_bloc.dart";
import "package:fos_collection/features/nach/presentation/bloc/upload_nach_event.dart";
import "package:fos_collection/features/nach/presentation/bloc/upload_nach_state.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../../helpdesk/presentation/bloc/helpdesk_create_ticket_bloc.dart";


class UploadNachBottomSheet extends StatelessWidget {
  const UploadNachBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UploadNachBloc()
        ..add(UploadNachInitialEvent()),
      child: UploadNachBottomSheetView(
      ),
    );
  }

}

class UploadNachBottomSheetView extends StatelessWidget {
  UploadNachBottomSheetView(
      {super.key,});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UploadNachBloc, UploadNachState>(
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
        return Container(
          padding: EdgeInsets.all(Constants.kPadding16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.allocatedAccountLocalization.uploadNachForm,
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  verticalSpace16,
                  ImageCaptureWidget(
                    //isImageMandatory: true,
                    //leadingTitleWidget: Text('date'),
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
                          .read<UploadNachBloc>()
                          .add(UploadNachUploadNachEvent(imageList));

                    },

                    onImageDownload: (){

                    },
                    onImageDeleted: (imageList) {

                      context
                          .read<UploadNachBloc>()
                          .add(UploadNachDeleteNachEvent());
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
                    isImageMandatory: true,
                    title: context.allocatedAccountLocalization
                        .bankStatementCancelledCheque,
                    //context.dispositionAndDepositionLocalization.nachForm,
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
                          .read<UploadNachBloc>()
                          .add(UploadNachUploadBankStatementEvent(imageList));

                    },
                    isMultipleImageRequired:false,
                    onImageDownload: (){

                    },
                    onImageDeleted: (imageList) {

                      context
                          .read<UploadNachBloc>()
                          .add(UploadNachDeleteBankStatementEvent());
                    },
                    imageList: snapshot.selectedBankStatementFile,
                  ),
                  verticalSpace16,

                ],
              ),

              Padding(
                padding: const EdgeInsets.only(
                    top: Constants.kPadding20,
                    right: Constants.kPadding12,
                    bottom: Constants.kPadding12),
                child: FilledButtonWidget(
                  title: 'Submit',
                  width: Constants.kSize128,
                  onButtonPress: () {


                    /*showDialog(context: context, builder: (context){
                        return BankAccountWidget();
                      });*/
                  },
                ),
              ),
            ],
          ),
        );
      }
    );

  }

  Widget get verticalSpace16 => const SizedBox(
    height: 16,
  );
}
