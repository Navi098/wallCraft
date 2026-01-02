import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemChrome, DeviceOrientation;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wallaper_app/utils/route_generator.dart' show RoutesGenerator;
import 'package:wallaper_app/utils/routes.dart' show Routes;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String initialRoute = await findInitialRoute();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((value) => runApp(MyApp(initialRoute)));
}


Future<String> findInitialRoute() async {
  String initialRoute = Routes.mainScreen;
  return initialRoute;
}

class MyApp extends StatelessWidget {
  late String initialRoute;
  MyApp(this.initialRoute,{super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context,constraints){
      return ScreenUtilInit(
        designSize: Size(constraints.maxWidth, constraints.maxHeight),
        builder: (context,child){
          return GetMaterialApp(
            defaultTransition: Transition.rightToLeft,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
            initialRoute: initialRoute,
            onGenerateRoute: RoutesGenerator.generateRoute,
            onGenerateInitialRoutes: (String initialRouteName) {
              return [
                RoutesGenerator.generateRoute(RouteSettings(name: initialRoute)),
              ];
            },
          );
        },
      );
    });
  }
}

