// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flex_sense/application/resource/colors/app_colors.dart';
import 'package:flex_sense/application/resource/fonts/app_font.dart';
import 'package:flex_sense/application/resource/styles/app_text_style.dart';
import 'package:flex_sense/presentation/navigation/app_navigation.dart';
import 'package:flex_sense/presentation/widgets/commons/app_bar/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:to_csv/to_csv.dart' as exportCSV;

class StoredDataBottomSheet extends StatefulWidget {
  final String? title;
  final List<dynamic> data;
  final bool isRollPitchYaw;

  const StoredDataBottomSheet({
    Key? key,
    this.title,
    required this.data,
    this.isRollPitchYaw = false,
  }) : super(key: key);

  @override
  State<StoredDataBottomSheet> createState() => _StoredDataBottomSheetState();
}

class _StoredDataBottomSheetState extends State<StoredDataBottomSheet> {
  final headers = ['Time', 'X', 'Y', 'Z'];

  void _setupListOfLists() async {
    List<List<String>> listOfLists = [];
    for (var i = 0; i < widget.data.length; i++) {
      final element = widget.data[i];
      final list = [
        element.time.toString(),
        widget.isRollPitchYaw ? element.roll.toString() : element.x.toString(),
        widget.isRollPitchYaw ? element.pitch.toString() : element.y.toString(),
        widget.isRollPitchYaw ? element.yaw.toString() : element.z.toString(),
      ];
      listOfLists.add(list);
    }

    await exportCSV.myCSV(
      headers,
      listOfLists,
      setHeadersInFirstRow: true,
    );
    print("exported");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leadingWidget: IconButton(
          icon: Icon(Icons.close, color: AppColors.black1),
          onPressed: () => AppNavigation.pop(context),
        ),
        titleWidget: Text(
          widget.title ?? 'Live Data',
          style: AppTextStyles.bold(color: AppColors.black1),
        ),
        actionButtons: [
          IconButton(
            icon: Icon(Icons.save_alt, color: AppColors.black1),
            onPressed: _setupListOfLists,
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                '${widget.data.length} latest samples',
                style: AppTextStyles.regular(color: AppColors.black1, fontSize: AppFontSize.s16),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.data.length,
                itemBuilder: (context, index) {
                  final element = widget.data[index];
                  return ListTile(
                    title: Text(
                      'Time: ${element.time}\nX: ${widget.isRollPitchYaw ? element.roll : element.x}, Y: ${widget.isRollPitchYaw ? element.pitch : element.y}, Z: ${widget.isRollPitchYaw ? element.yaw : element.z}',
                      style:
                          AppTextStyles.regular(color: AppColors.black1, fontSize: AppFontSize.s16),
                    ),
                    shape: Border.all(color: AppColors.black1),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
