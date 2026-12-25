import 'package:docmind/Auth/presentation/views/register.dart';
import 'package:docmind/Auth/presentation/views/sign_up_view.dart';
import 'package:docmind/core/utlis/routes_name.dart';
import 'package:docmind/home/presentation/views/home_view.dart';
import 'package:docmind/splash_feature/presentation/view/splash_view.dart';
import 'package:docmind/summary/presentation/views/summary_view.dart';
import 'package:docmind/upload/presentation/views/upload_view.dart';
import 'package:flutter/material.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case RoutesName.splashScreen:
      return MaterialPageRoute(
        builder: (_) => const SplashView(),
        settings: settings,
      );
    case RoutesName.registerScreen:
      return MaterialPageRoute(
        builder: (_) => const RegisterView(),
        settings: settings,
      );
      case RoutesName.loginScreen:
      return MaterialPageRoute(
        builder: (_) => const SignInView(),
        settings: settings,
      );
      case RoutesName.homeScreen:
      return MaterialPageRoute(
        builder: (_) => const HomeView(),
        settings: settings,
      );
       case RoutesName.uploadScreen:
      return MaterialPageRoute(
        builder: (_) => const UploadView(),
        settings: settings,
      );
       case RoutesName.summaryScreen:
      return MaterialPageRoute(
        builder: (_) => const SummaryView(),
        settings: settings,
      );
    default:
      return MaterialPageRoute(
        builder: (_) =>
            const Scaffold(body: Center(child: Text('Page not found'))),
        settings: settings,
      );
  }
}
