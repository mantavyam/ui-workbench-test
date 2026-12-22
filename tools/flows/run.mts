// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Mantavyam Studios

/**
 * Runs one flow on its own, with hot reload, on a phone, emulator or Chrome.
 * No website and no web build: the fastest way to build screens.
 *
 *   bun run flow:run                                  # asks which flow
 *   bun run flow:run account-management/logging-in    # that flow
 *   bun run flow:run account-management/logging-in --web   # in Chrome
 *   bun run flow:run <flow> -- -d emulator-5554       # more `flutter run` options
 *
 * In the terminal: r = hot reload, R = restart the flow, q = quit.
 * See it on the website any time with `bun run dev`.
 */
import { intro, note } from "@clack/prompts";

import { anyChromium } from "../lib/browsers.mts";
import { hasFlag, interactive, positionals } from "../lib/cli.mts";
import { RUNTIME } from "../lib/paths.mts";
import { pickFlow } from "./pick.mts";
import { syncFlows } from "./sync.mts";

syncFlows({ quiet: true });
if (interactive()) {
  intro("Run a flow");
}
const { category, flow } = await pickFlow(
  positionals()[0],
  "Which flow do you want to run?"
);
const key = `${category.slug}/${flow.slug}`;
const passthrough = process.argv.includes("--")
  ? process.argv.slice(process.argv.indexOf("--") + 1)
  : [];
const device = hasFlag("web") ? ["-d", "chrome"] : [];
// Flutter looks for Chrome in its standard place only; point it at any
// installed Chrome (beta, dev, canary), Edge or Brave instead.
const chrome = process.env.CHROME_EXECUTABLE ?? anyChromium();

note(
  [
    `Flow      ${flow.title} (${key})`,
    `Edit      apps/runtime/lib/flows/${category.folder}/${flow.folder}/`,
    "",
    "When it's running, save a file, then in this terminal:",
    "  r   hot reload: your change appears in about a second",
    "  R   hot restart: start the flow again from its first screen",
    "  q   quit",
    "",
    "Editors with the Flutter extension hot-reload on save.",
    "The website isn't built here. To see it there: bun run dev",
  ].join("\n"),
  "Running on its own"
);

const env: Record<string, string | undefined> = { ...process.env };
if (chrome) {
  env.CHROME_EXECUTABLE = chrome;
}
const child = Bun.spawn(
  [
    "flutter",
    "run",
    "-t",
    "lib/main.dart",
    `--dart-define=FLOW=${key}`,
    ...device,
    ...passthrough,
  ],
  {
    cwd: RUNTIME,
    env,
    stdin: "inherit",
    stdout: "inherit",
    stderr: "inherit",
  }
);
process.on("SIGINT", () => {});
process.exit(await child.exited);
