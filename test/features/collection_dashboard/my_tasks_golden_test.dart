import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/my_task_tile_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  final tileColors = [
    Color(0xffD97383),
    Color(0xffE29FAC),
    Color(0xffFFD6DE),
  ];

  testGoldens(
    "Home MyTask Header",
        (tester) async {
      builder
        ..addScenario(
            "My Task List",
            Container(
                width: 400,
                height: 100,
                child:LayoutBuilder(
                  builder: (context, constraints) {
                    return SizedBox(
                      height: 90,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          final tileColor = tileColors[index];
                          return MyTaskTileWidget(
                            constraints: constraints,
                            tileColor: tileColor,
                          );
                        },
                      ),
                    );
                  },
                )
            )
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "home_mytask_golden");
    },
  );
}
