import 'package:dls/assets/constants.dart';
import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:dls/widgets/appbar/appbar_widget_fullscreen.dart';
import 'package:dls/widgets/bottom_sheet/bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/constants/app_constants.dart';
import 'package:fos_collection/core/extensions/context_extensions.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_details/presentation/ui/accounts_details_screen.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/filter_category_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/search_filter_entity.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/ui/components/allocated_account_card.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/ui/components/search_filter_widget.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/ui/components/search_widget.dart';
import 'package:fos_collection/features/widgets/offline_widget.dart';
import 'package:intl/intl.dart';
import 'package:localization/localization.dart';
import 'package:network/utils/connectivity_info.dart';
import 'package:storage/storage.dart';

import '../../../account_filter/presentation/ui/screens/filter_screen.dart';
import '../../data/model/allocated_accounts_request_model.dart';

class AllocatedAccountsPage extends StatelessWidget {
  const AllocatedAccountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AllocatedAccountsBloc()..add(GetAllocatedAccountsEvent()),
      child: const AllocatedAccountsView(),
    );
  }
}

class AllocatedAccountsView extends StatefulWidget {
  const AllocatedAccountsView({super.key});

  @override
  State<AllocatedAccountsView> createState() => _AllocatedAccountsViewState();
}

class _AllocatedAccountsViewState extends State<AllocatedAccountsView> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController searchTextController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreData);
  }

  void _loadMoreData() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<AllocatedAccountsBloc>().add(GetAllocatedAccountsEvent());
    }
  }

  Widget allocatedAccountsCountWidget(
      [int? casesCount = AllocatedAccountsConstants.kDefaultCaseValue]) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AllocatedAccountsConstants.kAllocatedAccounts,
          style: AppFonts.georamaMedium16,
        ),
        casesCount != AllocatedAccountsConstants.kDefaultCaseValue
            ? Text(
                '$casesCount ${AllocatedAccountsConstants.kCases}',
                style: AppFonts.georamaRegular14,
              )
            : const SizedBox()
      ],
    );
  }

  Widget showSearchWidget() {
    return SearchWidget(
      searchTextController: searchTextController,
      onClickSearchIcon: () {
        context
            .read<AllocatedAccountsBloc>()
            .add(OnSearchIconTapEvent(searchText: searchTextController.text));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: BlocBuilder<AllocatedAccountsBloc, AllocatedAccountsState>(
          buildWhen: (previousState, currentState) =>
          previousState != currentState && currentState is SearchTapState ||
              (currentState is AllocatedAccountsLoadedState &&
                  !currentState.isSearched),
          builder: (context, state) {
            if (state is AllocatedAccountsLoadedState) {
              if (state.isSearched) {
                return showSearchWidget();
              } else {
                return allocatedAccountsCountWidget(
                    state.totalAllocatedAccounts);
              }
            } else if (state is SearchTapState ||
                (state is AllocatedAccountsErrorState && state.isSearched) ||
                (state is AllocatedAccountsInitialState && state.isSearched)) {
              return showSearchWidget();
            }else {
              return allocatedAccountsCountWidget();
            }
          },
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          BlocBuilder<AllocatedAccountsBloc, AllocatedAccountsState>(
            builder: (context, state) {
              if (state is SearchTapState ||
                  (state is AllocatedAccountsErrorState && state.isSearched) ||
                  (state is AllocatedAccountsInitialState &&
                      state.isSearched) ||
                  (state is AllocatedAccountsLoadedState && state.isSearched)) {
                return const SizedBox();
              } else {
                return IconButton(
                  icon: Icon(
                    FOSIcons.search_icon,
                    size: Constants.kSize16,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: AllocatedAccountsConstants.kSearchIconLabel,
                  ),
                  onPressed: () {
                    context.read<AllocatedAccountsBloc>().add(
                        const OnSearchWidgetTapEvent(
                            isSearchWidgetEnabled: true));
                  },
                );
              }
            },
          ),
          IconButton(
            icon: Icon(
              FOSIcons.kebab_menu,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
            ),
            onPressed: () {},
          ),
        ],
        leadingIcon: BlocBuilder<AllocatedAccountsBloc, AllocatedAccountsState>(
          builder: (context, state) {
            return IconButton(
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: AllocatedAccountsConstants.kBackButtonLabel,
              ),
              onPressed: () {
                if (state is SearchTapState ||
                    (state is AllocatedAccountsErrorState &&
                        state.isSearched) ||
                    (state is AllocatedAccountsInitialState &&
                        state.isSearched) ||
                    (state is AllocatedAccountsLoadedState &&
                        state.isSearched)) {
                  context.read<AllocatedAccountsBloc>().add(
                      const OnSearchWidgetTapEvent(
                          isSearchWidgetEnabled: false));
                  searchTextController.clear();
                } else {
                  Navigator.pop(context);
                }
              },
            );
          },
        ),
      ),
      body: Column(
        children: [
          FutureBuilder<bool>(
            future: getNetworkStatus(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SizedBox();
              } else if (snapshot.hasError) {
                return const SizedBox();
              } else {
                return snapshot.requireData
                    ? const SizedBox()
                    : OfflineWidget(localStorage: Storage.localManager);
              }
            },
          ),
          const Padding(
            padding: EdgeInsets.only(
                top: Constants.kPadding20,
                left: Constants.kPadding10,
                bottom: Constants.kPadding10),
            child: FilterWidget(),
          ),
          BlocConsumer<AllocatedAccountsBloc, AllocatedAccountsState>(
            listener: (context, state) {
              if (state is AllocatedAccountsErrorState) {
                context.showSnackBarView(state.errorMessage);
              }
            },
            builder: (context, state) {
              if (state is AllocatedAccountsLoadedState) {
                if (state is SearchTapState) {
                  return const SizedBox();
                }
                if (state.listAccounts.isNotEmpty) {
                  return AllocatedAccountsListWidget(
                      listAccounts: state.listAccounts,
                      scrollController: _scrollController,
                      loadMore: state.loadMore);
                } else {
                  return  _NoDataFoundWidget(
                    searchText: searchTextController.text,
                  );
                }
              } else if (state is AllocatedAccountsInitialState) {
                return const Expanded(
                    child: Center(child: CircularProgressIndicator()));
              } else {
                if (context
                    .read<AllocatedAccountsBloc>()
                    .listAccounts
                    .isNotEmpty) {
                  return AllocatedAccountsListWidget(
                      listAccounts:
                          context.read<AllocatedAccountsBloc>().listAccounts,
                      scrollController: _scrollController,
                      loadMore: false);
                } else {
                  return const _NoDataFoundWidget();
                }
              }
            },
          ),
        ],
      ),
    );
  }

  Future<bool> getNetworkStatus() async {
    return await NetworkConnectivityInfo().isConnected();
  }
}

