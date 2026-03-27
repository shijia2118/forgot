import 'package:check_off/controllers/history_controller.dart';
import 'package:check_off/layouts/navigator_layout.dart';
import 'package:check_off/widgets/common/app_bar_title.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/infinite_list.dart';
import 'package:check_off/widgets/records/check_history_table.dart';
import 'package:check_off/widgets/records/date_select_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HistoryRecordsPage extends StatelessWidget {
  HistoryRecordsPage({super.key});

  final controller = Get.put(HistoryController());

  @override
  Widget build(BuildContext context) {
    return NavigatorLayout(
      showAppBar: true,
      showLeading: true,
      showNavBar: false,
      appBar: AppBarTitle(title: 'profile.outing-history'.tr),
      child: Column(
        children: [
          DateSelectSection(),

          Expanded(
            child: Obx(() {
              if (controller.rows.isEmpty && controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.rows.isEmpty) {
                return Center(child: BaseText('profile.no-records'.tr));
              }

              return InfiniteList(
                onNextLoad: controller.loadMore,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: CheckHistoryTable(
                        rows: controller.rows,
                        onDelete: (recordId) async {
                          await controller.deleteRecord(recordId);
                        },
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
