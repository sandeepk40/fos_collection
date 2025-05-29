import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/login/otp_text_field_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/context_extensions.dart";
import "../../../../../../core/utils/add_contact_dialog_helper.dart";
import "../../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../bloc/verify_otp_bloc.dart";

class OtpForAddContactScreen extends StatelessWidget {
  OtpForAddContactScreen({
    super.key,
    required this.mobileNumber,
    required this.hpaNumber,
    required this.contactNumberEntity,
    required this.primaryAddressEntity,
    required this.primaryMobileNumber,
    required this.verify,
    required this.isUnverified,
    this.addContactNumberOperations,
  });

  final String mobileNumber;
  final String hpaNumber;
  final String primaryMobileNumber;
  final AddressEntity? primaryAddressEntity;
  final List<ContactNumberEntity>? contactNumberEntity;
  final bool verify;
  final bool isUnverified;
  final AddContactNumberOperations? addContactNumberOperations;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerifyOtpBloc()..add(OnOtpStartTimer(addContactNumberOperations: addContactNumberOperations)),
      child: OtpForAddContactScreenView(
        contactNumberEntity: contactNumberEntity,
        primaryAddressEntity: primaryAddressEntity,
        hpaNumber: hpaNumber,
        mobileNumber: mobileNumber,
        primaryMobileNumber: primaryMobileNumber,
        isUnverified: isUnverified,
        verify: verify,
        addContactNumberOperations: addContactNumberOperations,
      ),
    );
  }
}

class OtpForAddContactScreenView extends StatefulWidget {
  OtpForAddContactScreenView({
    super.key,
    required this.mobileNumber,
    required this.contactNumberEntity,
    required this.hpaNumber,
    required this.primaryAddressEntity,
    required this.primaryMobileNumber,
    required this.verify,
    required this.isUnverified,
    this.addContactNumberOperations,
  });

  final String mobileNumber;
  final String hpaNumber;
  final AddressEntity? primaryAddressEntity;
  final String primaryMobileNumber;
  final List<ContactNumberEntity>? contactNumberEntity;
  final bool verify;
  final bool isUnverified;
  final AddContactNumberOperations? addContactNumberOperations;
  @override
  State<OtpForAddContactScreenView> createState() =>
      _OtpForAddContactScreenViewState();
}

