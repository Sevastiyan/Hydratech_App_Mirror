// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:flex_sense/presentation/widgets/commons/button/filled_button.dart';
import 'package:flex_sense/resources/colors/app_colors.dart';
import 'package:flex_sense/resources/images/app_images.dart';
import 'package:flex_sense/resources/strings/app_strings.dart';
import 'package:flex_sense/resources/styles/app_text_style.dart';

enum FoundDeviceCardType {
  found,
  connecting,
  connected,
}

class FoundDeviceCard extends StatelessWidget {
  final String? deviceName;
  final String? deviceAddress;
  final VoidCallback? onPressed;
  final FoundDeviceCardType type;

  const FoundDeviceCard({
    Key? key,
    this.deviceName,
    this.deviceAddress,
    this.onPressed,
    this.type = FoundDeviceCardType.found,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.grey1, width: 2),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildDeviceInfo(),
          _buildCardStatus(),
        ],
      ),
    );
  }

  Widget _buildDeviceInfo() {
    return Flexible(
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(4),
            child: Image.asset(
              AppImages.feetSensor,
              height: 30,
              width: 30,
              color: AppColors.semanticBlue,
            ),
          ),
          Expanded(
            child: Text(
              deviceName ?? deviceAddress ?? AppStrings.unknownDevice,
              style: AppTextStyles.regular(color: AppColors.blackSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardStatus() {
    switch (type) {
      case FoundDeviceCardType.found:
        return FilledButtonApp(
          label: AppStrings.connect,
          color: AppColors.semanticOrange,
          paddingButton: const EdgeInsets.all(8),
          onPressed: onPressed,
        );

      case FoundDeviceCardType.connecting:
        return CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.semanticOrange),
        );

      case FoundDeviceCardType.connected:
        return Icon(
          Icons.check_circle,
          color: AppColors.semanticGreen,
        );
    }
  }
}
