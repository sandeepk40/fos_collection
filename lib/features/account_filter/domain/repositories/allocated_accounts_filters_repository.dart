import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';

abstract class AllocatedAccountsFiltersRepository {
  Future<List<CategoryEntity>> fetchFilterData();
}