import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/models/check_record_table_row.dart';
import 'package:check_off/utils/common.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CheckHistoryTable extends StatelessWidget {
  final List<CheckRecordTableRow> rows;
  final void Function(int recordId) onDelete;

  const CheckHistoryTable({
    super.key,
    required this.rows,
    required this.onDelete,
  });

  Widget _buildHeader() {
    return Container(
      color: AppColors.primary,
      child: Row(
        children: [
          _HeaderCell('profile.record-time'.tr, width: 100.spMin),
          _HeaderCell('items.tap-water'.tr, width: 100.spMin),
          _HeaderCell('items.power'.tr),
          _HeaderCell('items.gas'.tr),
          _HeaderCell('items.id-card'.tr),
          _HeaderCell('items.wallet'.tr),
          _HeaderCell('items.keys'.tr),
          _HeaderCell('profile.delete'.tr, width: 80.spMin),
        ],
      ),
    );
  }

  Widget _buildRow(CheckRecordTableRow row) {
    final timeText = CommonHelper.displayDate(
      row.createTime,
      format: 'MM-dd HH:mm',
    );

    return Container(
      height: 45.spMin,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.lightGrey)),
      ),
      child: Row(
        children: [
          _BodyCell(timeText, width: 100.spMin),
          _StatusCell(row.tapWater, width: 100.spMin),
          _StatusCell(row.power),
          _StatusCell(row.gas),
          _StatusCell(row.idCard),
          _StatusCell(row.wallet),
          _StatusCell(row.keys),

          SizedBox(
            width: 80.spMin,
            child: IconButton(
              onPressed: () => onDelete(row.recordId),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.delete_outline, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 15.spMin),

      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGrey),
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Column(
          children: [_buildHeader(), ...rows.map((e) => _buildRow(e))],
        ),
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;
  final double? width;

  const _HeaderCell(this.text, {this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 60.spMin,
      height: 45.spMin,
      alignment: Alignment.center,
      child: BaseText(text, bold: true, fontSize: 14, color: Colors.white),
    );
  }
}

class _BodyCell extends StatelessWidget {
  final String text;
  final double? width;

  const _BodyCell(this.text, {this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 60.spMin,
      height: 45.spMin,
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, color: Color(0xFF475569)),
      ),
    );
  }
}

class _StatusCell extends StatelessWidget {
  final bool checked;
  final double? width;

  const _StatusCell(this.checked, {this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 60.spMin,
      height: 45.spMin,
      alignment: Alignment.center,
      child: Icon(
        checked ? Icons.check_circle : Icons.cancel_outlined,
        color: checked ? AppColors.green : AppColors.grey,
        size: 20,
      ),
    );
  }
}
