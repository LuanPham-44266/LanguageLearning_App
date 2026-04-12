// ================================================================
// BLOCK 6 — Admin Dashboard (Screen 16)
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
  blue:          [0.23, 0.51, 0.96],
  green:         [0.13, 0.77, 0.37],
  purple:        [0.55, 0.24, 0.94],
  orange:        [0.96, 0.62, 0.04],
  sky:           [0.05, 0.65, 0.91],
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

// ── 16. ADMIN DASHBOARD ──────────────────────────────────────
var f16 = mk('16_AdminDashboard', 0, 0);

R(f16, 0, 0, W, H, C.surface, 1);

// AppBar
R(f16, 0, 0, W, 60, C.primary, 1);
T(f16, '👑  Admin Dashboard', PAD, 14, 22, C.onPrimary, true);
T(f16, '↩️', W-52, 14, 22, C.onPrimary, false);

// Welcome text
T(f16, 'Welcome, Admin', PAD, 80, 24, C.onPrimary, true);
T(f16, 'Manage your app from here', PAD, 112, 16, C.gray600, false);

// Stats cards (2x2 grid)
var stats = [
  { title: 'Total Users', value: '156', icon: '👥', color: C.blue },
  { title: 'Students',   value: '148', icon: '🎓', color: C.green },
  { title: 'Admins',    value: '8',   icon: '🛡️', color: C.purple },
  { title: 'Lessons',   value: '4',  icon: '📚', color: C.orange },
];
for (var i = 0; i < stats.length; i++) {
  var sx = PAD + (i%2)*(W/2-16);
  var sy = 142 + Math.floor(i/2)*(142);
  R(f16, sx, sy, W/2-28, 128, C.surface, 1, 16);
  R(f16, sx+10, sy+10, 40, 40, stats[i].color, 0.1, 10);
  T(f16, stats[i].icon, sx+18, sy+20, 22, stats[i].color, false);
  T(f16, stats[i].value, sx+10, sy+60, 24, stats[i].color, true);
  T(f16, stats[i].title, sx+10, sy+90, 11, C.gray600, false);
}

// Quick Actions section
T(f16, 'Quick Actions', PAD, 440, 18, C.onPrimary, true);

var actions = [
  { title: 'Manage Reading Lessons',  sub: 'Add, edit, or remove vocabulary', icon: '📖', color: C.primary },
  { title: 'Manage Listening Lessons', sub: 'Update audio and video links',   icon: '🎧', color: C.tertiary },
  { title: 'Manage Speaking Lessons',  sub: 'Add or modify speech categories', icon: '🎤', color: C.sky },
  { title: 'Manage Users',            sub: 'View, promote, or remove users',  icon: '👥', color: C.secondary },
];
for (var i = 0; i < actions.length; i++) {
  var ay = 476 + i*72;
  R(f16, PAD, ay, W-PAD*2, 62, C.onPrimary, 0.12, 12);
  R(f16, PAD+10, ay+10, 42, 42, actions[i].color, 0.2, 10);
  T(f16, actions[i].icon, PAD+18, ay+20, 22, actions[i].color, false);
  T(f16, actions[i].title, PAD+66, ay+10, 14, C.onPrimary, true);
  T(f16, actions[i].sub, PAD+66, ay+30, 12, [0.71, 0.71, 0.71], false);
  T(f16, '›', W-PAD-30, ay+20, 18, [0.71, 0.71, 0.71], false);
}

// Bottom nav bar
R(f16, 8, H-88, W-16, 72, C.gray700, 1, 20);
var nav = [
  { icon: '📊', label: 'Dashboard', x: 40,    active: true  },
  { icon: '👥', label: 'Users',     x: W/2-20, active: false },
  { icon: '📖', label: 'Reading',   x: W-100, active: false },
];
for (var i = 0; i < nav.length; i++) {
  var nc = nav[i].active ? C.primary : C.gray600;
  T(f16, nav[i].icon, nav[i].x, H-74, 24, nc, false);
  T(f16, nav[i].label, nav[i].x-12, H-48, 11, nc, false);
}

figma.currentPage.selection = [f16];
figma.viewport.scrollAndZoomIntoView([f16]);

})();
