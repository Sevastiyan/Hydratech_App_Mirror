import 'dart:async';

import 'package:flex_sense/data/di/service_locator.dart';
import 'package:flex_sense/plugin/ble_state/ble_state_plugin.dart';
import 'package:flex_sense/presentation/screens/home/home_screen_bloc.dart';
import 'package:flex_sense/presentation/widgets/app_bar/custom_app_bar.dart';
import 'package:flex_sense/resources/colors/app_colors.dart';
import 'package:flex_sense/resources/images/app_images.dart';
import 'package:flex_sense/resources/strings/app_strings.dart';
import 'package:flex_sense/resources/styles/text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _bloc = serviceLocator.get<HomeScreenBloc>();

  @override
  void initState() {

    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: CustomAppBar(
          titleWidget: Text(AppStrings.home),
        ),
        body: _buildEmptyDevicesUI(context),
      ),
    );
  }

  Widget _buildEmptyDevicesUI(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 32,
        ),
        Text(
          AppStrings.noDevice,
          style: TextStylesApp.bold(
            color: AppColors.black1,
            fontSize: 20,
          ),
        ),
        Image.asset(
          AppImages.emptyDevice,
          width: MediaQuery.of(context).size.width * 0.65,
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.primaryBase),
          onPressed: () async {
            final isEnabled = await BleStatePlugin.isBleEnable();
            print('isEnabled: $isEnabled');
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(AppStrings.addDevice),
              const SizedBox(width: 8),
              const Icon(Icons.add),
            ],
          ),
        ),
      ],
    );
  }
}
