import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:medical_records/app/app_router.dart';
import 'package:medical_records/app/dependencies.dart';
import 'package:medical_records/app/flavors.dart';
import 'package:medical_records/app/themes/light_theme.dart';
import 'package:medical_records/app/themes/dark_theme.dart';
import 'package:medical_records/presentation/records/records_bloc.dart';

class MedicalRecordsApp extends StatelessWidget {
  const MedicalRecordsApp({super.key, required this.flavor});

  final Flavor flavor;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // One shared BLoC drives the list, detail, and form screens so that
    // add/edit/delete actions are reflected everywhere immediately.
    return BlocProvider<RecordsListBloc>(
      create: (_) => getIt<RecordsListBloc>()..add(RecordsLoadRequested()),
      child: MaterialApp.router(
        title: 'Medical Records',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: router,
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(
                MediaQuery.of(context).textScaler.scale(1.0).clamp(1.0, 2.0),
              ),
            ),
            child: child!,
          );
        },
      ),
    );
  }
}
