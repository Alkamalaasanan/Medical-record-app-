import 'package:flutter/material.dart';
import 'package:medical_records/app/app.dart';
import 'package:medical_records/app/dependencies.dart';
import 'package:medical_records/app/flavors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MedicalRecordsApp(flavor: Flavor.dev));
}
