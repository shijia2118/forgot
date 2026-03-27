import 'package:check_off/widgets/common/bottom_sheet_container.dart';
import 'package:check_off/widgets/common/form/form_text_field.dart';
import 'package:check_off/widgets/common/primary_button.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class EditNicknameBottomSheet extends StatelessWidget {
  EditNicknameBottomSheet({super.key, this.nickname});

  final String? nickname;

  final _formKey = GlobalKey<FormBuilderState>();

  void onSaveTap() {
    final formState = _formKey.currentState;
    if (formState != null) {
      final validate = formState.saveAndValidate();

      if (!validate) return;

      final nickname = formState.value['name'];

      Get.back(result: nickname);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetContainer(
      showHeader: true,
      showFooter: true,
      headerTitle: 'profile.edit-nickname'.tr,
      footerButton: PrimaryButton(
        width: Get.width,
        text: 'button.save'.tr,
        onPressed: onSaveTap,
      ),
      enableDrag: false,
      content: FormBuilder(
        key: _formKey,
        initialValue: {'name': nickname},
        child: FormTextField(
          name: 'name',
          mandatory: true,
          label: 'profile.nickname'.tr,
          hint: 'profile.please-input-nickname'.tr,
          maxLength: 10,
          showCounter: true,
          autofocus: true,
        ).marginSymmetric(horizontal: 20.spMin, vertical: 25.spMin),
      ),
    );
  }
}
