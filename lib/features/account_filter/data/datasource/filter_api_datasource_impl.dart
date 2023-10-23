
import '../../domain/entities/mainfiltercategory.dart';
import 'filter_api_datasource.dart';

class FilterApiDataSourceImpl extends FilterApiDataSource{

  @override
  Future<List<MainFilterCategory>> getFilterData() {
    return _addDummyData();
  }

  Future<List<MainFilterCategory>> _addDummyData() async {

    await Future.delayed(const Duration(seconds: 2));

    List<SubFilterCategory> items = [
      SubFilterCategory(name: "New Allocations", description: ''),
      SubFilterCategory(name: "Open PTP", description: ''),
      SubFilterCategory(name: "Broken PTP", description: ''),
      SubFilterCategory(name: "Follow up", description: ''),
      SubFilterCategory(name: "NPA by definition (NBD)", description: ''),
      SubFilterCategory(name: "Fully paid", description: ''),
      SubFilterCategory(name: "Partially paid", description: ''),
      SubFilterCategory(name: "Unpaid for this month", description: ''),
      SubFilterCategory(name: "Last 2 months no movement", description: ''),
      SubFilterCategory(name: "Last 3 months  no movement", description: ''),
      SubFilterCategory(name: "Supervisor visit needed", description: ''),
      SubFilterCategory(name: "CC referred", description: '')
    ];

    List<SubFilterCategory> items1 = [
      SubFilterCategory(
        name: "Mobiles",
        description: '',
      ),
      SubFilterCategory(name: "Laptops", description: ''),
      SubFilterCategory(name: "Accessories", description: ''),
    ];

    List<SubFilterCategory> items2 = [
      SubFilterCategory(name: "Due date (Descending)", description: ''),
      SubFilterCategory(name: "Due day (Descending)", description: ''),
      SubFilterCategory(name: "Ageing (High to Low)", description: ''),
      SubFilterCategory(
          name: "Total Overdue Amount (High to Low)", description: ''),
    ];

    List<SubFilterCategory> items3 = [
      SubFilterCategory(name: "High", description: ''),
      SubFilterCategory(name: "Medium", description: ''),
      SubFilterCategory(name: "Low", description: ''),
    ];

    List<MainFilterCategory>? listOfFilter = [
      (MainFilterCategory(
          name: 'Collection Status',
          isSelected: true,
          viewType: 0,
          subCategories: items)),
      MainFilterCategory(name: 'Risk Rating', viewType: 0, subCategories: items3),
      MainFilterCategory(name: 'Sort by', viewType: 2, subCategories: items2)
    ];

    return listOfFilter;
  }

}