import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";

class MyTaskTileWidget extends StatefulWidget {
  BoxConstraints constraints;
  Color tileColor;
  MyTaskTileWidget(
      {super.key, required this.constraints, required this.tileColor});

  @override
  State<MyTaskTileWidget> createState() => _MyTaskTileWidgetState();
}

class _MyTaskTileWidgetState extends State<MyTaskTileWidget> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: widget.tileColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      child: SizedBox(
        width: ((widget.constraints.maxWidth - 30) / 4),
        child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            color: AppColors.primaryBlack,
            margin: const EdgeInsets.only(bottom: 5.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 6, right: 6, top: 8),
                  child: Text(
                    "₹XX.XX L",
                    style: TextStyle(
                        fontSize: Constants.kSize10,
                        color: AppColors.primaryWhite),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 6, right: 6, bottom: 8, top: 5),
                  child: Text(
                    "cashToBeDeposited",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: Constants.kSize10,
                        color: AppColors.primaryWhite),
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
