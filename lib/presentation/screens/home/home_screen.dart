import 'dart:async';

import 'package:flex_sense/data/di/service_locator.dart';
import 'package:flex_sense/plugin/ble_state/ble_state_plugin.dart';
import 'package:flex_sense/presentation/screens/home/home_screen_bloc.dart';
import 'package:flex_sense/presentation/widgets/app_bar/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _bloc = serviceLocator.get<HomeScreenBloc>();
  StreamSubscription? _bleStateSubscription;

  @override
  void initState() {
    _bleStateSubscription = BleStatePlugin.listenEvent().listen((event) {
      print('HomeScreen BleStatePlugin.listenEvent event: $event');
    });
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
          titleWidget: Text('Home screen'),
        ),
        body: Container(
          child: Column(
            children: [
              Container(
                height: 32,
              ),
              Text('Home Screen'),
              FilledButton(
                onPressed: () async {
                  final isEnabled = await BleStatePlugin.isBleEnable();
                  print('isEnabled: $isEnabled');
                },
                child: Text('Get BT State'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
