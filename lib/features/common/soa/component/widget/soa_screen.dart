import "dart:convert";
import "dart:typed_data";
import "package:dls/assets/constants.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_inappwebview/flutter_inappwebview.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../bloc/soa_bloc.dart";
import "../bloc/soa_event.dart";
import "../bloc/soa_state.dart";
import "../soa_constants.dart";

class SOAWidget extends StatelessWidget {
  const SOAWidget({super.key, this.contractNo, this.empCode});
  final String? contractNo;
  final String? empCode;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SOABloc, SOADataState>(
      listener: (context, state) {
        if (state.status == SOAStatus.success) {
          //_loadPdf(state.soaModel.image);
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            Expanded(
              child: InAppWebView(
                initialUrlRequest: URLRequest(
                    url: Uri.parse(SOAConstants.kSoaWebConfigURL),
                    method: SOAConstants.kSoaWebRequestMethodType,
                    body: Uint8List.fromList(utf8.encode(
                        "${SOAConstants.kContractNoKey}=${contractNo}&${SOAConstants.kEmpcodeKey}=${empCode}&${SOAConstants.kFromDateKey}=${DateTimeHelper.changeDateFormatRecordPtp(DateTime.now())}"
                        "&${SOAConstants.kAppnNoKey}=${SOAConstants.kAppNoValue}&${SOAConstants.kSignatureKey}=${SOAConstants.kAppSignatureValue}")),
                    headers: {
                      SOAConstants.kSoaWebRequestHeaderKey:
                          SOAConstants.kSoaWebRequestHeaderValue
                    }),
                onWebViewCreated: (controller) {
                  context.read<SOABloc>().add(GetSOADetailsEvent(
                        contractNo: contractNo,
                        empCode: empCode,
                        date: DateTimeHelper.changeDateFormatRecordPtp(
                            DateTime.now()),
                      ));
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                  right: Constants.kPadding20,
                  bottom: Constants.kPadding20),
              child: FilledButtonWidget(
                onButtonPress: () {
                  //widget.submitButtonTapped!();
                },
                title: kSubmit,
              ),
            ),
          ],
        );
      },
    );
  }
}
