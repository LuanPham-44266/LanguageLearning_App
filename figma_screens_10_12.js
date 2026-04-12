// ================================================================
// BLOCK 4 — Screens 10-12: Speaking List, Listening, Writing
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

// ── 10. SPEAKING LIST ────────────────────────────────────────
var f10 = mk('10_Speaking', 0, 0);

R(f10, 0, 0, W, 60, C.primary, 1);
T(f10, '←', 16, 14, 22, C.onPrimary, false);
T(f10, '🎤  Speaking', W/2-62, 14, 24, C.onPrimary, true);

var topics = [
  { icon: '👋', label: 'Basic Greetings',      sub: 'Chào hỏi cơ bản',    locked: false },
  { icon: '🙋', label: 'Introductions',          sub: 'Tự giới thiệu',      locked: false },
  { icon: '☕', label: 'Everyday Conversations', sub: 'Đối thoại hằng ngày', locked: false },
  { icon: '📞', label: 'Phone Calls',           sub: 'Gọi điện thoại',    locked: true },
  { icon: '🛒', label: 'Shopping',               sub: 'Mua sắm',           locked: true },
  { icon: '🍽️', label: 'Restaurant',             sub: 'Nhà hàng',           locked: true },
  { icon: '✈️', label: 'Travel',                  sub: 'Du lịch',           locked: true },
  { icon: '💼', label: 'Business',               sub: 'Công việc',         locked: true },
];
for (var i = 0; i < topics.length; i++) {
  var ty = 76 + i*74;
  R(f10, PAD, ty, W-PAD*2, 64, C.primaryMid, 1, 10);
  Cc(f10, PAD+12, ty+7, 50, C.gray50, 1);
  T(f10, topics[i].icon, PAD+20, ty+21, 24, C.primary, false);
  T(f10, topics[i].label, PAD+74, ty+10, 18, C.gray900, true);
  T(f10, topics[i].sub, PAD+74, ty+34, 13, C.gray600, false);
  T(f10, topics[i].locked ? '🔒' : '🔓', W-60, ty+18, 20, C.gray600, false);
}

// ── 11. LISTENING ─────────────────────────────────────────────
var f11 = mk('11_Listening', W+48, 0);

R(f11, 0, 0, W, 60, C.primary, 1);
T(f11, '←', 16, 14, 22, C.onPrimary, false);
T(f11, '🎧  Listening', W/2-62, 14, 24, C.onPrimary, true);

var lessons = [
  { num: '01', title: 'Basic Listening 1', sub: 'Xin chào và chào hỏi' },
  { num: '02', title: 'Basic Listening 2', sub: 'Giới thiệu bản thân' },
  { num: '03', title: 'Basic Listening 3', sub: 'Hỏi thông tin' },
  { num: '04', title: 'Basic Listening 4', sub: 'Mua sắm cơ bản' },
  { num: '05', title: 'Basic Listening 5', sub: 'Đặt đồ ăn' },
  { num: '06', title: 'Basic Listening 6', sub: 'Hướng dẫn đường' },
  { num: '07', title: 'Basic Listening 7', sub: 'Hẹn gặp bác sĩ' },
  { num: '08', title: 'Basic Listening 8', sub: 'Đi phỏng vấn' },
];
for (var i = 0; i < lessons.length; i++) {
  var ly = 76 + i*72;
  R(f11, PAD, ly, W-PAD*2, 64, C.primaryMid, 1, 20);
  Cc(f11, PAD+10, ly+8, 48, C.primary, 1);
  T(f11, lessons[i].num, PAD+22, ly+20, 16, C.onPrimary, true);
  T(f11, lessons[i].title, PAD+72, ly+10, 16, C.gray900, true);
  T(f11, lessons[i].sub, PAD+72, ly+34, 13, C.gray600, false);
  R(f11, W-104, ly+36, 68, 20, [1, 0, 0], 1, 6);
  T(f11, '▶ YouTube', W-100, ly+39, 11, C.onPrimary, true);
}

// ── 12. WRITING ───────────────────────────────────────────────
var f12 = mk('12_Writing', (W+48)*2, 0);

R(f12, 0, 0, W, 60, C.primary, 1);
T(f12, '←', 16, 14, 22, C.onPrimary, false);
T(f12, '✏️  Writing', W/2-56, 14, 22, C.onPrimary, true);

T(f12, 'Luyện viết tiếng Anh', PAD, 80, 16, C.gray900, true);
T(f12, 'Từ hôm nay:', PAD, 108, 13, C.gray600, false);
R(f12, PAD+108, 100, 136, 34, C.tertiary, 1, 8);
T(f12, '"Responsibility"', PAD+114, 108, 15, C.onPrimary, true);
R(f12, PAD+244, 106, 28, 24, C.primaryMid, 1, 14);
T(f12, '🔊', PAD+250, 110, 16, C.primary, false);

// Canvas area
R(f12, PAD, 148, W-PAD*2, H*0.50, C.primaryMid, 1, 20);
R(f12, PAD+8, 156, W-PAD*2-16, H*0.50-16, C.gray50, 1, 16);
T(f12, '✍️  Viết từ vào đây...', W/2-80, H/2+20, 16, C.gray600, false);

// Pen colors
T(f12, 'Màu bút:', PAD, H-168, 13, C.gray600, false);
var penColors = [C.gray900, C.primary, C.secondary, C.error, C.tertiary];
for (var i = 0; i < penColors.length; i++) {
  Cc(f12, PAD+8+i*44, H-156, 26, penColors[i], 1);
}

// Clear button
R(f12, PAD, H-128, W-PAD*2, 48, C.surface, 1, 50);
T(f12, '🗑️  Clear', W/2-40, H-118, 18, C.onPrimary, true);

figma.currentPage.selection = [f10, f11, f12];
figma.viewport.scrollAndZoomIntoView([f10, f11, f12]);

})();
