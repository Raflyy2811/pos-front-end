import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/app.dart';
import 'package:pos_flutter/core/storage/server_config_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init storage
  await ServerConfigStorage.instance.init();

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
