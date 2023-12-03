import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/cupertino.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../widgets/home_my_activity.dart";
import "../widgets/home_quick_utilities.dart";
import "package:dls/widgets/appbar/new_dashboard_appbar_widget.dart";
import "../../bloc/home/home_screen_bloc.dart";

class HomeScreen extends StatefulWidget {
  final Function(int) onToggleButtonTapped;

  HomeScreen({Key? key, required this.onToggleButtonTapped}) : super(key: key);

  final iconButton = IconButton(
      icon: const Icon(Icons.menu), tooltip: "BackIcon", onPressed: () {});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSwitched = true;
  final tileColors = [
    AppColors.primaryLightRed1,
    AppColors.primaryLightRed2,
    AppColors.primaryRedBackground1,
  ];

  @override
  void initState() {
    context.read<HomeScreenBloc>().add(GetNetworkStatus());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NewDashboardAppBar(
        hasBellIcon: false,
        selectedToggle: [false, true],
        onPressed: widget.onToggleButtonTapped,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryDarkBlack)),
                child: Center(
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Udaan Logo Home Screen",
                        style: AppFonts.georamaSemiBold16),
                    Text("Under Construction",
                        style: AppFonts.georamaRegular14),
                  ],
                )),
              ),
            ),
            const SizedBox(height: Constants.kSize16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const QuickUtilitiesHeader(),
                const SizedBox(height: Constants.kSize16),
                QuickUtilitiesDetails(
                  onPressedTile: (index) {
                    collectionGlobalNavigatorKey.currentState
                        ?.push(MaterialPageRoute(builder: (context) {
                      return AllocatedAccountsPage();
                    }));
                  },
                ),
                const SizedBox(height: Constants.kSize16),
              ],
            )
          ],
        ),
      ),
    );
    //TODO: Uncomment in sprint 3
    // return Scaffold(
    //   backgroundColor: Colors.grey.shade100,
    //   appBar: AppBar(
    //     title: BlocBuilder<HomeScreenBloc, HomeScreenState>(
    //         builder: (context, state) {
    //       if (state is HomeScreenCompletedState) {
    //         return Text(state.homeScreenEntity.title!,
    //             style: TextStyle(
    //                 fontSize: Constants.kSize24,
    //                 color: AppColors.primaryDarkGrey));
    //       }
    //       return Text("One Mahindra",
    //           style: TextStyle(
    //               fontSize: Constants.kSize24,
    //               color: AppColors.primaryDarkGrey));
    //     }),
    //     actions: <Widget>[
    //       IconButton(
    //         icon: const Icon(Icons.search),
    //         color: AppColors.primaryLightGrey1, //TODO homePageTextColor
    //         onPressed: () {},
    //       ),
    //       IconButton(
    //         icon: const Icon(Icons.notifications_none_outlined),
    //         color: AppColors.primaryLightGrey1, //TODO homePageTextColor
    //         onPressed: () {
    //           Navigator.push(
    //               context, MaterialPageRoute(builder: (context) => Home()));
    //         },
    //       ),
    //     ],
    //     backgroundColor: AppColors.primaryBackgroundWhite,
    //     centerTitle: false,
    //     leadingWidth: 0.0,
    //   ),
    //   body: SingleChildScrollView(
    //     child: Wrap(
    //       spacing: Constants.kSize15,
    //       children: [
    //         BlocBuilder<HomeScreenBloc, HomeScreenState>(
    //             builder: (context, state) {
    //           if (state is HomeScreenCompletedState) {
    //             return HomeSecondHeader(
    //               title: "Hi, Swapnil",
    //               isOffline: !state.homeScreenEntity.isOffline!,
    //               roleCount: state.homeScreenEntity.roleCount!,
    //             );
    //           }
    //           return HomeSecondHeader(
    //             title: "Hi, Swapnil",
    //             isOffline: false,
    //             roleCount: 1,
    //           );
    //         }),
    //         const HomePerformanceHeader(
    //           incentive: "₹ 10,000",
    //           collectionEfficiency: 2.0,
    //           cdEfficiency: 2.0,
    //           forwardFlow: 2.0,
    //           mobValue: 2.0,
    //         ),
    //         HomePerformanceCard(),
    //         Padding(
    //           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    //           child: Wrap(
    //             runSpacing: Constants.kSize15,
    //             children: [
    //               const HeaderTitleWidget(),
    //               LayoutBuilder(
    //                 builder: (context, constraints) {
    //                   return SizedBox(
    //                     height: 90,
    //                     child: ListView.builder(
    //                       scrollDirection: Axis.horizontal,
    //                       itemCount: 8,
    //                       itemBuilder: (context, index) {
    //                         final tileColor = index < (tileColors.length - 1)
    //                             ? tileColors[index]
    //                             : AppColors.primaryBlack;
    //                         return MyTaskTileWidget(
    //                           constraints: constraints,
    //                           tileColor: tileColor,
    //                         );
    //                       },
    //                     ),
    //                   );
    //                 },
    //               ),
    //               const MyActivityHeader(),
    //               MyActivityDetails(),
    //               const QuickUtilitiesHeader(),
    //               QuickUtilitiesDetails(
    //                 onPressedTile: (index) {
    //                   Navigator.push(context,
    //                       MaterialPageRoute(builder: (context) {
    //                     return AllocatedAccountsPage();
    //                   }));
    //                 },
    //               ),
    //               const SizedBox(height: 30),
    //             ],
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}

