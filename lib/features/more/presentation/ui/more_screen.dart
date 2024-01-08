import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:network_logger/network_logger.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";

class MoreScreen extends StatefulWidget {
  const MoreScreen({Key? key}) : super(key: key);

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  @override
  void initState() {
    super.initState();
    showActionBottomSheet(context);
    NetworkLoggerOverlay.attachTo(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          "More",
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Text("Clear Cache"),
                Center(
                  child: Switch(
                    value: false,
                    onChanged: (value) {
                      //  print(value);
                    },
                    activeTrackColor: Colors.lightGreenAccent,
                    activeColor: Colors.green,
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

void showActionBottomSheet(BuildContext context) {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15), topRight: Radius.circular(15)),
    ),
    context: context,
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(Constants.kSize20),
        child: Wrap(
          runSpacing: Constants.kPadding56,
          children: [
            Text(
              kUtilities,
              style: TextStyle(
                  fontSize: Constants.kSize16, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    if( loggedInUserEmail?.isNotEmpty == true) {
                      collectionGlobalNavigatorKey.currentState
                          ?.push(MaterialPageRoute(builder: (context) {
                        return RaiseATicketScreen();
                      }));
                    } else {
                      CommonUtils.openHelpdeskUrl();
                    }
                  },
                  child: Container(
                      margin: const EdgeInsets.all(Constants.kSize38),
                      padding: const EdgeInsets.all(Constants.kSize10),
                      color: Colors.lightBlue.shade50,
                      decoration: BoxDecoration(border: Border.all()),
                      //       <--- BoxDecoration here
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.support_agent, size: Constants.kSize32),
                            Text(
                              kHelpdesk,
                              style: TextStyle(
                                color: AppColors.primaryDarkGrey,
                              ),
                            )
                          ],
                        ),
                      )),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                      margin: const EdgeInsets.all(Constants.kSize38),
                      padding: const EdgeInsets.all(Constants.kSize10),
                      decoration: BoxDecoration(border: Border.all()),
                      //       <--- BoxDecoration here
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.file_upload_outlined,
                                size: Constants.kSize32),
                            Text(
                              kUploadDebug,
                              style: TextStyle(
                                color: AppColors.primaryDarkGrey,
                              ),
                            )
                          ],
                        ),
                      )),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                      margin: const EdgeInsets.all(Constants.kSize38),
                      padding: const EdgeInsets.all(Constants.kSize10),
                      decoration: BoxDecoration(border: Border.all()),
                      //       <--- BoxDecoration here
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.power_settings_new,
                                size: Constants.kSize32),
                            Text(
                              kLogout,
                              style: TextStyle(
                                color: AppColors.primaryDarkGrey,
                              ),
                            )
                          ],
                        ),
                      )),
                ),
              ],
            )
          ],
        ),
      );
    },
  );
}
