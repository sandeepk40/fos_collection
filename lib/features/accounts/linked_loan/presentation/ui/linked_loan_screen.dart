import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/filter_chip/chip_List_widget.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/components/search_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/info_window_widget.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/components/filter/domain/category_entity.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../account_details/domain/entities/account_details_entity.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "components/linked_loan_card_widget.dart";
import "../bloc/linked_loan_bloc.dart";
import "components/linked_loan_header_widget.dart";

class LinkedLoanScreen extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  const LinkedLoanScreen({super.key, required this.accountDetailsEntity});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (context) => LinkedLoanBloc()
                ..add(LinkedLoanInitialEvent(accountDetailsEntity,
                    isInitialAPICall: true))),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: accountDetailsEntity,
        ),
      ),
    );
  }
}

class LinkedLoanView extends StatefulWidget {
  final AccountDetailsEntity accountDetailsEntity;
  const LinkedLoanView({super.key, required this.accountDetailsEntity});

  @override
  State<LinkedLoanView> createState() => _LinkedLoanViewState();
}

class _LinkedLoanViewState extends State<LinkedLoanView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollController.addListener(_loadMoreData);
  }

  void _loadMoreData() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<LinkedLoanBloc>().add(LoadMoreLinkedLoansEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LinkedLoanBloc, LinkedLoanState>(
        listener: (context, state) {
      switch (state.status) {
        case LinkedLoanStatus.failure:
          CommonUtils.showSnackBar(state.errorMessage, context);
          break;
        default:
          break;
      }
    }, builder: (context, state) {
      return (state.status == LinkedLoanStatus.loading)
          ? const CustomLoadingIndicator()
          : Scaffold(
              backgroundColor:
                  context.getColor(AppColor.primary_background_white),
              appBar: AppBarFullScreenWidget(
                titleWidget: state.isSearched
                    ? _showSearchWidget(context)
                    : Text(
                        context.allocatedAccountLocalization
                            .linkedLoanDetailsLabelText,
                        style: AppFonts.georamaMedium16,
                      ),
                centerTitle: false,
                automaticallyImplyLeading: false,
                trailingIcons: <Widget>[
                  state.isSearched
                      ? IgnorePointer()
                      : IconButton(
                          icon: Icon(
                            FOSIcons.search_icon,
                            size: Constants.kSize16,
                            color: context.getColor(AppColor.primary_dark_grey),
                            semanticLabel:
                                AllocatedAccountsConstants.kSearchIconLabel,
                          ),
                          onPressed: () {
                            context.read<LinkedLoanBloc>().add(
                                const OnSearchWidgetTapEvent(
                                    isSearchWidgetEnabled: true));
                          },
                        ),
                  kebabMenuButton(
                      key: GlobalKey(),
                      popList: [
                        context.collectionCommonLocalization.raiseATicketText,
                      ],
                      onItemSelected: (onItemSelected) {
                        switch (onItemSelected) {
                          case 0:
                            collectionGlobalNavigatorKey.currentState
                                ?.push(MaterialPageRoute(builder: (context) {
                              return RaiseATicketScreen();
                            }));
                        }
                      }),
                ],
                leadingIcon: IconButton(
                  icon: Icon(
                    FOSIcons.back_icon,
                    size: Constants.kSize16,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: AllocatedAccountsConstants.kBackButtonLabel,
                  ),
                  onPressed: () {
                    if (state.isSearched) {
                      context.read<LinkedLoanBloc>().add(
                          LinkedLoanInitialEvent(widget.accountDetailsEntity));
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ),
              body: state.status != LinkedLoanStatus.filterAndSearchLoading &&
                      state.status != LinkedLoanStatus.searchStarted &&
                      state.linkedLoanDataEntity != null &&
                      (state.linkedLoanDataEntity?.linkedLoans?.isEmpty ?? true)
                  ? NoDataFoundWidget(
                      isHpaSearched: true,
                      searchText: state.searchText,
                    )
                  : Column(
                      children: [
                        Visibility(
                            visible: state.isSearched &&
                                (state.linkedLoanDataEntity?.linkedLoans
                                        ?.isNotEmpty ??
                                    false),
                            child: Padding(
                              padding: EdgeInsets.only(
                                  top: Constants.kPadding20,
                                  bottom: Constants.kPadding10),
                              child: Text.rich(
                                TextSpan(
                                  text:
                                      "${state.linkedLoanDataEntity?.linkedLoans?.length ?? 0} ${context.collectionCommonLocalization.allocatedAccountSearchResultText1Text} ",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                  children: <InlineSpan>[
                                    TextSpan(
                                      text:
                                          "${context.collectionCommonLocalization.allocatedAccountSearchResultText2Text} ${state.searchText}",
                                      style:
                                          Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ],
                                ),
                                style: Theme.of(context).textTheme.bodySmall,
                                textAlign: TextAlign.left,
                              ),
                            )),
                        Visibility(
                          visible:
                              state.status != LinkedLoanStatus.searchStarted,
                          child: LinkedLoanHeaderWidget(
                            headerTitle: widget
                                    .accountDetailsEntity.customerDetailsEntity
                                    ?.name() ??
                                "",
                            headerSubTitle:
                                "${context.allocatedAccountLocalization.linkedLoanHeaderText} ${state.linkedLoanDataEntity?.totalNoOfAccounts ?? 0}",
                            onCallClick: () {},
                            onLocationClick: () {},
                          ),
                        ),
                        Visibility(
                          visible: !state.isSearched,
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: Constants.kPadding20,
                                left: Constants.kPadding10,
                                bottom: Constants.kPadding10),
                            child: ChipListWidget(
                                filterListWithSelectedItems:
                                    state.filterListWithSelectedItems,
                                chipsList: state.chipsList,
                                selectedFilterCount: state.selectedFilterCount,
                                searchFilterModel: state.searchFilterModel,
                                onTapSelectChip: (selectedFilterClosure) {
                                  getSelectedFilterClosure(
                                      context: context,
                                      selectedCategory: selectedFilterClosure);
                                },
                                updateSelectedFiltersClosure:
                                    (selectedFilterList) {
                                  applyFiltersClosure(
                                      context: context,
                                      selectedFilterList: selectedFilterList);
                                },
                                onCloseFilter: () {
                                  onCloseFilter(context);
                                }),
                          ),
                        ),
                        Expanded(
                          child: state.status ==
                                  LinkedLoanStatus.filterAndSearchLoading
                              ? CustomLoadingIndicator()
                              : Column(
                                  children: [
                                    Expanded(
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        controller: _scrollController,
                                        itemCount: state.linkedLoanDataEntity
                                                ?.linkedLoans?.length ??
                                            0,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          if (state.linkedLoanDataEntity
                                                  ?.linkedLoans?.isNotEmpty ??
                                              false) {
                                            return LinkedLoanCardWidget(
                                              linkedLoanItem: state
                                                  .linkedLoanDataEntity!
                                                  .linkedLoans![index],
                                              accountDetailsEntity:
                                                  widget.accountDetailsEntity,
                                            );
                                          } else {
                                            return IgnorePointer();
                                          }
                                        },
                                      ),
                                    ),
                                    // Pagination Loader
                                    Visibility(
                                      visible: state.loadMore,
                                      child: Container(
                                        height: 48,
                                        padding: EdgeInsets.only(bottom: 8),
                                        child: CustomLoadingIndicator(),
                                      ),
                                    ),
                                  ],
                                ),
                        )
                      ],
                    ),
            );
    });
  }

  Widget _showSearchWidget(BuildContext context) {
    return SearchWidget(
      searchTextMaxLength: AllocatedAccountsConstants.kMaxLength15,
      searchFieldHintText:
          context.collectionCommonLocalization.searchFieldHintTextText,
      searchRegXText: AllocatedAccountsConstants.kSearchRegXText,
      onClickSearchIcon: (searchText) {
        context
            .read<LinkedLoanBloc>()
            .add(SearchBarSearchIconTapEvent(searchText));
      },
    );
  }

  void getSelectedFilterClosure(
      {required BuildContext context,
      required SubCategoryEntity selectedCategory}) {
    SubCategoryEntity selectedChip = selectedCategory;
    context.read<LinkedLoanBloc>().add(UpdateSelectedChipEvent(selectedChip));
  }

  void applyFiltersClosure(
      {required BuildContext context,
      required List<CategoryEntity> selectedFilterList}) {
    context
        .read<LinkedLoanBloc>()
        .add(UpdateDataOnApplyFilterListEvent(selectedFilterList));
  }

  void onCloseFilter(BuildContext context) {
    context.read<LinkedLoanBloc>().add(FilterRefreshEvent());
  }

  void _showInfoToolTip(BuildContext context, Offset offset,
      LinkedLoanItemEntity linkedLoanItem) {
    showDialog(
        context: context,
        barrierColor: Colors.transparent,
        builder: (context) {
          return Stack(children: [
            Positioned(
              /*Global position not include safe area and we are showing
               tool tip on top of info icon so removing height of tool tip
               and set the y position*/
              top: offset.dy - Constants.kSize120,
              left: offset.dx -
                  Constants.kSize10, // As arrow position start after 10
              child: InfoWindowWidget(
                titleWidget: Material(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: Constants.kSize6),
                    color: context.getColor(AppColor.primary_white),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          style: Theme.of(context).textTheme.bodySmall,
                          "${context.allocatedAccountLocalization.postedDate} ${linkedLoanItem.dispositionAlert?.dispositionAlertDate ?? ""}",
                        ),
                        SizedBox(
                          width: Constants.kSize10,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Icon(
                            Icons.close,
                            color: context.getColor(AppColor.primary_dark_grey),
                            size: Constants.kSize24,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                arrowPosition: Constants.kSize10,
              ),
            )
          ]);
        });
  }
}
