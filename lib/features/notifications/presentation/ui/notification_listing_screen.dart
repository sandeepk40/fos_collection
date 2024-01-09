import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:dls/colors/app_color.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "package:localization/localization.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../disposition/record_ptp/presentation/ui/components/textarea_with_character_count.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../widgets/offline_widget.dart";
import "../../domain/entities/notification_entity.dart";
import "../bloc/notification_bloc.dart";
import "component/un_read_notification_widget.dart";

class NotificationListingScreen extends StatelessWidget {
  const NotificationListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationBloc()..add(GetInitialValues()),
      child: NotificationListingScreenView(),
    );
  }
}

class NotificationListingScreenView extends StatefulWidget {
  const NotificationListingScreenView({Key? key}) : super(key: key);

  @override
  State<NotificationListingScreenView> createState() =>
      NotificationListingScreenViewState();
}

class NotificationListingScreenViewState
    extends State<NotificationListingScreenView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kNotification,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: BlocConsumer<NotificationBloc, NotificationState>(
            listener: (context, state) {
              if(state.networkStatus??false ){
                if(state.isNotificationItemClicked??false){
                navigateToTappedScreen(state.selectedNotification??NotificationEntity());
                }
              }
            },
            builder: (context, state) {
              if (state is NotificationState) {
                return Column(children: [
                  FutureBuilder<bool>(
                    future: NetworkConnectivityInfo().isConnected(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const SizedBox();
                      } else if (snapshot.hasError) {
                        return const SizedBox();
                      } else {
                        return snapshot.requireData
                            ? const SizedBox()
                            : OfflineWidget(localStorage: Storage.localManager);
                      }
                    },
                  ),
                  showListView(state)
                ],);
              } else {
                return Container();
              }
            }),
      ),
    );
  }

  void navigateToTappedScreen(NotificationEntity item){
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return AllocatedAccountsPage(
          allocatedAccountsActions:
          AllocatedAccountsActions(),hpaNumber: item.loanAccounts?.join(","));
    }));
  }

  Widget showListView(NotificationState state) {
    return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: state.notificationList.length,
        itemBuilder: (context, index) {
          return UnReadNotificationCardWidget(
              state.notificationList[index],
              onTap: (item) {
                context.read<NotificationBloc>().add(
                    UpdateReadStatus(item.notificationId??""));
              });
        });
  }
}
