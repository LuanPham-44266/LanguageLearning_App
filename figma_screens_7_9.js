// ================================================================
// BLOCK 3 — Screens 7-9: Home, Reading List, Reading Lesson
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
  surface:       [0.12, 0.16, 0.23],  // #1E293B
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

// ── 7. HOME ───────────────────────────────────────────────────
var f7 = mk('7_Home', 0, 0);

// Header (primary background)
R(f7, 0, 0, W, H*0.38, C.primary, 1);
Cc(f7, W-70, -30, 160, C.primaryLight, 0.22);

// User greeting
T(f7, 'Xin chào', PAD+4, 50, 18, C.onPrimary, false);
T(f7, 'Phạm Viết Luân', PAD+4, 76, 36, C.onPrimary, true);
T(f7, 'Hôm nay bạn thế nào?', PAD+4, 116, 13, C.gray200, false);

// Avatar
Cc(f7, W-88, 40, 60, C.primaryLight, 0.85);
T(f7, '🇺🇸', W-73, 54, 28, C.onPrimary, false);

// Progress card
R(f7, PAD, H*0.38+14, W-PAD*2, 94, C.gray50, 1, 16);
T(f7, 'Tiến độ học tập', PAD+12, H*0.38+26, 15, C.gray900, true);

var skills = ['Reading', 'Listening', 'Speaking', 'Writing'];
var pg = [0.65, 0.40, 0.25, 0.10];
for (var i = 0; i < skills.length; i++) {
  var sx = PAD+12 + i*86;
  var sy = H*0.38+52;
  T(f7, skills[i], sx, sy, 10, C.gray600, false);
  R(f7, sx, sy+14, 66, 4, C.gray200, 1, 2);
  R(f7, sx, sy+14, Math.round(66*pg[i]), 4, C.secondary, 1, 2);
  T(f7, Math.round(pg[i]*100)+'%', sx, sy+24, 9, C.gray600, false);
}

// 4 Skill Cards (2x2 grid)
var cards = [
  { icon: '📖', label: 'Reading',    desc: 'Từ vựng & Ngữ pháp', col: C.primary },
  { icon: '🎧', label: 'Listening', desc: 'Video & Bài nghe',  col: C.tertiary },
  { icon: '🗣️', label: 'Speaking',  desc: 'Luyện phát âm AI', col: C.secondary },
  { icon: '✍️', label: 'Writing',   desc: 'Luyện viết tay',   col: [0.55, 0.24, 0.94] },
];
var cardW = (W-PAD*3)/2;
for (var i = 0; i < cards.length; i++) {
  var cx = PAD + (i%2)*(cardW+PAD);
  var cy = H*0.38+126 + Math.floor(i/2)*(H/4.5+PAD);
  R(f7, cx, cy, cardW, H/4.5, C.gray50, 1, 12);
  R(f7, cx, cy, cardW, 6, cards[i].col, 1, 0);
  T(f7, cards[i].icon, cx+12, cy+18, 32, cards[i].col, false);
  T(f7, cards[i].label, cx+12, cy+H/4.5-48, 16, C.gray900, true);
  T(f7, cards[i].desc,  cx+12, cy+H/4.5-28, 11, C.gray600, false);
}

// Bottom nav bar
R(f7, 10, H-88, W-20, 72, C.surface, 1, 20);
var nav = [
  { icon: '🏠', label: 'Home',     x: 40,    active: true },
  { icon: '🌐', label: 'Translate', x: W/2-20, active: false },
  { icon: '⚙️', label: 'Settings',  x: W-100, active: false },
];
for (var i = 0; i < nav.length; i++) {
  var nc = nav[i].active ? C.primary : C.gray600;
  T(f7, nav[i].icon, nav[i].x, H-74, 24, nc, false);
  T(f7, nav[i].label, nav[i].x-10, H-48, 11, nc, false);
}

// ── 8. READING LIST ────────────────────────────────────────────
var f8 = mk('8_Reading', W+48, 0);

