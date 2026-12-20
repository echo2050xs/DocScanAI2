import 'package:flutter/material.dart';
import 'package:docscan_ai/app/app.dart';
import 'package:docscan_ai/core/services/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const ScanPdfApp());
}
