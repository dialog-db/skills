import {
  cpSync,
  mkdirSync,
  readFileSync,
  readdirSync,
  rmSync,
  writeFileSync,
} from "node:fs";
import { join } from "node:path";
import { fileURLToPath } from "node:url";

const source = fileURLToPath(new URL("../plugins/dialog-db/", import.meta.url));
const target = fileURLToPath(new URL("../bb/skills/", import.meta.url));
const skills = join(source, "skills");
const voice = join(skills, "voice");
const corpus = join(source, "shared", "design-corpus.md");

function readSkill(directory) {
  const text = readFileSync(join(directory, "SKILL.md"), "utf8");
  const [, frontmatter, body] = text.match(/^---\n([\s\S]*?)\n---\n([\s\S]*)$/);
  return {
    frontmatter: frontmatter.replace(/\nallowed-tools:\n(?: {2}- [^\n]+\n?)+/, ""),
    body,
  };
}

function writeMarkdown(path, text) {
  if (/\$\{CLAUDE_/.test(text)) {
    throw new Error(`Unresolved Claude variable in ${path}`);
  }
  writeFileSync(path, text);
}

const voiceSkill = readSkill(voice);
const voiceGuide = voiceSkill.body.replace(
  /Run `sh "\$\{CLAUDE_SKILL_DIR\}\/check\.sh" FILE\.\.\.`\. Another skill runs it as\n   `sh "\$\{CLAUDE_PLUGIN_ROOT\}\/skills\/voice\/check\.sh" FILE\.\.\.`\./,
  "Run the bundled [check.sh](check.sh) with `sh`, passing each file to check.",
);

rmSync(target, { recursive: true, force: true });
mkdirSync(target, { recursive: true });

for (const entry of readdirSync(skills, { withFileTypes: true })) {
  if (!entry.isDirectory()) continue;
  const input = join(skills, entry.name);
  const output = join(target, entry.name);
  cpSync(input, output, { recursive: true });

  if (entry.name === "voice") {
    writeMarkdown(join(output, "SKILL.md"), `---\n${voiceSkill.frontmatter}\n---\n${voiceGuide}`);
    continue;
  }

  const { frontmatter, body } = readSkill(input);
  if (body.includes("${CLAUDE_PLUGIN_ROOT}/shared/design-corpus.md")) {
    cpSync(corpus, join(output, "design-corpus.md"));
  }
  if (body.includes("dialog-db:voice")) {
    const guideDirectory = join(output, "voice-guide");
    cpSync(voice, guideDirectory, {
      recursive: true,
      filter: (path) => path !== join(voice, "SKILL.md"),
    });
    writeMarkdown(join(guideDirectory, "guide.md"), voiceGuide.trimStart());
  }

  const portableBody = body
    .replaceAll("`${CLAUDE_PLUGIN_ROOT}/shared/design-corpus.md`", "[design-corpus.md](design-corpus.md)")
    .replaceAll("Load the `dialog-db:voice` skill.", "Read the [voice guide](voice-guide/guide.md).")
    .replaceAll("the check pass of the `dialog-db:voice` skill", "the check pass in the [voice guide](voice-guide/guide.md)");
  writeMarkdown(join(output, "SKILL.md"), `---\n${frontmatter}\n---\n${portableBody}`);
}
