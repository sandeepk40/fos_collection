import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../data/repository_impl/sso_repository_manager_impl.dart";
import "../../quick_links_widget_keys.dart";
import "../bloc/quick_links_bloc.dart";
import "../widget/quick_links_item_widget.dart";

class QuickLinksScreen extends StatelessWidget {
  QuickLinksScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuickLinksBloc(
          urlLauncherHelper: URLLauncherHelper(),
          ssoAuthRepository: SSOAuthRepositoryImpl()),
      child: QuickLinksScreenView(),
    );
  }
}

class QuickLinksScreenView extends StatefulWidget {
  const QuickLinksScreenView({super.key});

  @override
  State<QuickLinksScreenView> createState() => _QuickLinksScreenViewState();
}

class _QuickLinksScreenViewState extends State<QuickLinksScreenView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: QuickLinksWidgetKeys.scaffold,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.collectionCommonLocalization.quickLink,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [
                context.collectionCommonLocalization.helpdeskText,
              ],
              onItemSelected: (onItemSelected) {
                switch (onItemSelected) {
                  case 0:
                    {
                      collectionGlobalNavigatorKey.currentState
                          ?.push(MaterialPageRoute(
                            settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
                            builder: (context) {
                        return RaiseATicketScreen();
                      }));
                    }
                }
              }),
        ],
        leadingIcon: IconButton(
          key: QuickLinksWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
          ),
          onPressed: () {
            if (collectionGlobalNavigatorKey.currentState!.canPop()) {
              collectionGlobalNavigatorKey.currentState?.pop();
            }
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: Constants.kSize20),
        child: ListView(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            QuickLinksItemWidget(
              itemName: context.collectionCommonLocalization.sso,
              onIconPressed: () {
                context.read<QuickLinksBloc>().add(NavigateToSSO());
              },
            ),
            QuickLinksItemWidget(
              itemName: context.collectionCommonLocalization.yms,
              onIconPressed: () {
                context.read<QuickLinksBloc>().add(NavigateToYMS());
              },
            )
          ],
        ),
      ),
    );
  }
}
