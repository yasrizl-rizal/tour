import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tour/core/services/db.dart';
import 'package:tour/core/themes/themes.dart';
import 'package:tour/dependency_container.dart';
import 'package:tour/features/content/presentation/manager/content_bloc.dart';
import 'package:tour/features/content/presentation/pages/main_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  await DbService.instance.database;
  runApp(MultiBlocProvider(providers: [
    BlocProvider(
        create: (_) => ContentBloc(sl(), sl(), sl(), sl(), sl(), sl(), sl(),)),
  ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeManager.theme,
      home: MainPage(),
    );
  }
}
