import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/home/presentation/bloc/collection_home_bloc.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/allocated_accountsync_manager.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockAllocatedAccountSyncManager extends Mock
    implements AllocatedAccountSyncManager {}

void main() {
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockAllocatedAccountSyncManager mockAllocatedAccountSyncManager;
  late CollectionHomeBloc bloc;
  setUp(() {
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockAllocatedAccountSyncManager = MockAllocatedAccountSyncManager();
    bloc = CollectionHomeBloc(
        connectivityInfo: mockNetworkConnectivityInfo,
        accountSyncManager: mockAllocatedAccountSyncManager);
  });

  tearDown(() {
    bloc.close();
  });

  test("initial state is correct", () {
    expect(bloc.state, equals(CollectionHomeInitial()));
  });

  test(
      "bloc should invoke startAccountSync from mockApiRepository when send StartAccountSyncEvent",
      () async {
    // Arrange: Stubbing
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockAllocatedAccountSyncManager.startAccountSync())
        .thenAnswer((_) => Future.value(null));

    //action
    bloc.add(StartAccountSyncEvent());
    await untilCalled(() => mockAllocatedAccountSyncManager.startAccountSync());

    //assert
    verify(() => mockAllocatedAccountSyncManager.startAccountSync());
  });

  test(
      "bloc should emit CollectionHomeLoadingState and CollectionHomeLoadedState when send StartAccountSyncEvent",
      () async {
    // Arrange: Stubbing
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockAllocatedAccountSyncManager.startAccountSync())
        .thenAnswer((_) => Future.value(null));

    //assert Later
    final expectedStates = [
      CollectionHomeLoadingState(),
      CollectionHomeLoadedState()
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    bloc.add(StartAccountSyncEvent());
  });

  test(
      "bloc should emit CollectionHomeFailureState and CollectionHomeLoadedState when send StartAccountSyncEvent",
      () async {
    // Arrange: Stubbing
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(false));

    //assert Later
    final expectedStates = [
      const CollectionHomeFailureState("No Internet connectivity"),
      CollectionHomeLoadedState()
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    bloc.add(StartAccountSyncEvent());
  });
}
