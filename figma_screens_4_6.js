// ================================================================
// BLOCK 2 — Screens 4-6: Register, Language Selection, Loading
// ================================================================

;;

(async () => {

var W = 390, H = 844, PAD = 24;

var C = {
  primary:       [0.23, 0.51, 0.96],
  primaryLight:  [0.94, 0.96, 1.00],
  primaryMid:    [0.86, 0.93, 1.00],
  onPrimary:     [1.00, 1.00, 1.00],
  secondary:     [0.13, 0.77, 0.37],
  gray50:        [0.97, 0.98, 0.99],
  gray100:       [0.95, 0.96, 0.98],
  gray200:       [0.89, 0.91, 0.94],
  gray600:       [0.28, 0.34, 0.41],
  gray700:       [0.20, 0.21, 0.24],
  gray900:       [0.06, 0.09, 0.16],
};

function mk(name, x, y) {
  var f = figma.createFrame();
  f.name = name;
  f.resize(W, H);
  f.fills = [{ type: 'SOLID', color: { r: 1, g: 1, b: 1 } }];
  f.clipsContent = true;
  f.x = x; f.y = y;
  figma.currentPage.appendChild(f);
  return f;
}

function R(f, x, y, w, h, c, op, rad) {
  var r = figma.createRectangle();
  r.x = x; r.y = y; r.resize(w, h);
  r.fills = [{ type: 'SOLID', color: { r: c[0], g: c[1], b: c[2] } }];
  r.opacity = op !== undefined ? op : 1;
  r.cornerRadius = rad !== undefined ? rad : 0;
  f.appendChild(r);
  return r;
}

function T(f, text, x, y, sz, c, bold) {
  var t = figma.createText();
  t.characters = text;
  t.fontSize = sz;
  t.fontName = { family: 'Inter', style: bold ? 'Bold' : 'Regular' };
  t.fills = [{ type: 'SOLID', color: { r: c[0], g: c[1], b: c[2] } }];
  t.x = x; t.y = y;
  t.textAutoResize = 'HEIGHT';
  f.appendChild(t);
  return t;
}

function Cc(f, x, y, sz, c, op) {
  var c2 = figma.createEllipse();
  c2.x = x; c2.y = y; c2.resize(sz, sz);
  c2.fills = [{ type: 'SOLID', color: { r: c[0], g: c[1], b: c[2] } }];
  c2.opacity = op !== undefined ? op : 1;
  f.appendChild(c2);
  return c2;
}

await figma.loadFontAsync({ family: 'Inter', style: 'Regular' });
await figma.loadFontAsync({ family: 'Inter', style: 'Bold' });

// ── 4. REGISTER ────────────────────────────────────────────────
var f4 = mk('4_Register', 0, 0);
var hH = H/3.4;
R(f4, 0, 0, W, hH, C.primary, 1);
Cc(f4, W-90, hH-120, 100, C.primaryLight, 0.3);

T(f4, 'Hi user', PAD, hH-100, 20, C.onPrimary, false);
T(f4, 'Register', PAD, hH-74, 32, C.onPrimary, true);

// Username
R(f4, PAD, hH+16, W-PAD*2, 54, C.gray50, 1, 20);
R(f4, PAD, hH+16, W-PAD*2, 1, C.gray900, 1);
T(f4, 'Username', PAD+4, hH+24, 14, C.primary, false);
T(f4, 'Enter username', PAD+4, hH+46, 15, C.gray600, false);

// Email
R(f4, PAD, hH+90, W-PAD*2, 54, C.gray50, 1, 20);
R(f4, PAD, hH+90, W-PAD*2, 1, C.gray900, 1);
T(f4, 'Email', PAD+4, hH+98, 14, C.primary, false);
T(f4, 'Email or phone number', PAD+4, hH+120, 15, C.gray600, false);

// Password
R(f4, PAD, hH+164, W-PAD*2, 54, C.gray50, 1, 20);
R(f4, PAD, hH+164, W-PAD*2, 1, C.gray900, 1);
T(f4, 'Password', PAD+4, hH+172, 14, C.primary, false);
T(f4, '••••••••••', PAD+4, hH+194, 15, C.gray900, false);

// Sign Up button
R(f4, PAD, hH+238, W-PAD*2, 52, C.primary, 1, 20);
T(f4, 'Sign Up', W/2 - 36, hH+248, 16, C.onPrimary, true);

// Already have
T(f4, 'Already have an account?', W/2 - 104, hH+308, 13, C.gray600, false);
T(f4, 'Sign In', W/2+74, hH+308, 13, [0.55, 0.24, 0.94], true);

// ── 5. LANGUAGE SELECTION ─────────────────────────────────────
var f5 = mk('5_Language', W+48, 0);
R(f5, 0, 0, W, H/4+40, C.primary, 1, 30);
R(f5, 0, H/4+10, W, 30, C.primary, 1);
Cc(f5, W-60, -20, 150, C.primaryLight, 0.25);

T(f5, 'Học Tiếng Anh', W/2 - 100, H/4-48, 28, C.onPrimary, true);
T(f5, 'Không ngại khó', W/2 - 68, H/4-14, 16, C.gray200, false);

// English card (inner card)
R(f5, PAD+4, H/4+58, W-PAD*2-8, 100, C.primaryMid, 1, 18);
R(f5, PAD+8, H/4+62, W-PAD*2-16, 92, C.gray50, 1, 16);
// border top accent
R(f5, PAD+8, H/4+62, W-PAD*2-16, 4, C.secondary, 1);
T(f5, 'English', PAD+78, H/4+76, 22, C.gray900, true);
T(f5, 'For beginner', PAD+78, H/4+104, 14, C.gray600, false);
Cc(f5, W-96, H/4+76, 58, C.gray100, 1);
T(f5, '🇺🇸', W-83, H/4+88, 28, C.gray100, false);

// Coming soon cards
var langs = [
  { flag: '🇯🇵', name: 'Tiếng Nhật', sub: 'Coming soon...' },
  { flag: '🇰🇷', name: 'Tiếng Hàn', sub: 'Coming soon...' },
  { flag: '🇫🇷', name: 'Tiếng Pháp', sub: 'Coming soon...' },
];
for (var i = 0; i < langs.length; i++) {
  var ly = H/4+176 + i*72;
  R(f5, PAD, ly, W-PAD*2, 62, C.gray100, 1, 16);
  T(f5, langs[i].flag, PAD+14, ly+18, 24, C.gray600, false);
  T(f5, langs[i].name, PAD+50, ly+10, 16, C.gray600, true);
  T(f5, langs[i].sub, PAD+50, ly+32, 13, C.gray600, false);
}

// ── 6. RESOURCE DOWNLOADING ───────────────────────────────────
var f6 = mk('6_ResourceDownloading', (W+48)*2, 0);
R(f6, 0, 0, W, H, C.primary, 1);
Cc(f6, W/2-40, H/2-40, 80, C.primaryLight, 0.3);
Cc(f6, W/2-20, H/2-20, 40, C.onPrimary, 0.15);

T(f6, 'Đang đồng bộ dữ liệu...', W/2-105, H/2+60, 18, C.onPrimary, true);
T(f6, 'Vui lòng chờ', W/2-58, H/2+86, 14, C.gray200, false);

figma.currentPage.selection = [f4, f5, f6];
figma.viewport.scrollAndZoomIntoView([f4, f5, f6]);

})();