class HomePerformanceHeader extends StatelessWidget {
  final String incentive;
  final double collectionEfficiency;
  final double cdEfficiency;
  final double forwardFlow;
  final double mobValue;

  const HomePerformanceHeader({
    super.key,
    required this.incentive,
    required this.collectionEfficiency,
    required this.cdEfficiency,
    required this.forwardFlow,
    required this.mobValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.black,
        height: Constants.kSize180,
        child: Stack(
          alignment: AlignmentDirectional.topCenter,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      kCollectionDashboard,
                      style: TextStyle(
                          fontSize: 14,
                          color: AppColors.primaryWhite,
                          fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                      child: Text(
                        incentive,
                        style: TextStyle(
                            fontSize: 24,
                            color: AppColors.primaryWhite,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                      child: Text(
                        "Incentive this month",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryWhite),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Icon(
                          Icons.arrow_right,
                          size: Constants.kSize40,
                          color: Colors.white, //<-- SEE HERE
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 40,
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        topLeft: Radius.circular(20))),
              ),
            ),
          ],
        ));
  }
}

class HomePerformanceCard extends StatelessWidget {
  const HomePerformanceCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: Constants.kSize20, vertical: Constants.kSize12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 1.0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: Constants.kSize4),
            Row(
              children: [
                const Icon(
                  Icons.auto_graph,
                  size: Constants.kSize14,
                  color: Colors.black, //<-- SEE HERE
                ),
                const SizedBox(
                  width: Constants.kSize8,
                ),
                Text(
                  "Performance",
                  style: TextStyle(
                      fontSize: Constants.kSize14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGrey),
                ),
              ],
            ),
            const SizedBox(height: Constants.kSize12),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "XX.XX%",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                      Text(
                        "Collection efficiency",
                        style: TextStyle(
                            fontSize: Constants.kSize10,
                            color: AppColors.primaryDarkGrey),
                      ),
                      const SizedBox(height: Constants.kSize12),
                      Text(
                        "XX.XX%",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                      Text(
                        "Forward flow",
                        style: TextStyle(
                            fontSize: Constants.kSize10,
                            color: AppColors.primaryDarkGrey),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "XX.XX%",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                      Text(
                        "CD efficiency",
                        style: TextStyle(
                            fontSize: Constants.kSize10,
                            color: AppColors.primaryDarkGrey),
                      ),
                      const SizedBox(height: Constants.kSize12),
                      Text(
                        "XX.XX%",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                      Text(
                        "30+6 MOB",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HomeSecondHeader extends StatelessWidget {
  final String title;
  final bool isOffline;
  final int roleCount;
  int? selectedRole;

  HomeSecondHeader(
      {super.key,
      required this.title,
      this.isOffline = false,
      this.roleCount = 0,
      this.selectedRole = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: Constants.kSize50,
      padding: const EdgeInsets.only(left: Constants.kSize20),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Row(children: [
              Icon(
                Icons.person_2_outlined,
                color: AppColors.primaryLightGrey1, //TODO homePageTextColor
              ),
              const SizedBox(width: Constants.kSize4),
              Text(
                title,
                style: TextStyle(
                    fontSize: Constants.kSize16,
                    color:
                        AppColors.primaryLightGrey1), //TODO homePageTextColor
              ),
              const SizedBox(width: Constants.kSize4),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isOffline
                      ? AppColors.primaryDisabledGrey
                      : AppColors.secondaryGreen,
                ),
              ),
            ]),
          ),
          Visibility(
              visible: roleCount > 1,
              child: CupertinoSegmentedControl(
                  padding: const EdgeInsets.all(10),
                  groupValue: selectedRole,
                  selectedColor: AppColors.primaryLightRed1,
                  unselectedColor: AppColors.primaryWhite,
                  borderColor: Colors.black,
                  children: const {
                    0: SegmentTextWidget(title: "Business"),
                    1: SegmentTextWidget(title: "Collection"),
                  },
                  onValueChanged: (groupValue) {
                    // setState(() {
                    //   selectedRole = groupValue;
                    // }
                    // );
                  }))
        ],
      ),
    );
  }
}