class _OtpForAddContactScreenViewState
    extends State<OtpForAddContactScreenView> {
  final FocusNode pinFocusNode = FocusNode();

  late TextEditingController pinController;

  @override
  void initState() {
    super.initState();
    pinController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    pinController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: AddContactOtpWidgetKeys.scaffold,
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.collectionCommonLocalization.contactAuthentication,
            style: AppFonts.georamaMedium16,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          leadingIcon: IconButton(
            key: AddContactOtpWidgetKeys.backButton,
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: Colors.black,
            ),
            onPressed: () {
              collectionGlobalNavigatorKey.currentState?.pop();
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
                            ?.push(MaterialPageRoute(
                              settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
                              builder: (context) {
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
            AddContactDialogHelper.showPopupForOTPScreen(
                buildContext: context,
                isCloseButtonVisible: true,
                onCloseClick: () {
                  collectionGlobalNavigatorKey.currentState?.pop();
                },
                title: context.collectionCommonLocalization.otpTimeout,
                subTitle: context.collectionCommonLocalization
                    .otpTimeoutMessage(kOTPResendMaxLimit),
                onClickOk: () {
                  collectionGlobalNavigatorKey.currentState?.pop();
                },
                isDismissBackScreen: true);
          } else if (state.alert == VerifyOtpAlert.otpExpired) {
            AddContactDialogHelper.showPopupForOTPScreen(
                buildContext: context,
                isCloseButtonVisible: true,
                title: context.collectionCommonLocalization.otpExpired,
                subTitle: context.collectionCommonLocalization.tryAgain,
                isDismissBackScreen: false);
          } else if (state.alert == VerifyOtpAlert.otpPrimaryVerified) {
            pinFocusNode.unfocus();
            pinController.clear();
            AddContactDialogHelper.showPopupForSuccessPrimaryNumber(
                buildContext: context,
                isCloseButtonVisible: true,
                onCloseClick: () {
                  context.read<VerifyOtpBloc>().add(
                      AlternateNumberOtpGenerateEvent(widget.mobileNumber));
                },
                title:
                    context.collectionCommonLocalization.verificationSuccessful,
                subTitle: context.collectionCommonLocalization.otpSent,
                onVerify: () {
                  context.read<VerifyOtpBloc>().add(
                      AlternateNumberOtpGenerateEvent(widget.mobileNumber));
                });
          } else if (state.alert == VerifyOtpAlert.otpPrimaryFailed) {
            AddContactDialogHelper.showPopupForOTPScreen(
                buildContext: context,
                isCloseButtonVisible: true,
                title: context.collectionCommonLocalization.incorrectOTP,
                subTitle: context.collectionCommonLocalization.tryAgain,
                isDismissBackScreen: false);
          } else if (state.alert == VerifyOtpAlert.success) {
            AddContactDialogHelper.showPopupForOTPScreen(
                buildContext: context,
                isCloseButtonVisible: true,
                onCloseClick: () {
                  collectionGlobalNavigatorKey.currentState?.pop(true);
                },
                title: context.collectionCommonLocalization.newNumberAdded,
                subTitle: context.collectionCommonLocalization.otpSuccess,
                onClickOk: () {
                  collectionGlobalNavigatorKey.currentState?.pop(true);
                },
                isDismissBackScreen: true);
          }
        }, builder: (context, state) {
          return Container(
            color: context.getColor(AppColor.primary_background_white),
            child: Stack(children: [
              Column(children: [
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
                            context.collectionCommonLocalization.verifyNumber,
                            style: AppFonts.georamaSemiBold16,
                          ),
                          SizedBox(height: Constants.kSize20),
                          RichText(
                            text: TextSpan(
                              style: AppFonts.georamaRegular16,
                              children: [
                                TextSpan(
                                  text: state.isPrimaryOtpVerified ?? false
                                      ? context.collectionCommonLocalization
                                          .passwordNewlyNumber
                                      : context.collectionCommonLocalization
                                          .passwordRegisteredNumber,
                                ),
                                WidgetSpan(
                                  child: SizedBox(width: Constants.kSize5),
                                ),
                                TextSpan(
                                  text: state.isPrimaryOtpVerified ?? false
                                      ? "${context.collectionCommonLocalization.maskedPlaceHolder}${getLastFourDigits(widget.mobileNumber, context.collectionCommonLocalization.invalidNumber)}"
                                      : "${context.collectionCommonLocalization.maskedPlaceHolder}${getLastFourDigits(widget.primaryMobileNumber, context.collectionCommonLocalization.invalidNumber)}",
                                ),
                                WidgetSpan(
                                  child: SizedBox(width: Constants.kSize5),
                                ),
                                TextSpan(
                                  text: context.collectionCommonLocalization
                                      .forVerification,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: Constants.kSize20),
                          OTPTextFieldWidget(
                            labelText:
                                context.collectionCommonLocalization.enterOtp,
                            length: 4,
                            isObscure: true,
                            onCompleted: (pin) {
                              pinFocusNode.unfocus();
                              context.read<VerifyOtpBloc>().add(
                                    OnVerifyOtpForPrimaryNo(
                                      pin: pin,
                                      mobileNumber:
                                          state.isPrimaryOtpVerified ?? false
                                              ? widget.mobileNumber
                                              : widget.primaryMobileNumber,
                                      hpaNumber: widget.hpaNumber,
                                      primaryAddressEntity:
                                          widget.primaryAddressEntity,
                                      contactNumberEntity:
                                          widget.contactNumberEntity ?? [],
                                      isUnverified: widget.isUnverified,
                                      verify: widget.verify,
                                    ),
                                  );
                            },
                            onChanged: (value) {},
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
                                    context.read<VerifyOtpBloc>().add(
                                        OnResendOtp(
                                            state.isPrimaryOtpVerified ?? false
                                                ? widget.mobileNumber
                                                : widget.primaryMobileNumber));
                                  },
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                            text: context
                                                .collectionCommonLocalization
                                                .otpNotReceived,
                                            style: AppFonts.georamaRegular16),
                                        WidgetSpan(
                                          child:
                                              SizedBox(width: Constants.kSize8),
                                        ),
                                        TextSpan(
                                            text: context
                                                .collectionCommonLocalization
                                                .resendOtp,
                                            style: AppFonts.georamaRegular14
                                                .copyWith(
                                                    color: AppColors
                                                        .secondaryBlue)),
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
                                "${context.collectionCommonLocalization.otpExpire} ${(state.otpExpiryDurationMinute ?? 0).toString().padLeft(2, '0')}:${(state.otpExpiryDurationSecond ?? 0).toString().padLeft(2, '0')}",
                                style: AppFonts.georamaRegular14
                                    .copyWith(color: AppColors.primaryRed),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
              ]),
              if ((state.isShowLoader ?? false) == true) ...[
                CustomLoadingIndicator()
              ]
            ]),
          );
        }));
  }

  String getLastFourDigits(String mobileNumber, String inValidNumber) {
    if (mobileNumber.length >= 4) {
      return mobileNumber.substring(mobileNumber.length - 4);
    } else {
      return inValidNumber;
    }
  }

  String getToastMessage(
      {required VerifyOtpToastMessage message, required BuildContext context}) {
    switch (message) {
      case VerifyOtpToastMessage.failure:
        return context.collectionCommonLocalization.failureText;
      case VerifyOtpToastMessage.noInternet:
        return context.collectionCommonLocalization.noInternetConnectionMessage;
    }
  }
}
