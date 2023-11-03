import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/features/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart';
import 'package:meta/meta.dart';
import 'package:fos_collection/features/account_filter/data/datasource/local/allocated_accounts_filters_db_datasource.dart';
import 'package:fos_collection/features/account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';
import 'package:fos_collection/features/account_filter/domain/repositories/filter_repository.dart';


part 'allocated_accounts_filter_event.dart';
part 'allocated_accounts_filter_state.dart';

class AllocatedAccountsFilterBloc extends Bloc<AllocatedAccountsFilterEvent, AllocatedAccountsFilterState> {

  late AllocatedAccountsFiltersRepository filterRepository;
  List<CategoryEntity>? selectedFilterList =[];
  AllocatedAccountsFilterBloc([AllocatedAccountsFiltersRepository? filterRepositoryObject]) : super(FilterInitial()) {
    filterRepository = filterRepositoryObject ?? AllocatedAccountsFiltersRepositoryImpl(AllocatedAccountsFiltersDataSourceImpl(), AllocatedAccountsFiltersDbDataSourceImpl());

    on<AllocatedAccountsFilterEvent>((event, emit) async {
      emit(FilterLoadingState());
      if(selectedFilterList?.isNotEmpty == true){
        emit(FetchedAllocatedAccountsFilterDataState(selectedFilterList!));
      }else {
        List<CategoryEntity> result = await filterRepository
            .fetchFilterData();
        emit(FetchedAllocatedAccountsFilterDataState(result));
      }
    });
    on<ClearAllAllocatedAccountsFilterDataEvent>((event, emit) async {
      emit(FilterLoadingState());
      selectedFilterList = [];
        List<CategoryEntity> result = await filterRepository
            .fetchFilterData();
        emit(FetchedAllocatedAccountsFilterDataState(result));

    });
  }
}