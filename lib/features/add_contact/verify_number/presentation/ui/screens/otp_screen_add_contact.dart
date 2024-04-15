import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/login/otp_text_field_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../../core/extensions/context_extensions.dart";
import "../../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../bloc/verify_otp_bloc.dart";

class OtpScreenAddContact extends StatelessWidget {
  OtpScreenAddContact({super.key, required this.mobileNumber});
  final String mobileNumber;
  FocusNode pinFocusNode = FocusNode();
  TextEditingController pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerifyOtpBloc()..add(OnOtpStartTimer()),
      child: Scaffold(
          key: const ValueKey("k_add_contact_scaffold"),
          appBar: AppBarFullScreenWidget(
            titleWidget: Text(
              "Contact No. Authentication",
              style: AppFonts.georamaMedium16,
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
            leadingIcon: IconButton(
              key: ValueKey("k_back_button"),
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: Colors.black,
                semanticLabel: "backButton",
              ),
              onPressed: () {
                if (collectionGlobalNavigatorKey.currentState!.canPop()) {
                  collectionGlobalNavigatorKey.currentState?.pop();
                }
              },
            ),
            trailingIcons: <Widget>[
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [
                    context.collectionCommonLocalization.raiseATicketText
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
          ),
          body: BlocConsumer<VerifyOtpBloc, VerifyOtpDataState>(
              listener: (buildContext, state) {
            var toastMessage = state.toastMessage;
            if (toastMessage != null) {
              context.showSnackBarView(
                  getToastMessage(message: toastMessage, context: context));
            }
            if (state.alert == VerifyOtpAlert.maxOTPattempt) {
              UserRestrictionsDialogHelper.showPopupForOTPScreen(
                  buildContext: context,
                  title: "OTP Timeout",
                  subTitle:
                      "You have exhausted all $kOTPResendMaxLimit attempts. Please try again after sometime.",
                  isDismissBackScreen: true);
            } else if (state.alert == VerifyOtpAlert.OTPExpired) {
              UserRestrictionsDialogHelper.showPopupForOTPScreen(
                  buildContext: context,
                  title: "OTP Expired",
                  subTitle: "Please try again.",
                  isDismissBackScreen: false);
            } else if (state.alert == VerifyOtpAlert.OTPPrimaryVerified) {
              pinFocusNode.unfocus();
              pinController.clear();
              UserRestrictionsDialogHelper.showPopupForSuccessPrimaryNumber(
                  buildContext: context,
                  title: "Verification successful",
                  subTitle:
                      "OTP sent on customer’s registered mobile no verified successfully , verify the new number to be added.",
                  onVerify: () {
                    context
                        .read<VerifyOtpBloc>()
                        .add(OnResendOtp(mobileNumber));
                  });
            } else if (state.alert == VerifyOtpAlert.OTPPrimaryFailed) {
              UserRestrictionsDialogHelper.showPopupForOTPScreen(
                  buildContext: context,
                  title: "Incorrect OTP",
                  subTitle: "Please try again.",
                  isDismissBackScreen: false);
            }
            else if (state.alert == VerifyOtpAlert.success) {
              UserRestrictionsDialogHelper.showPopupForOTPScreen(
                  buildContext: context,
                  title: "New number added",
                  subTitle: "OTP verification done successfully.",
                  isDismissBackScreen: true);
            }
          }, builder: (context, state) {
            return Stack(children: [
              Container(
                color: AppColors.primaryBackgroundWhite,
                child: Column(children: [
                  Container(
                      margin: EdgeInsets.only(
                        left: Constants.kPadding32,
                        right: Constants.kPadding32,
                        top: Constants.kPadding16,
                        bottom: Constants.kPadding40,
                      ),
                      padding:
                          EdgeInsets.symmetric(vertical: Constants.kPadding12),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Verify Mobile Number",
                              style: AppFonts.georamaSemiBold16,
                            ),
                            SizedBox(height: Constants.kSize20),
                            RichText(
                              text: TextSpan(
                                style: AppFonts.georamaRegular16,
                                children: [
                                  TextSpan(
                                    text: state.isPrimaryOtpVerified ?? false
                                        ? "Please enter One Time Password sent on customer’s newly added mobile number"
                                        : "Please enter One Time Password sent on customer’s registered mobile number",

                                  ),
                                  WidgetSpan(
                                    child: SizedBox(width: Constants.kSize5),
                                  ),
                                  TextSpan(
                                    text:
                                        "XXXXXX${getLastFourDigits(mobileNumber)}",
                                  ),
                                  WidgetSpan(
                                    child: SizedBox(width: Constants.kSize5),
                                  ),
                                  TextSpan(
                                    text: "for verification.",
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: Constants.kSize20),
                            OTPTextFieldWidget(
                              labelText: "Enter OTP",
                              length: 4,
                              isObscure: true,
                              onCompleted: (pin) {
                                pinFocusNode.unfocus();
                                context.read<VerifyOtpBloc>().add(
                                    OnVerifyOtpForPrimaryNo(pin, mobileNumber));
                              },
                              onChanged: (value) {
                              },
                              focusNode: pinFocusNode,
                              autoFocus: true,
                              closeKeyboardWhenCompleted: false,
                              controller: pinController,
                            ),
                            Visibility(
                              visible: state.isOtpResend ?? false,
                              child: Padding(
                                padding: EdgeInsets.only(
                                    top: Constants.kSize20,
                                    right: Constants.kSize2),
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: GestureDetector(
                                    onTap: () {
                                      context
                                          .read<VerifyOtpBloc>()
                                          .add(OnResendOtp(mobileNumber));
                                    },
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                              text: "Didn't receive OTP?",
                                              style: AppFonts.georamaRegular16),
                                          WidgetSpan(
                                            child: SizedBox(
                                                width: Constants.kSize8),
                                          ),
                                          TextSpan(
                                              text: "Resend OTP",
                                              style: AppFonts
                                                  .georamaBlueRegular16),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                  top: Constants.kSize15,
                                  right: Constants.kSize2),
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "OTP Expires in ${state.otpExpiryDurationMinute ?? 0}:${state.otpExpiryDurationSecond ?? 0}",
                                  style: AppFonts.georamaRedRegular14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )),
                ]),
              ),
              if (state.isShowLoader == true) ...[CustomLoadingIndicator()]
            ]);
          })),
    );
  }

  String getLastFourDigits(String mobileNumber) {
    if (mobileNumber.length >= 4) {
      return mobileNumber.substring(mobileNumber.length - 4);
    } else {
      return "Invalid mobile number";
    }
  }

  String getToastMessage(
      {required VerifyOtpToastMessage message, required BuildContext context}) {
    switch (message) {
      case VerifyOtpToastMessage.failure:
        return context.collectionCommonLocalization.failureText;
      case VerifyOtpToastMessage.noInternet:
        return context.collectionCommonLocalization.failureText;
    }
  }
}