// AppBar header
R(f8, 0, 0, W, 60, C.primary, 1);
T(f8, '←', 16, 14, 22, C.onPrimary, false);
T(f8, '📖  Reading', W/2-60, 14, 24, C.onPrimary, true);

// Topic list
var topics = [
  { icon: '📚', label: 'Vocabulary',  sub: 'Từ vựng theo chủ đề' },
  { icon: '💬', label: 'Phrases',     sub: 'Cụm từ & Mẫu câu' },
  { icon: '📖', label: 'Grammar',    sub: 'Ngữ pháp cơ bản' },
  { icon: '🎭', label: 'Dialogues',   sub: 'Hội thoại mẫu' },
  { icon: '🌍', label: 'Culture',     sub: 'Văn hóa Anh–Mỹ' },
  { icon: '➕', label: 'Nâng cao',    sub: 'Khóa học nâng cao' },
];
for (var i = 0; i < topics.length; i++) {
  var ty = 76 + i*78;
  R(f8, PAD, ty, W-PAD*2, 66, C.primaryMid, 1, 10);
  Cc(f8, PAD+12, ty+8, 50, C.gray50, 1);
  T(f8, topics[i].icon, PAD+20, ty+22, 24, C.primary, false);
  T(f8, topics[i].label, PAD+74, ty+12, 18, C.gray900, true);
  T(f8, topics[i].sub, PAD+74, ty+36, 13, C.gray600, false);
}

// ── 9. READING LESSON ────────────────────────────────────────
var f9 = mk('9_ReadingLesson', (W+48)*2, 0);

// AppBar header
R(f9, 0, 0, W, 60, C.primary, 1);
T(f9, '←', 16, 14, 22, C.onPrimary, false);
T(f9, '📖  Vocabulary', W/2-68, 14, 22, C.onPrimary, true);

// Main word card
R(f9, PAD, 76, W-PAD*2, H*0.42, C.primaryMid, 1, 20);
T(f9, '1 / 12', PAD+12, 90, 13, C.gray600, false);
T(f9, '"Hello"', W/2-44, 124, 38, C.gray900, true);
T(f9, '[həˈloʊ]', PAD+12, 172, 18, C.gray600, false);
T(f9, 'Xin chào — lời chào thân mật', PAD+12, 204, 16, C.primary, true);
T(f9, 'Hello! How are you today?', PAD+12, 232, 14, C.gray600, false);

// Speaker button
Cc(f9, W/2-32, 272, 64, C.primary, 1);
T(f9, '🔊', W/2-20, 288, 28, C.onPrimary, false);
T(f9, 'Phát âm chuẩn', W/2-52, 346, 12, C.gray600, false);

// Quiz button
R(f9, PAD, 360, W-PAD*2, 50, C.secondary, 1, 20);
T(f9, 'Làm Quiz kiểm tra', W/2-88, 370, 16, C.onSecondary, true);

// Vocabulary list
T(f9, 'Từ vựng trong bài', PAD, H-228, 14, C.gray900, true);
var vocab = [
  { word: 'Hello',    meaning: 'Xin chào',         ph: '/həˈloʊ/' },
  { word: 'Goodbye',  meaning: 'Tạm biệt',          ph: '/ɡʊdˈbaɪ/' },
  { word: 'Thank you',meaning: 'Cảm ơn',            ph: '/θæŋk juː/' },
  { word: 'Please',  meaning: 'Xin vui lòng',      ph: '/pliːz/' },
];
for (var i = 0; i < vocab.length; i++) {
  var vy = H-200 + i*46;
  R(f9, PAD, vy, W-PAD*2, 38, C.gray50, 1, 8);
  T(f9, vocab[i].word, PAD+10, vy+4, 15, C.gray900, true);
  T(f9, vocab[i].meaning, PAD+10, vy+22, 12, C.gray600, false);
  T(f9, '🔊', W-56, vy+6, 18, C.primary, false);
}

figma.currentPage.selection = [f7, f8, f9];
figma.viewport.scrollAndZoomIntoView([f7, f8, f9]);

})();
