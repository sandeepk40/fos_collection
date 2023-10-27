import 'dart:html';

import 'package:dls/assets/constants.dart';
import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:dls/widgets/appbar/appbar_widget_fullscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/extensions/context_extensions.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/filter_category_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/search_filter_entity.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/ui/components/allocated_account_card.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/ui/components/search_filter_widget.dart';
import 'package:fos_collection/features/widgets/offline_widget.dart';
import 'package:localization/localization.dart';
import 'package:network/utils/connectivity_info.dart';
import 'package:storage/storage.dart';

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
  bool isUserOffline = false;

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

  Widget allocatedAccountsCountWidget([int? casesCount = 0]) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          getTranslated(context, "allocated_accounts_title"),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        casesCount != 0
            ? Text(
                '${casesCount} ${getTranslated(context, "cases")}',
                style: Theme.of(context).textTheme.bodyMedium,
              )
            : const SizedBox()
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: AppBarFullScreenWidget(
        titleWidget: BlocBuilder<AllocatedAccountsBloc, AllocatedAccountsState>(
          builder: (context, state) {
            if (state is AllocatedAccountsLoadedState) {
              return allocatedAccountsCountWidget(state.totalAllocatedAccounts);
            } else {
              return allocatedAccountsCountWidget();
            }
          },
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          IconButton(
            icon: Icon(
              FOSIcons.search_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "searchIcon",
            ),
            onPressed: () {},
          ),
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
      body: Column(
        children: [
          FutureBuilder(
            future: getNetworkStatus(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return SizedBox();
              } else if (snapshot.hasError) {
                return SizedBox();
              } else {
                return isUserOffline
                    ? OfflineWidget(localStorage: Storage.localManager)
                    : SizedBox();
              }
            },
          ),
          Padding(
            padding:
                const EdgeInsets.only(top: 20, left: 10, right: 0, bottom: 10),
            child: FilterWidget(),
          ),
          BlocConsumer<AllocatedAccountsBloc, AllocatedAccountsState>(
            listener: (context, state) {
              if (state is AccountListingErrorState) {
                context.showSnackBarView(state.errorMessage);
              }
            },
            builder: (context, state) {
              if (state is AllocatedAccountsLoadedState) {
                if (state.listAccounts.isNotEmpty) {
                  return AllocatedAccountsListWidget(
                      listAccounts: state.listAccounts,
                      scrollController: _scrollController,
                      loadMore: state.loadMore);
                } else {
                  return _NoDataFoundWidget();
                }
              } else if (state is AllocatedAccountsInitialState) {
                return Expanded(
                    child: const Center(child: CircularProgressIndicator()));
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
                  return _NoDataFoundWidget();
                }
              }
            },
          ),
        ],
      ),
    );
  }

  getNetworkStatus() async {
    //isUserOffline = await NetworkConnectivityInfo().isConnected();
    isUserOffline = true;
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
        itemCount: listAccounts.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index < listAccounts.length) {
            return AllocatedAccountCard(
              accountListingEntity: listAccounts[index],
            );
          } else if (loadMore) {
            return Center(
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
  const _NoDataFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Text(
          getTranslated(context, "no_data_found"),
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
        categoryName: getTranslated(context, "sort_by"),
        filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
        categoryName: getTranslated(context, "filter"),
        filterCategoryType: FilterCategoryType.filter,
        isSelected: true,
        count: 2);
    List<FilterCategoryEntity> listFilterCategories = [];
    FilterCategoryEntity filterCategory;
    filterCategory =
        FilterCategoryEntity(categoryName: 'New Allocations', count: 10);
    listFilterCategories.add(filterCategory);
    filterCategory = FilterCategoryEntity(categoryName: 'Open Ptp');
    listFilterCategories.add(filterCategory);
    filterCategory = FilterCategoryEntity(categoryName: 'Broken Ptt');
    listFilterCategories.add(filterCategory);
    filterCategory = FilterCategoryEntity(categoryName: 'New Allocations');
    listFilterCategories.add(filterCategory);
    filterCategory = FilterCategoryEntity(categoryName: 'Open Ptp');
    listFilterCategories.add(filterCategory);
    filterCategory = FilterCategoryEntity(categoryName: 'Broken Ptt');
    listFilterCategories.add(filterCategory);
    SearchFilterEntity filterModel =
        SearchFilterEntity(filterItem: listItemFilter, sortItem: listItemSort);
    filterModel.listFilterCategories = listFilterCategories;
    return SearchFilterWidget(
      searchFilterModel: filterModel,
      itemSelection: onFilterItemSelected,
      selectedFilterClosure: (value) {
        AllocatedAccountsBloc bloc =
            BlocProvider.of<AllocatedAccountsBloc>(context);
        // bloc.add(ApplyFilterStatAccountEvent(value));
      },
    );
  }

  void onFilterItemSelected(FilterCategoryEntity filterCategory) {
    print("onFilterItemSelected");
    print(filterCategory.categoryName);
  }
}
