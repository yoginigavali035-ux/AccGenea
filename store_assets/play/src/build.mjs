// Builds the Google Play images for AccGenea with headless Microsoft Edge.
//   flutter test store_assets/play/shots/real_screens_test.dart   (app screens)
//   node store_assets/play/src/build.mjs [part of a name]          (images)
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import { spawn, spawnSync } from 'node:child_process';
import { fileURLToPath, pathToFileURL } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const out = path.resolve(here, '..');
const root = path.resolve(here, '../../..');
const EDGE = 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe';
const url = (...p) => pathToFileURL(path.join(...p)).href;
const logo = url(root, 'assets/images/accgenea_logo.png');

const page = (w, h, css, body) => `<!DOCTYPE html><meta charset="utf-8"><style>
@font-face{font-family:I;font-weight:500;src:url("${url(here, 'fonts/Inter-Medium.ttf')}")}
@font-face{font-family:I;font-weight:700;src:url("${url(here, 'fonts/Inter-Bold.ttf')}")}
@font-face{font-family:F;font-weight:100 900;src:url("${url(root, 'assets/fonts/Fraunces.ttf')}")}
*{box-sizing:border-box;margin:0}
body{width:${w}px;height:${h}px;overflow:hidden;position:relative;font-family:I;color:#fff;
  background:linear-gradient(160deg,#04352F,#064E46 55%,#0A5C4E)}
/* The badge is a 1168 px circle at (33.5, 21) in the 1254 px file. */
.badge{border-radius:50%;background:url("${logo}") no-repeat}
${css}</style><body>${body}`;
const badge = (d) => `width:${d}px;height:${d}px;background-size:${1254 * d / 1168}px auto;background-position:${-33.5 * d / 1168}px ${-21 * d / 1168}px`;

const shot = ([, tag, a, b, sub, screen, dark = true]) => page(1080, 1920, `
.ring{position:absolute;right:-420px;top:-430px;width:980px;height:980px;border-radius:50%;border:2px solid rgba(236,201,107,.14)}
.hdr{position:absolute;left:50px;right:50px;top:92px;text-align:center}
.tag{display:inline-block;padding:13px 30px;border-radius:99px;border:2px solid rgba(236,201,107,.5);color:#ECC96B;font-size:26px;font-weight:700;letter-spacing:.15em}
h1{margin-top:30px;font-size:84px;line-height:1.08;font-weight:700;letter-spacing:-.028em}h1 em{display:block;font-style:normal;color:#ECC96B}
p{margin-top:28px;font-size:34px;font-weight:500;color:rgba(235,245,238,.85)}
.phone{position:absolute;left:150px;top:496px;width:780px;height:1720px;padding:24px;border-radius:112px;background:#0A0D0C;box-shadow:0 0 0 3px #34413A,0 50px 110px rgba(0,0,0,.45)}
.screen{position:relative;width:732px;height:1672px;border-radius:88px;overflow:hidden;background:#FAF8F1}
.screen img{display:block;width:732px}
.st{position:absolute;left:66px;right:62px;top:20px;display:flex;justify-content:space-between;font-size:27px;font-weight:700;color:${dark ? '#fff' : '#17201B'}}
.cam{position:absolute;left:350px;top:20px;width:33px;height:33px;border-radius:50%;background:#040605}`,
`<div class="ring"></div><div class="hdr"><span class="tag">${tag}</span><h1>${a}<em>${b}</em></h1><p>${sub}</p></div>
<div class="phone"><div class="screen"><img src="${url(out, 'shots/raw', screen + '.png')}">
<div class="st"><span>10:05</span><svg width="100" height="28" viewBox="0 0 100 28" fill="currentColor"><path d="M1 24h4v-5H1zM8 24h4v-9H8zM15 24h4V9h-4zM22 24h4V4h-4zM46 24 33 9a19 19 0 0 1 26 0z"/><rect x="66" y="6" width="30" height="17" rx="4" fill="none" stroke="currentColor" stroke-width="2.2"/><rect x="69.5" y="9.500" width="20" height="10" rx="2"/></svg></div><div class="cam"></div></div></div>`);

