// Run: node scripts/build-models.mjs (set OPENSCAD to override CLI discovery).
import { spawnSync } from 'node:child_process';
import { existsSync, mkdirSync, readFileSync, renameSync, rmSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { randomUUID } from 'node:crypto';

const root = fileURLToPath(new URL('../', import.meta.url));
const out = join(root, 'web', 'models');
const stage = join(out, `.build-${randomUUID()}`);
const source = readFileSync(join(root, 'absensi-taat-rev7.scad'), 'utf8');
const win = process.platform === 'win32';
const installed = win ? join(process.env.ProgramFiles || 'C:\\Program Files', 'OpenSCAD', 'openscad.com') : '/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD';
const cli = process.env.OPENSCAD || (existsSync(installed) ? installed : win ? 'openscad.com' : 'openscad');
const boards = [
  ['lcd', 'LCD', 'lcd'], ['esp32', 'ESP32', 'esp32'], ['rfid', 'RFID', 'rfid'],
  ['logic', 'Logic level converter', 'logic_level'], ['buzzer', 'Buzzer', 'buzzer'],
];

function run(call, file) {
  writeFileSync(join(stage, 'export.scad'), `use <model.scad>\n${call};\n`);
  const args = file.endsWith('.stl') ? ['--export-format', 'binstl'] : [];
  const result = spawnSync(cli, [...args, '-o', file, 'export.scad'], { cwd: stage, encoding: 'utf8' });
  if (result.error) throw result.error;
  if (result.status !== 0 || /^(WARNING|ERROR):/m.test(result.stderr)) throw Error(`${file}: ${result.stderr}`);
  if (file.endsWith('.stl')) {
    const data = readFileSync(join(stage, file));
    if (data.length <= 84 || data.length !== 84 + 50 * data.readUInt32LE(80)) throw Error(`Invalid STL: ${file}`);
  }
  if (file.endsWith('.echo')) return readFileSync(join(stage, file), 'utf8');
}

function hex(rgb) {
  const named = { white: '#ffffff', black: '#000000', gold: '#ffd700' };
  if (typeof rgb === 'string' && named[rgb]) return named[rgb];
  if (!Array.isArray(rgb) || rgb.length !== 3) throw Error(`Unsupported color: ${rgb}`);
  return '#' + rgb.map(v => Math.round(v * 255).toString(16).padStart(2, '0')).join('');
}

mkdirSync(stage, { recursive: true });
try {
  // Intercept SCAD's material calls in a build copy. OpenSCAD evaluates all
  // expressions and frames; each STL retains the original assembly origin.
  writeFileSync(join(stage, 'model.scad'), source.replace(/\bcolor\s*\(/g, 'export_material(') + `
module export_material(c) {
  if (is_undef($material)) echo("EXPORT_COLOR", c);
  else if (c == $material) children();
}
`);
  run('main_body()', 'body.stl');
  run('rear_cover()', 'cover.stl');
  const manifest = boards.map(([id, label, module]) => {
    const call = `${module}_pcb_preview()`;
    const log = run(call, 'palette.echo');
    const palette = new Set([...log.matchAll(/^ECHO: "EXPORT_COLOR", (.+)$/gm)].map(m => m[1].trim()));
    if (!palette.size) throw Error(`No materials: ${id}`);
    const parts = [...palette].map(value => {
      const color = hex(JSON.parse(value));
      const file = `${id}-${color.slice(1)}.stl`;
      run(`let($material = ${value}) ${call}`, file);
      return { file, color };
    });
    return { id, label, parts };
  });
  writeFileSync(join(stage, 'manifest.json'), JSON.stringify(manifest, null, 2) + '\n');
  for (const file of ['body.stl', 'cover.stl', ...manifest.flatMap(b => b.parts.map(p => p.file)), 'manifest.json']) {
    renameSync(join(stage, file), join(out, file));
  }
  console.log(`Exported body, cover and ${boards.length} boards to ${out}`);
} finally {
  rmSync(stage, { recursive: true, force: true });
}