class AllocatedAccountsListWidget extends StatelessWidget {
  final List<AllocatedAccountEntity> listAccounts;
  final ScrollController scrollController;
  final bool loadMore;

  const AllocatedAccountsListWidget(
      {super.key,
      required this.listAccounts,
      required this.scrollController,
      required this.loadMore});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        controller: scrollController,
        itemCount:
            listAccounts.length + AllocatedAccountsConstants.kDefaultValueOne,
        itemBuilder: (BuildContext context, int index) {
          if (index < listAccounts.length) {
            return AllocatedAccountCard(
              accountListingEntity: listAccounts[index],
              onTapCard: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return AccountDetailsScreen(
                      hpaNumber: listAccounts[index].loanAccountNumber);
                }));
              },
            );
          } else if (loadMore) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return Container(); // Placeholder at the end
          }
        },
      ),
    );
  }
}

class _NoDataFoundWidget extends StatelessWidget {
  final String? searchText;
  const _NoDataFoundWidget({this.searchText});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Text(
          '${AllocatedAccountsConstants.kNodataFound} $searchText',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}

class FilterWidget extends StatelessWidget {
  const FilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    FilterCategoryEntity listItemSort = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kSortBy,
        filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kFilter,
        filterCategoryType: FilterCategoryType.filter,
        isSelected: true,
        count: AllocatedAccountsConstants.kDefaultCaseValue);
    List<FilterCategoryEntity> listFilterCategories = [];

    SearchFilterEntity filterModel =
        SearchFilterEntity(filterItem: listItemFilter, sortItem: listItemSort);
    filterModel.listFilterCategories = listFilterCategories;

    return SearchFilterWidget(
      searchFilterModel: filterModel,
      itemSelection: onFilterItemSelected,
      selectedFilterClosure: (value) {
        AllocatedAccountsBloc bloc = BlocProvider.of<AllocatedAccountsBloc>(context);

        var mapFilter = <String,String?>{};
        value.forEach((element) {
          final List<String>? subCategory = element.subCategories?.where((element) => element.isSelected).toList().map((e) => e.name).toList();
          if(subCategory?.isNotEmpty ?? false){
            var options =  subCategory?.join(', ');
            mapFilter[element.type] = options;
          } else {
            mapFilter[element.type] = null;
          }
        });

        bloc.add(ResetAllocatedAccountListEvent());
        bloc.add(GetAllocatedAccountsEvent(accountListingReqModel:AllocatedAccountsReqEntity(
            lastSynchDate:20231031,
            pageNumber: 1,
            pageSize: 20,
            filterSortAttributes: mapFilter,
            sortOrder: 'asc',
            searchText: null)));
      },
    );
  }

  void onFilterItemSelected(FilterCategoryEntity filterCategory) {}

  String? getLastSyncDate()  {
    DateTime? lastSyncDate = Storage.localManager.getItem(key: LocalStorageKey.lastAllocAccSyncDate) as DateTime?;
    if (lastSyncDate != null) {
      return DateFormat('dd MMM yyyy').format(lastSyncDate);
    } else {
      return null;
    }}
}
