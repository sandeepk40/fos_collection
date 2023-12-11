import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../payment/presentation/ui/payment_screen.dart";
import "../../../record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../domain/entities/hpa_search_request_entity.dart";
import "../bloc/hpa_search_bloc.dart";

class HpaSearchScreen extends StatefulWidget {
  NavigationFrom? navigationFrom;

  HpaSearchScreen({this.navigationFrom});

  @override
  State<HpaSearchScreen> createState() => _HpaSearchScreenState();
}

class _HpaSearchScreenState extends State<HpaSearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_hpa_search_scaffold"),
      appBar: AppBarFullScreenWidget(
        titleWidget: Padding(
          padding: const EdgeInsets.only(left: Constants.kSize20),
          child: Text(
            widget.navigationFrom == NavigationFrom.ptpMomBottomTab
                ? kRecordPtpMomTitle
                : kPayment,
            style: AppFonts.georamaMedium16,
          ),
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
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
            key: ValueKey("k_HpaNumberWidget"),
            hint: kSelectHpa,
            label: kHpa,
            isOutLinedSearchBox: true,
            onClickSearchIcon: (value) {
              context.read<HpaSearchBloc>().add(HpaNumberSearchEvent(
                  hpaSearchRequesttEntity:
                      HpaSearchRequesttEntity(searchText: value)));
            },
          ),
          BlocConsumer<HpaSearchBloc, HpaSearchDataState>(
            listener: (context, state) {
              if (state.hpaSearchAccountEntity != null) {
                if (widget.navigationFrom == NavigationFrom.paymentBottomTab) {
                  collectionGlobalNavigatorKey.currentState
                      ?.push(MaterialPageRoute(builder: (context) {
                    return PaymentScreen(
                        hpaSearchEntity: state.hpaSearchAccountEntity!);
                  }));
                } else if (widget.navigationFrom ==
                    NavigationFrom.ptpMomBottomTab) {
                  collectionGlobalNavigatorKey.currentState
                      ?.push(MaterialPageRoute(builder: (context) {
                    return BlocProvider(
                      create: (context) => RecordPtpBloc(
                          prefilledHpaNumber:
                              state.hpaSearchAccountEntity!.loanAccountNumber),
                      child: RecordPtpScreen(),
                    );
                  }));
                }
              } else if (state.showMessage != null) {
                CommonUtils.showSnackBar(state.showMessage.toString(), context);
              }
            },
            builder: (context, state) {
              if (state.noRecordFound == true) {
                return Column(
                  children: [
                    Image.asset(
                      context.getAsset(AppAsset.no_data_found_img),
                      package: "dls",
                    ),
                    Expanded(
                      key: ValueKey("k_NoRecordFound"),
                      child: Center(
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
                      ),
                    ),
                  ],
                );
              } else {
                if (state.hpaSearchStatus == HpaSearchStatus.loading) {
                  return Expanded(
                      key: ValueKey("k_CircularLoader"),
                      child: Center(child: CircularProgressIndicator()));
                } else {
                  return SizedBox();
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
