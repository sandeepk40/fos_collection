import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/main_filter_view.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:dls/fonts/app_fonts.dart';
import "package:localization/localization.dart";
import 'package:fos_collection/features/account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/filter_bottom_view.dart';

enum SubFilterTypeEnum {
  checkBoxMultiSelectView,
  rangeView,
  radioSingleSelectView,
}

class FilterScreen extends StatefulWidget {
  List<CategoryEntity>? listOfFilterData;
  Function(int count) updateCounter;
  FilterScreen(this.updateCounter, {super.key});

  @override
  _FilterScreenState createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  SubFilterTypeEnum viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;
  late Future<List<CategoryEntity>> futureListOfFilterData;
  late AllocatedAccountsFilterBloc filteBloc;
  @override
  void initState() {
    filteBloc = BlocProvider.of<AllocatedAccountsFilterBloc>(context);
    filteBloc.add(FetchAllocatedAccountsFilterDataEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("Build called");
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
             Container(
                height: Constants.kPadding26,
                child: const Expanded(
                    child: Center(
                        child: SizedBox(
                            height: 3,
                            width: 80,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                  color: AppColors.primaryBackgroundGrey),
                            ))))),
            Container(
              height: Constants.kPadding48,
              child: Row(
                children: [
                  const Expanded(
                      child: Center(
                          child: Text(
                    "Filter & Sort",
                    style: AppFonts.georamaSemiBold16,
                  ))),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        color: AppColors.primaryBlack,
                      ))
                ],
              ),
            ),
            Container(
              height: Constants.kSize1_2,
              width: double.infinity,
              child: const DecoratedBox(
                decoration: BoxDecoration(color: Colors.grey),
              ),
            ),
            BlocBuilder<AllocatedAccountsFilterBloc, AllocatedAccountsFilterState>(builder: (context, state) {
              if (state is FetchedAllocatedAccountsFilterDataState) {
                widget.listOfFilterData = state.filterData;
                return _buildExpanded();
              }
              return const Expanded(
                  child: Align(
                      alignment: FractionalOffset.center,
                      child: CircularProgressIndicator(
                        color: AppColors.secondaryBlue,
                      )));
            }),
            const Padding(
              padding: EdgeInsets.only(left: 16.0, right: 16.0),
              child: SizedBox(
                height: 1,
                width: double.infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Colors.grey),
                ),
              ),
            ),
            FilterBottomView(
              applyFilters: _applyFilter,
              clearAll: _clearAll,
              strApply: getTranslated(context, "apply"),
              strClearAll: getTranslated(context, "clear_all"),
            )
          ],
        ),
      ),
    );
  }

  Expanded _buildExpanded() {
    return Expanded(
      flex: 1,
      child: MainFilterView(widget.listOfFilterData!, (value) {
        setState(() {
          widget.listOfFilterData = value;
        });
      }, widget.updateCounter),
    );
  }

  void _clearAll() {
    widget.updateCounter(0);
    //call the api to get to refresh complete screen
    BlocProvider.of<AllocatedAccountsFilterBloc>(context).add(ClearAllAllocatedAccountsFilterDataEvent());
  }

  void _applyFilter() {
    Future.delayed(Duration.zero, () {
      Navigator.pop(context, widget.listOfFilterData);
    });

  }
}
