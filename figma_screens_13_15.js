// ================================================================
// BLOCK 5 — Screens 13-15: Translator, Speaking Lesson, Settings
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
  secondaryLight:[0.94, 0.99, 0.96],
  onSecondary:   [1.00, 1.00, 1.00],
  tertiary:      [0.96, 0.62, 0.04],
  gray50:        [0.97, 0.98, 0.99],
  gray100:       [0.95, 0.96, 0.98],
  gray200:       [0.89, 0.91, 0.94],
  gray600:       [0.28, 0.34, 0.41],
  gray700:       [0.20, 0.21, 0.24],
  gray900:       [0.06, 0.09, 0.16],
  surface:       [0.12, 0.16, 0.23],
  error:         [0.94, 0.27, 0.27],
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

// ── 13. TRANSLATOR ────────────────────────────────────────────
var f13 = mk('13_Translator', 0, 0);

R(f13, 0, 0, W, H, C.primary, 1);
Cc(f13, W-60, -20, 140, C.primaryLight, 0.22);
T(f13, '🌐  Translator', W/2-62, 14, 24, C.onPrimary, true);

// Main content area
R(f13, PAD, 60, W-PAD*2, H-108, C.gray50, 1, 16);

// Language selectors
R(f13, PAD+8, 76, 80, 34, C.primary, 1, 8);
T(f13, '🇺🇸 EN', PAD+18, 84, 14, C.onPrimary, true);
Cc(f13, PAD+94, 84, 28, C.gray200, 1);
T(f13, '⇄', PAD+102, 86, 18, C.gray700, false);
R(f13, PAD+128, 76, 80, 34, C.gray100, 1, 8);
T(f13, '🇻🇳 VI', PAD+140, 84, 14, C.gray700, true);

// Source text input
R(f13, PAD+8, 124, W-PAD*2-16, 118, C.gray50, 1, 8);
R(f13, PAD+10, 126, W-PAD*2-20, 114, C.gray100, 1, 6);
R(f13, PAD+12, 128, W-PAD*2-24, 110, C.gray50, 1, 4);
T(f13, 'Type or speak...', PAD+16, 148, 16, C.gray600, false);
Cc(f13, PAD+16, 214, 36, C.primary, 1);
T(f13, '🎤', PAD+22, 220, 18, C.onPrimary, false);

// Translate button
Cc(f13, W/2-36, 260, 72, 36, C.primary, 1);
T(f13, 'Translate', W/2-40, 268, 14, C.onPrimary, true);

// Result box
R(f13, PAD+8, 310, W-PAD*2-16, 96, C.primaryMid, 1, 8);
R(f13, PAD+10, 312, W-PAD*2-20, 92, C.gray50, 1, 6);
T(f13, 'Xin chào, bạn khỏe không?', PAD+14, 328, 18, C.gray900, true);
T(f13, 'Hello, how are you?', PAD+14, 356, 14, C.gray600, false);
R(f13, W-72, 328, 40, 34, C.primary, 1, 17);
T(f13, '🔊', W-64, 334, 18, C.onPrimary, false);

// Quick phrases
T(f13, 'Quick phrases:', PAD+8, 422, 13, C.gray600, false);
var phrases = ['Hello', 'Thank you', 'Goodbye'];
for (var i = 0; i < phrases.length; i++) {
  R(f13, PAD+8+i*116, 444, 104, 32, C.primaryMid, 1, 16);
  T(f13, phrases[i], PAD+18+i*116, 452, 14, C.gray700, false);
}

// ── 14. SPEAKING LESSON ────────────────────────────────────────
var f14 = mk('14_SpeakingLesson', W+48, 0);

R(f14, 0, 0, W, 60, C.primary, 1);
T(f14, '←', 16, 14, 22, C.onPrimary, false);
T(f14, '🎤  Basic Greetings', W/2-86, 14, 20, C.onPrimary, true);

// Topic info
T(f14, 'Topic 1 / 8', PAD, 76, 13, C.gray600, false);
R(f14, PAD, 96, W-PAD*2, 4, C.gray200, 1, 2);
R(f14, PAD, 96, Math.round((W-PAD*2)*0.125), 4, C.secondary, 1, 2);

