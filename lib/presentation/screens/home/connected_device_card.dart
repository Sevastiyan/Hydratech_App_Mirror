// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:flex_sense/presentation/widgets/commons/button/filled_button.dart';
import 'package:flex_sense/resources/colors/app_colors.dart';
import 'package:flex_sense/resources/images/app_images.dart';
import 'package:flex_sense/resources/strings/app_strings.dart';
import 'package:flex_sense/resources/styles/app_text_style.dart';

enum ConnectedCardState {
  notConnected,
  connected,
}

class ConnectedDeviceCard extends StatelessWidget {
  final String? deviceName;
  final String? deviceAddress;
  final String? hwVersion;
  final String? fwVersion;
  final String? batteryLevel;
  final bool isCharging;
  final VoidCallback? onPressed;
  final ConnectedCardState state;

  const ConnectedDeviceCard({
    Key? key,
    this.deviceName,
    this.deviceAddress,
    this.hwVersion,
    this.fwVersion,
    this.batteryLevel,
    this.isCharging = false,
    this.onPressed,
    this.state = ConnectedCardState.connected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey1, width: 2),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: _buildDeviceInfo(),
    );
  }

  Widget _buildDeviceInfo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(right: 8),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Image.asset(
                  AppImages.feetSensor,
                  height: 30,
                  width: 30,
                  color: AppColors.semanticBlue,
                ),
              ),
              _buildCardStatus(),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                deviceName ?? AppStrings.unknownDevice,
                style: AppTextStyles.bold(color: AppColors.blackSecondary),
              ),
              Text(
                deviceAddress ?? AppStrings.unknownDevice,
                style: AppTextStyles.regular(color: AppColors.blackSecondary),
              ),
              // Text(
              //   '${AppStrings.fwVersion}: ${fwVersion ?? '-'}',
              //   style: AppTextStyles.regular(color: AppColors.blackSecondary, fontSize: 14),
              // ),
              // Text(
              //   '${AppStrings.hwVersion}: ${hwVersion ?? '-'}',
              //   style: AppTextStyles.regular(color: AppColors.blackSecondary, fontSize: 14),
              // ),
              // Row(
              //   children: [
              //     Image.asset(
              //       isCharging ? AppImages.icBatteryCharging : AppImages.icBattery,
              //       height: 16,
              //       width: 16,
              //     ),
              //     Text(
              //       ' : ${batteryLevel ?? '-'}',
              //       style: AppTextStyles.regular(color: AppColors.blackSecondary, fontSize: 14),
              //     ),
              //   ],
              // )
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 4),
          child: RotatedBox(
            quarterTurns: 2,
            child: Icon(
              Icons.arrow_back_ios,
              color: AppColors.greyScale,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCardStatus() {
    switch (state) {
      case ConnectedCardState.notConnected:
        return Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: AppColors.neutral4,
            shape: BoxShape.circle,
          ),
        );
      case ConnectedCardState.connected:
        return Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: AppColors.semanticGreen,
            shape: BoxShape.circle,
          ),
        );
    }
  }
}
