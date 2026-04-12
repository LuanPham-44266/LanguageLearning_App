// ================================================================
// LUNAH APP — Figma Screens Generator
// Match Flutter code exactly
// Font: Inter | Primary: #3B82F6 | Secondary: #22C55E | Tertiary: #F59E0B
// ================================================================

// ──────────────────────────────────────────────────────────────────
// BLOCK 1 — Screens 1-3: Splash, Welcome, Login
// ──────────────────────────────────────────────────────────────────
;;

(async () => {

var W = 390, H = 844, PAD = 24;

// Colors
var C = {
  primary:       [0.23, 0.51, 0.96],   // #3B82F6
  primaryLight:  [0.94, 0.96, 1.00],   // #EFF6FF
  primaryMid:    [0.86, 0.93, 1.00],   // #DBEAFE
  onPrimary:     [1.00, 1.00, 1.00],   // #FFFFFF
  secondary:     [0.13, 0.77, 0.37],   // #22C55E
  secondaryLight:[0.94, 0.99, 0.96],   // #F0FDF4
  onSecondary:   [1.00, 1.00, 1.00],   // #FFFFFF
  tertiary:      [0.96, 0.62, 0.04],   // #F59E0B
  tertiaryLight: [1.00, 0.98, 0.92],   // #FFFBEB
  gray50:        [0.97, 0.98, 0.99],   // #F8FAFC
  gray100:       [0.95, 0.96, 0.98],   // #F1F5F9
  gray200:       [0.89, 0.91, 0.94],   // #E2E8F0
  gray600:       [0.28, 0.34, 0.41],   // #475569
  gray700:       [0.20, 0.21, 0.24],   // #334155
  gray900:       [0.06, 0.09, 0.16],   // #0F172A
  error:         [0.94, 0.27, 0.27],   // #EF4444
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

// ── 1. SPLASH ────────────────────────────────────────────────────
var f1 = mk('1_Splash', 0, 0);
R(f1, 0, 0, W, H, C.tertiaryLight, 1);
T(f1, '📚  📖  ✏️', W/2 - 60, H/2 - 50, 48, C.primary, false);

// ── 2. WELCOME ──────────────────────────────────────────────────
var f2 = mk('2_Welcome', W+48, 0);
R(f2, 0, 0, W, H, C.primary, 1);
Cc(f2, W-80, -40, 180, C.primaryLight, 0.2);

T(f2, '"To have another', W/2 - 110, H/2 - 90, 24, C.onPrimary, true);
T(f2, 'language is to', W/2 - 90, H/2 - 62, 24, C.onPrimary, true);
T(f2, 'possess a', W/2 - 65, H/2 - 34, 24, C.onPrimary, true);
T(f2, 'second soul"', W/2 - 75, H/2 - 6, 24, C.onPrimary, true);
T(f2, 'English learning App', W/2 - 78, H/2 + 44, 14, C.gray200, false);

R(f2, PAD, H-90, W-PAD*2, 52, C.onPrimary, 1, 20);
T(f2, 'Get Started', W/2 - 52, H-80, 16, C.primary, true);

// ── 3. LOGIN ────────────────────────────────────────────────────
var f3 = mk('3_Login', (W+48)*2, 0);
var hH = H/3.4;
R(f3, 0, 0, W, hH, C.primary, 1);
Cc(f3, W-90, hH-120, 100, C.primaryLight, 0.3);

T(f3, 'Hi user', PAD, hH-100, 20, C.onPrimary, false);
T(f3, 'Welcome', PAD, hH-74, 32, C.onPrimary, true);
T(f3, 'back', PAD, hH-44, 32, C.onPrimary, true);

// Email field
R(f3, PAD, hH+16, W-PAD*2, 54, C.gray50, 1, 20);
R(f3, PAD, hH+16, W-PAD*2, 1, C.gray900, 1);
T(f3, 'Email', PAD+4, hH+24, 14, C.primary, false);
T(f3, 'Email or phone number', PAD+4, hH+46, 15, C.gray600, false);

// Password field
R(f3, PAD, hH+90, W-PAD*2, 54, C.gray50, 1, 20);
R(f3, PAD, hH+90, W-PAD*2, 1, C.gray900, 1);
T(f3, 'Password', PAD+4, hH+98, 14, C.primary, false);
T(f3, '••••••••••', PAD+4, hH+120, 15, C.gray900, false);

// Forgot password
T(f3, 'Forgot password?', W-PAD-118, hH+98, 13, C.tertiary, true);

// Sign In button
R(f3, PAD, hH+158, W-PAD*2, 52, C.primary, 1, 20);
T(f3, 'Sign In', W/2 - 32, hH+168, 16, C.onPrimary, true);

// Divider
R(f3, PAD, hH+222, (W-PAD*2-60)/2, 1, C.gray200, 1);
T(f3, 'or', W/2 - 10, hH+212, 13, C.gray600, false);
R(f3, W/2+28, hH+222, (W-PAD*2-60)/2, 1, C.gray200, 1);

// Google button
R(f3, PAD, hH+232, W-PAD*2, 58, C.gray50, 1, 50);
Cc(f3, PAD+24, hH+246, 34, C.gray100, 1);
T(f3, 'G', PAD+32, hH+252, 16, C.gray700, true);
T(f3, 'Sign in with Google', W/2 - 72, hH+252, 15, C.gray900, false);

// Register link
T(f3, "Don't have an account?", W/2 - 96, hH+304, 13, C.gray600, false);
T(f3, 'Register', W/2+72, hH+304, 13, C.tertiary, true);

figma.currentPage.selection = [f1, f2, f3];
figma.viewport.scrollAndZoomIntoView([f1, f2, f3]);

})();
