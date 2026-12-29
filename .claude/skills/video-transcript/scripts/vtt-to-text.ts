// Turn WebVTT subtitles into plain text with one timestamp per minute.
// Usage: bun vtt-to-text.ts <dir-with-vtt> <out-dir>
import { mkdirSync, readdirSync } from "node:fs";
import { basename, join } from "node:path";

const [source, target] = process.argv.slice(2);
if (!source || !target) {
  console.error("usage: bun vtt-to-text.ts <dir-with-vtt> <out-dir>");
  process.exit(2);
}
mkdirSync(target, { recursive: true });

const clock = (seconds: number) =>
  `${Math.floor(seconds / 60)}:${String(seconds % 60).padStart(2, "0")}`;

for (const name of readdirSync(source)
  .filter((file) => file.endsWith(".vtt"))
  .sort()) {
  const chunks: string[] = [];
  let buffer: string[] = [];
  let start = 0;
  let now = 0;
  let previous = "";
  for (const raw of (await Bun.file(join(source, name)).text()).split("\n")) {
    const cue = raw.match(/^(\d\d):(\d\d):(\d\d)\.\d+ -->/);
    if (cue) {
      now = Number(cue[1]) * 3600 + Number(cue[2]) * 60 + Number(cue[3]);
      continue;
    }
    if (/^(WEBVTT|Kind:|Language:)/.test(raw)) continue;
    const line = raw.replace(/<[^>]+>/g, "").trim();
    // Automatic captions repeat each line while it scrolls.
    if (!line || line === previous) continue;
    previous = line;
    if (buffer.length === 0) start = now;
    buffer.push(line);
    if (now - start >= 60) {
      chunks.push(`[${clock(start)}] ${buffer.join(" ")}`);
      buffer = [];
    }
  }
  if (buffer.length > 0) chunks.push(`[${clock(start)}] ${buffer.join(" ")}`);
  const out = join(target, `${basename(name, ".vtt")}.txt`);
  await Bun.write(out, `${chunks.join("\n")}\n`);
  console.log(out);
}
