import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:network_logger/network_logger.dart";
import "package:dls/widgets/appbar/new_dashboard_appbar_widget.dart";

class MoreScreen extends StatefulWidget {
  const MoreScreen({Key? key}) : super(key: key);

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  @override
  void initState() {
    super.initState();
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
