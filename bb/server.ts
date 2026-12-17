import type { BbPluginApi } from "@get-bb/plugin-sdk";
import { readdir, readFile } from "node:fs/promises";
import { join, relative, sep } from "node:path";
import { fileURLToPath } from "node:url";

// Both the source entry and the built entry sit one level below the package.
const source = fileURLToPath(new URL("../plugins/dialog-db/", import.meta.url));

export default async function plugin(bb: BbPluginApi) {
  const assets = new Map<string, string>();
  for (const directory of ["skills", "shared"]) {
    const entries = await readdir(join(source, directory), {
      recursive: true,
      withFileTypes: true,
    });
    for (const entry of entries) {
      if (!entry.isFile()) continue;
      const path = join(entry.parentPath, entry.name);
      assets.set(relative(source, path).split(sep).join("/"), path);
    }
  }
  const paths = [...assets.keys()].sort();

  bb.cli.register({
    name: "dialog-db",
    summary: "Read a file from the installed Dialog DB skills.",
    commands: [{ name: "read", summary: "Print a skill or reference file", usage: "bb dialog-db read <path>" }],
    async run(argv) {
      const [command, name] = argv;
      const asset = assets.get(name);
      if (command !== "read" || argv.length !== 2 || !asset) {
        return { exitCode: 2, stderr: `Usage: bb dialog-db read <path>\n\n${paths.join("\n")}\n` };
      }
      return { exitCode: 0, stdout: await readFile(asset, "utf8") };
    },
  });

  bb.agents.registerTool({
    name: "dialog_db_read",
    description: "Read an installed Dialog DB skill or a reference file it uses.",
    instructions: [
      "For Dialog DB design-corpus work, load the matching skill. Use the native skill catalog when available, or call dialog_db_read with skills/<name>/SKILL.md.",
      "The workflows are explore for design discussions, specify for specifications, explain for explainers, define for glossary terms, and voice for writing and review.",
      "If a reference is outside the active skill directory or a Claude path variable is unavailable, read it with dialog_db_read or `bb dialog-db read <path>`. Paths are relative to the installed Dialog DB plugin root.",
      "Use shared/design-corpus.md for the corpus guide and skills/voice/SKILL.md for dialog-db:voice. Resolve local Markdown links within the directory of the file that contains them.",
      "Run skills/voice/check.sh on the draft's machine. Use the installed script if it is accessible there. Otherwise read it with the tool or CLI, save it to a temporary file on that machine, run it with sh, and remove the temporary file after preserving its exit status. If you have no shell on that machine, review the draft against skills/voice/check.md and report that the checker did not run.",
    ].join("\n"),
    parameters: {
      type: "object",
      properties: {
        path: { type: "string", enum: paths, description: "Path relative to the installed plugin root." },
      },
      required: ["path"],
      additionalProperties: false,
    },
    async execute(input) {
      const { path } = input as { path: string };
      const asset = assets.get(path);
      if (!asset) {
        return { isError: true, content: [{ type: "text", text: "Unknown Dialog DB skill file." }] };
      }
      return await readFile(asset, "utf8");
    },
  });
}
