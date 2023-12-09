import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../allocated_accounts/domain/entities/allocated_account_entity.dart";
import "../../../allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../domain/entities/payment_hpa_search_entity.dart";
import "../bloc/payment_landing_bloc.dart";

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_record_ptp_mom_scaffold"),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kPayment,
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
            Navigator.of(context).pop();
          },
        ),
        trailingIcons: [
          IconButton(
            icon: Icon(
              FOSIcons.kebab_menu,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "menuIcon",
            ),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        children: [
          SearchWidgetComponent(
            hint: kSelectHpa,
            label: kHpa,
            isOutLinedSearchBox: true,
          ),
          BlocConsumer<PaymentLandingBloc, PaymentDataState>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state.noRecordFound == true) {
                return Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: kNoResultsFoundFor,
                      style: AppFonts.georamaRegular16,
                      children: <InlineSpan>[
                        TextSpan(
                          text: " '${state.searchedHpaNumber}'",
                          style: AppFonts.georamaSemiBold16,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              if (state.paymentHpaSearchEntity != null) {
                return Expanded(
                    child: AllocatedAccountCard(
                  accountName: state.paymentHpaSearchEntity!.accountName,
                  loanAccountNumber:
                      state.paymentHpaSearchEntity!.loanAccountNumber,
                  amount: state.paymentHpaSearchEntity!.amount,
                  currentDemand: state.paymentHpaSearchEntity!.currentDemand,
                  riskType: state.paymentHpaSearchEntity!.riskType,
                  dDate: state.paymentHpaSearchEntity!.dDate,
                  ccReferred: state.paymentHpaSearchEntity!.ccReferred,
                  openingDPD: state.paymentHpaSearchEntity!.openingDPD,
                  currentDPD: state.paymentHpaSearchEntity!.currentDPD,
                  lastEmiDate: state.paymentHpaSearchEntity!.lastEmiDate,
                  caseType: state.paymentHpaSearchEntity!.caseType,
                  riskRatingText: state.paymentHpaSearchEntity!.riskRatingText,
                  riskRatingColor:
                      state.paymentHpaSearchEntity!.riskRatingColor,
                  onTapCard: () {},
                ));
              } else {
                return SizedBox();
              }
            },
          ),
        ],
      ),
    );
  }
}
