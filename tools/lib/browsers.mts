// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Mantavyam Studios

/** Where installed Chromium-based browsers live, per system. */
import { existsSync } from "node:fs";
import os from "node:os";
import path from "node:path";

const env = (name: string) => process.env[name] ?? "";
const mac = (app: string) => [
  `/Applications/${app}.app/Contents/MacOS/${app}`,
  path.join(os.homedir(), `Applications/${app}.app/Contents/MacOS/${app}`),
];
const win = (...parts: string[]) =>
  ["PROGRAMFILES", "PROGRAMFILES(X86)", "LOCALAPPDATA"].map((root) =>
    path.win32.join(env(root), ...parts)
  );

export const EXECUTABLES: Record<string, Record<string, string[]>> = {
  chrome: {
    darwin: [
      ...mac("Google Chrome"),
      ...mac("Google Chrome Beta"),
      ...mac("Google Chrome Dev"),
      ...mac("Google Chrome Canary"),
    ],
    linux: [
      "/usr/bin/google-chrome",
      "/usr/bin/google-chrome-stable",
      "/usr/bin/google-chrome-beta",
      "/usr/bin/google-chrome-unstable",
    ],
    win32: [
      ...win("Google", "Chrome", "Application", "chrome.exe"),
      ...win("Google", "Chrome Beta", "Application", "chrome.exe"),
      ...win("Google", "Chrome Dev", "Application", "chrome.exe"),
    ],
  },
  edge: {
    darwin: mac("Microsoft Edge"),
    linux: ["/usr/bin/microsoft-edge", "/usr/bin/microsoft-edge-stable"],
    win32: win("Microsoft", "Edge", "Application", "msedge.exe"),
  },
  brave: {
    darwin: mac("Brave Browser"),
    linux: ["/usr/bin/brave-browser", "/usr/bin/brave", "/snap/bin/brave"],
    win32: win("BraveSoftware", "Brave-Browser", "Application", "brave.exe"),
  },
};
/** First installed browser of a kind (chrome, edge, brave), if any. */
export function installedBrowser(kind: string): string | undefined {
  return (EXECUTABLES[kind]?.[process.platform] ?? []).find((file) =>
    existsSync(file)
  );
}

/** Any installed Chromium-based browser, for Flutter's `-d chrome`. */
export const anyChromium = () =>
  installedBrowser("chrome") ??
  installedBrowser("edge") ??
  installedBrowser("brave");