// The order here is the upload order.
const SHOTS = [
  ['01_family_tree', 'FAMILY TREE', 'Your whole family', 'in one tree', 'Every generation, clearly connected', 'tree'],
  ['02_member', 'MEMBER PROFILE', 'Every relative', 'has a story', 'Dates, places and family links together', 'member'],
  ['03_add_relative', 'ADD RELATIVES', 'Grow your tree', 'step by step', 'Add parents, partners, siblings and children', 'add-relative'],
  ['04_vanshavali', 'VANSHAVALI', 'Your lineage,', 'by generation', 'A traditional generation-wise family record', 'vanshavali'],
  ['05_pdf', 'PRINT AND PDF', 'Print your', 'Vanshavali', 'Choose from five PDF layouts', 'pdf'],
  ['06_members_list', 'MEMBERS', 'Find anyone', 'in seconds', 'Search and filter your family list', 'list'],
  ['07_requests', 'JOIN REQUESTS', 'You approve', 'who joins', 'Accept or reject each request', 'requests'],
  ['08_languages', 'LANGUAGES', 'Use it in', 'your language', 'Choose from 23 languages', 'language'],
];

const feature = page(1024, 500, `
.r{position:absolute;right:-170px;top:-240px;width:560px;height:560px;border-radius:50%;border:44px solid rgba(236,201,107,.10)}
.badge{position:absolute;left:72px;top:80px;box-shadow:0 20px 50px rgba(0,0,0,.35)}
.t{position:absolute;left:466px;top:142px}h1{font:700 82px/1 F;color:#ECC96B}h1 span{color:#fff}
p{margin-top:24px;font-size:30px;line-height:1.4;font-weight:500;color:rgba(235,245,238,.92)}`,
`<div class="r"></div><div class="badge" style="${badge(340)}"></div>
<div class="t"><h1><span>Acc</span>Genea</h1><p>Preserving Families.<br>Connecting Generations.</p></div>`);

// Full square (Play rounds the corners), badge on the brand green.
const icon = page(512, 512, 'body{background:#064E46}.badge{position:absolute;left:16px;top:16px}',
  `<div class="badge" style="${badge(480)}"></div>`);

const jobs = [
  ['app-icon-512', icon, 512, 512, out],
  ['feature-graphic-1024x500', feature, 1024, 500, out],
  ...SHOTS.map((s) => [s[0], shot(s), 1080, 1920, path.join(out, 'phone_1080x1920')]),
];
for (const s of SHOTS) {
  if (!fs.existsSync(path.join(out, 'shots/raw', `${s[5]}.png`))) throw new Error(`Missing app screen: ${s[5]}`);
}
const only = process.argv.slice(2);
const work = fs.mkdtempSync(path.join(os.tmpdir(), 'accgenea-edge-'));
const queue = jobs.filter(([n]) => !only.length || only.some((o) => n.includes(o)));
let failed = false;
async function worker(id) {
  for (let job; (job = queue.shift());) {
    const [name, html, w, h, dir] = job;
    fs.mkdirSync(dir, { recursive: true });
    const file = path.join(work, `${name}.html`), png = path.join(dir, `${name}.png`);
    fs.writeFileSync(file, html);
    fs.rmSync(png, { force: true });
    await new Promise((done) => spawn(EDGE, ['--headless=new', '--disable-gpu', '--hide-scrollbars', '--no-first-run',
      '--allow-file-access-from-files', `--user-data-dir=${path.join(work, `p${id}`)}`, '--force-device-scale-factor=1',
      `--window-size=${w},${h}`, '--virtual-time-budget=3000', `--screenshot=${png}`, pathToFileURL(file).href],
      { stdio: 'ignore' }).on('close', done));
    // Play asks for a 32-bit icon; Edge writes 24-bit when nothing is transparent.
    if (name === 'app-icon-512' && fs.existsSync(png)) {
      const ps = `$ErrorActionPreference='Stop'; Add-Type -AssemblyName System.Drawing; $a=New-Object Drawing.Bitmap '${png}'; $b=New-Object Drawing.Bitmap 512,512,([Drawing.Imaging.PixelFormat]::Format32bppArgb); $g=[Drawing.Graphics]::FromImage($b); $g.DrawImage($a,0,0,512,512); $g.Dispose(); $a.Dispose(); $b.Save('${png}',[Drawing.Imaging.ImageFormat]::Png)`;
      const r = spawnSync('powershell', ['-NoProfile', '-Command', ps], { encoding: 'utf8' });
      if (r.status !== 0) throw new Error(r.stderr);
    }
    const b = fs.existsSync(png) ? fs.readFileSync(png) : null;
    const ok = b && b.readUInt32BE(16) === w && b.readUInt32BE(20) === h;
    failed ||= !ok;
    console.log(name, ok ? `${w}x${h} colour type ${b[25]} ${(b.length / 1024).toFixed(0)} KB` : 'FAILED');
  }
}
await Promise.all([worker(0), worker(1), worker(2)]);
fs.rmSync(work, { recursive: true, force: true, maxRetries: 5, retryDelay: 300 });
if (failed) process.exitCode = 1;
