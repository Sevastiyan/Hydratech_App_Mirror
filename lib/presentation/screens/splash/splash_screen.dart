import 'package:flex_sense/presentation/screens/splash/splash_screen_bloc.dart';
import 'package:flex_sense/presentation/widgets/app_bar/custom_app_bar.dart';
import 'package:flex_sense/resources/images/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [
        SystemUiOverlay.top, // show Status Bar and hide Bottom Navigation Bar
      ],
    );
    context.read<SplashScreenBloc>().setUpAppConfiguration(context);
    super.initState();
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [
        SystemUiOverlay.top,
        SystemUiOverlay.bottom,
      ],
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _renderAppBar(),
      body: _renderBody(),
    );
  }

  CustomAppBar _renderAppBar() {
    return const CustomAppBar(
      backgroundColor: Colors.transparent,
      statusBarColor: Colors.transparent,
    );
  }

  Widget _renderBody() {
    return Container(
      margin: const EdgeInsets.only(bottom: kToolbarHeight),
      child: Center(
        child: SvgPicture.asset(AppImages.appLogo),
      ),
    );
  }
}