// Sentence card
R(f14, PAD, 116, W-PAD*2, 136, C.primaryMid, 1, 20);
T(f14, '"Hello, how are you?"', W/2-115, 134, 24, C.gray900, true);
T(f14, '[həˈloʊ, haʊ ɑːr juː]', W/2-78, 174, 15, C.gray600, false);
T(f14, 'Xin chào, bạn thế nào?', PAD+12, 204, 15, C.primary, true);

// Speaker button
Cc(f14, W/2-32, 248, 64, C.primary, 1);
T(f14, '🔊', W/2-20, 264, 28, C.onPrimary, false);
T(f14, 'Phát âm chuẩn', W/2-52, 322, 12, C.gray600, false);

// Mic section
T(f14, '🎤  Đến lượt bạn:', PAD, 338, 16, C.gray900, true);
R(f14, PAD, 368, W-PAD*2, 58, C.gray50, 1, 20);
T(f14, 'Nhấn micro để nói...', PAD+12, 388, 16, C.gray600, false);

// Mic button
Cc(f14, W/2-36, 440, 72, 72, C.error, 1);
T(f14, '🎤', W/2-20, 456, 32, C.onPrimary, false);
T(f14, 'Nhấn để nói', W/2-52, 520, 12, C.gray600, false);

// Success feedback
R(f14, PAD, 546, W-PAD*2, 50, C.secondaryLight, 1, 12);
R(f14, PAD+2, 548, W-PAD*2-4, 46, C.gray50, 1, 10);
T(f14, '✓  Đúng! Phát âm rất tốt!', PAD+12, 560, 16, C.secondary, true);

// ── 15. SETTINGS ───────────────────────────────────────────────
var f15 = mk('15_Settings', (W+48)*2, 0);

R(f15, 0, 0, W, 60, C.primary, 1);
T(f15, '←', 16, 14, 22, C.onPrimary, false);
T(f15, '⚙️  Settings', W/2-60, 14, 22, C.onPrimary, true);

// Avatar
Cc(f15, W/2-50, 76, 100, C.gray100, 1);
Cc(f15, W/2-46, 80, 92, C.primary, 1);
T(f15, 'PVL', W/2-18, 118, 28, C.onPrimary, true);
R(f15, W/2+40, 138, 34, 34, C.primary, 1, 17);
T(f15, '✏️', W/2+46, 144, 14, C.onPrimary, false);

T(f15, 'Phạm Viết Luân', W/2-72, 196, 22, C.gray900, true);
T(f15, 'nguyen.van.a@student.edu.vn', W/2-102, 222, 13, C.gray600, false);

// Menu items
var menus = [
  { icon: '🔑', label: 'Change Password' },
  { icon: '🌙', label: 'Dark Mode', toggle: true },
  { icon: '🔔', label: 'Notifications', toggle: true },
  { icon: '🌐', label: 'Language: Tiếng Việt' },
  { icon: '📊', label: 'View Learning Progress' },
  { icon: 'ℹ️', label: 'About App' },
  { icon: '📧', label: 'Contact Support' },
  { icon: '🔒', label: 'Privacy Policy' },
];
for (var i = 0; i < menus.length; i++) {
  var my = 256 + i*54;
  R(f15, PAD, my, W-PAD*2, 46, C.gray50, 1, 10);
  T(f15, menus[i].icon, PAD+10, my+10, 22, C.gray700, false);
  T(f15, menus[i].label, PAD+44, my+14, 14, C.gray900, false);
  if (menus[i].toggle) {
    R(f15, W-PAD-50, my+11, 44, 24, C.primary, 1, 12);
  } else {
    T(f15, '›', W-PAD-30, my+12, 18, C.gray600, false);
  }
}

// Logout
R(f15, PAD, H-128, W-PAD*2, 48, C.gray100, 1, 20);
T(f15, '🚪  Sign Out', W/2-50, H-118, 16, C.error, true);

figma.currentPage.selection = [f13, f14, f15];
figma.viewport.scrollAndZoomIntoView([f13, f14, f15]);

})();
