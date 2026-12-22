// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Mantavyam Studios

import 'package:material_ui/material_ui.dart';

import 'package:enterprise_ui_playground/catalogue/catalogue.dart';
import 'package:enterprise_ui_playground/catalogue/flow_reset_scope.dart';

/// Lists every flow by category (drafts included and marked), or runs one
/// [flow] on its own when given.
class LauncherApp extends StatelessWidget {
  const LauncherApp({super.key, this.flow});

  /// Run only this flow, without the list (`bun run flow:run`).
  final FlowEntry? flow;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flows',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      darkTheme: ThemeData(useMaterial3: true, brightness: Brightness.dark),
      // Packages still on package:flutter/material.dart read the theme
      // through the bridge, as in the site embed.
      // ignore: deprecated_member_use
      builder: (context, child) => MaterialUiCompatibilityBridge(child: child!),
      home: flow == null ? const LauncherScreen() : SingleFlow(flow: flow!),
    );
  }
}

class LauncherScreen extends StatelessWidget {
  const LauncherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = flowCategories;
    return Scaffold(
      appBar: AppBar(title: const Text('Flows')),
      body: categories.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No flows yet.\nRun `bun run flow:new` to add the first one.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView(
              children: [
                for (final category in categories) ...[
                  ListTile(
                    title: Text(
                      category.title,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    dense: true,
                  ),
                  for (final flow in category.flows)
                    ListTile(
                      title: Text(flow.title),
                      trailing: flow.draft
                          ? const Chip(label: Text('Draft'))
                          : const Icon(Icons.chevron_right),
                      onTap: () => openFlow(context, flow),
                    ),
                  const Divider(),
                ],
              ],
            ),
    );
  }
}

/// One flow as the whole app. [FlowResetScope.reset] goes back to its first
/// screen and rebuilds it.
class SingleFlow extends StatefulWidget {
  const SingleFlow({super.key, required this.flow});

  final FlowEntry flow;

  @override
  State<SingleFlow> createState() => _SingleFlowState();
}

class _SingleFlowState extends State<SingleFlow> {
  var _run = 0;

  void _reset() {
    Navigator.of(context).popUntil((route) => route.isFirst);
    setState(() => _run++);
  }

  @override
  Widget build(BuildContext context) {
    return FlowResetScope(
      reset: _reset,
      child: KeyedSubtree(
        key: ValueKey(_run),
        child: Builder(builder: widget.flow.builder),
      ),
    );
  }
}

/// Pushes [flow] full screen. Back from its first screen returns here;
/// [FlowResetScope.reset] restarts it.
void openFlow(BuildContext context, FlowEntry flow) {
  final navigator = Navigator.of(context);
  void reset() {
    navigator.popUntil((route) => route.isFirst);
    openFlow(navigator.context, flow);
  }

  navigator.push(
    MaterialPageRoute<void>(
      settings: RouteSettings(name: flow.slug),
      builder: (context) => FlowResetScope(
        reset: reset,
        child: Builder(builder: flow.builder),
      ),
    ),
  );
}
