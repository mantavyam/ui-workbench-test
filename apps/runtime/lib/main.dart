// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Mantavyam Studios

import 'package:material_ui/material_ui.dart';

import 'package:enterprise_ui_playground/catalogue/catalogue.dart';
import 'package:enterprise_ui_playground/launcher/launcher_app.dart';

/// `<category>/<flow>` to run on its own, set by `bun run flow:run`
/// (`--dart-define=FLOW=...`). Empty: the list of every flow.
const _flow = String.fromEnvironment('FLOW');

/// Runs flows on a phone, emulator or Chrome with hot reload (`flutter run`
/// or `bun run flow:run`). The website uses `lib/main_embed.dart` instead.
void main() {
  final parts = _flow.split('/');
  final flow = parts.length == 2 ? findFlow(parts[0], parts[1]) : null;
  runApp(LauncherApp(flow: flow));
}
