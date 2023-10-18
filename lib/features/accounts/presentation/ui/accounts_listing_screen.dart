import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/core/constants/app_assets.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/constants/app_sizes.dart';
import 'package:fos_collection/core/constants/app_strings.dart';
import 'package:fos_collection/core/styles/app_styles.dart';
import 'package:fos_collection/features/accounts/data/model/account_listing_request_model.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';
import 'package:fos_collection/features/accounts/domain/entities/filter_category_entity.dart';
import 'package:fos_collection/features/accounts/domain/entities/search_filter_entity.dart';
import 'package:fos_collection/features/accounts/presentation/bloc/account_listing_bloc.dart';
import 'package:fos_collection/features/accounts/presentation/ui/components/account_listing_card.dart';
import 'package:fos_collection/features/accounts/presentation/ui/components/search_filter_widget.dart';
import 'package:fos_collection/features/widgets/custom_app_bar.dart';

class AccountsScreen extends StatefulWidget {
  const AccountsScreen({super.key});

  @override
  State<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen> {
  int caseCount = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreData);
  }

  void _loadMoreData() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      if (!context.read<AccountListingBloc>().isDataLoading &&
          !context.read<AccountListingBloc>().isReachMax) {
        AccountListingReqModel accountListingReqModel =
            AccountListingReqModel(allocationUser: '');
        context.read<AccountListingBloc>().add(GetAccountListingEvent(
            accountListingReqModel: accountListingReqModel));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: CustomAppBar(
        title: kAllocatedAccounts,
        subTitle: '$caseCount cases',
        actions: <Widget>[
          IconButton(
            icon: const Icon(color: kBlackColor, Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(color: kBlackColor, Icons.more_vert),
            onPressed: () {},
          ),
        ],
        leading: IconButton(
            icon: const Icon(color: kBlackColor, Icons.arrow_back),
            tooltip: 'BackIcon',
            onPressed: () {
              Navigator.pop(context);
            }),
        backgroundColour: Colors.grey.shade200,
        titleSpacing: size10,
        titleStyle: textStyleRegularW500(kPrimaryColor, size16),
        subTitleStyle: textStyleRegularW400(kPrimaryColor, size12),
      ),
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(top: 20, left: 10, right: 0, bottom: 10),
            child: _buildFilterView(),
          ),
          BlocConsumer<AccountListingBloc, AccountListingState>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state is AccountListingLoadedState) {
                if (state.listAccounts.isNotEmpty) {
                  return _buildListView(state.listAccounts, state.loadMore);
                } else {
                  return _noDatafound();
                }
              } else if (state is AccountListingInitial) {
                return Expanded(
                    child: const Center(child: CircularProgressIndicator()));
              } else {
                if (context
                    .read<AccountListingBloc>()
                    .listAccounts
                    .isNotEmpty) {
                  return _buildListView(
                      context.read<AccountListingBloc>().listAccounts, false);
                } else {
                  return _noDatafound();
                }
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _noDatafound() {
    return Expanded(
        child: const Center(
      child: Text(
        'No Data found',
      ),
    ));
  }

  Widget _buildListView(
      List<AccountListingEntity> listAccounts, bool loadMore) {
    return Expanded(
      child: ListView.builder(
        controller: _scrollController,
        itemCount: listAccounts.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index < listAccounts.length) {
            return AccountListingCard(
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

  Widget _buildFilterView() {
    FilterCategoryEntity listItemSort =
        FilterCategoryEntity(categoryName: 'Sort by', filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
        categoryName: 'Filter',
        filterCategoryType: FilterCategoryType.filter,
        isSelected: true,
        count: '2');
    List<FilterCategoryEntity> listFilterCategories = [];
    FilterCategoryEntity filterCategory;
    filterCategory = FilterCategoryEntity(categoryName: 'New Allocations');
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
        AccountListingBloc bloc = BlocProvider.of<AccountListingBloc>(context);
        // bloc.add(ApplyFilterStatAccountEvent(value));
      },
    );
  }

  void onFilterItemSelected(FilterCategoryEntity filterCategory) {
    print("onFilterItemSelected");
    print(filterCategory.categoryName);
  }
}
