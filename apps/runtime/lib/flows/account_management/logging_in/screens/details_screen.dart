// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Test Beginner

import 'package:material_ui/material_ui.dart';

import 'package:enterprise_ui_playground/catalogue/flow_reset_scope.dart';

/// The second screen. Add one file per screen in this folder.
class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('The flow continues here.'),
              const Spacer(),
              // The last screen of a flow usually restarts it.
              FilledButton(
                onPressed: () {
                  final scope = FlowResetScope.maybeOf(context);
                  if (scope != null) {
                    scope.reset();
                  } else {
                    Navigator.of(context).pop();
                  }
                },
                child: const Text('Done'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
