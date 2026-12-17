import type { BbPluginApi } from "@get-bb/plugin-sdk";
import { readFile } from "node:fs/promises";

// Both the source entry and the built entry sit one level below the package.
const source = new URL("../plugins/dialog-db/", import.meta.url);
const assets = new Map([
  ["design-corpus", new URL("shared/design-corpus.md", source)],
  ["voice", new URL("skills/voice/SKILL.md", source)],
  ["voice-check", new URL("skills/voice/check.sh", source)],
  ["voice-checklist", new URL("skills/voice/check.md", source)],
  ["voice-credits", new URL("skills/voice/CREDITS.md", source)],
]);

export default function plugin(bb: BbPluginApi) {
  const usage = `bb dialog-db read <${[...assets.keys()].join("|")}>`;
  bb.cli.register({
    name: "dialog-db",
    summary: "Read a shared file from the installed Dialog DB skills.",
    commands: [{ name: "read", summary: "Print a shared file", usage }],
    async run(argv) {
      const [command, name] = argv;
      const asset = assets.get(name);
      if (command !== "read" || argv.length !== 2 || !asset) {
        return { exitCode: 2, stderr: `Usage: ${usage}\n` };
      }
      return { exitCode: 0, stdout: await readFile(asset, "utf8") };
    },
  });

  bb.agents.contributeInstructions(() => [
    "When using Dialog DB skills in a BB thread, use the skill's own directory for its local references.",
    "If the Claude plugin paths are unavailable, use the installed plugin's shared files:",
    "- For `${CLAUDE_PLUGIN_ROOT}/shared/design-corpus.md`, run `bb dialog-db read design-corpus`.",
    "- For `dialog-db:voice`, load the `voice` skill or run `bb dialog-db read voice`. If its local references are unavailable, use `bb dialog-db read voice-checklist` for `check.md` and `bb dialog-db read voice-credits` for `CREDITS.md`.",
    "- For either path to the voice checker, use the script next to the loaded `voice` skill if that directory is available. Otherwise write `bb dialog-db read voice-check` to a temporary file. Only run `sh` on that file if the read succeeds. Pass the draft paths, preserve the checker's exit status, and remove the temporary file afterward.",
  ].join("\n"));
}
