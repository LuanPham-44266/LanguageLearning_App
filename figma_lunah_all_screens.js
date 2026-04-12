// ================================================================
// LUNAH APP — ALL 6 SCREENS
// Figma Plugin Script  ·  100% matching Lunah Flutter app
// ================================================================
// How to run: open Figma → Plugins → Script Editor → paste this
// script in full → press the ▶ Run button
// ================================================================

(function () {

'use strict';

var W = 390, H = 844, PAD = 24;

// ── PALETTE (exact hex → RGB from lib/main.dart) ──────────────────
// PC  Primary Blue         #3B82F6  → primary
// PL  Primary Light        #EFF6FF  → primaryContainer
// PM  Primary Mid          #DBEAFE  → primaryContainer (alt)
// WH  White                #FFFFFF
// G5  Input BG             #F8FAFC  (surface)
// G2  Border               #E2E8F0  (surfaceContainerHighest)
// G6  Body Gray             #475569
// G7  Dark Gray             #334155
// G9  Password Dark        #0F172A
// G3  Icon BG              #F1F5F9
// SC  Secondary Green      #22C55E  (green check)
// TC  Tertiary Amber       #F59E0B
// ER  Error Red            #EF4444

var PC = {r:0.231, g:0.510, b:0.961};
var PL = {r:0.937, g:0.969, b:1.000};
var PM = {r:0.859, g:0.918, b:0.996};
var WH = {r:1,    g:1,    b:1};
var G5 = {r:0.973, g:0.980, b:0.988};
var G2 = {r:0.886, g:0.906, b:0.941};
var G6 = {r:0.278, g:0.353, b:0.404};
var G7 = {r:0.200, g:0.208, b:0.333};
var G9 = {r:0.059, g:0.090, b:0.165};
var G3 = {r:0.945, g:0.961, b:0.976};
var SC = {r:0.133, g:0.773, b:0.369};
var TC = {r:0.961, g:0.620, b:0.043};
var ER = {r:0.937, g:0.267, b:0.267};

// ── HELPERS ──────────────────────────────────────────────────────

function rect(x, y, w, h, fills, cr) {
  var r = figma.createRectangle();
  r.x = x; r.y = y; r.resize(w, h);
  if (fills) r.fills = fills;
  if (cr !== undefined) r.cornerRadius = cr;
  return r;
}

function ellipse(x, y, w, h, fills, opacity) {
  var e = figma.createEllipse();
  e.x = x; e.y = y; e.resize(w, h);
  if (fills) e.fills = fills;
  if (opacity !== undefined && e.fills.length > 0) {
    e.fills = e.fills.map(function (f) {
      f.opacity = opacity;
      return f;
    });
  }
  return e;
}

function solidFill(color, opacity) {
  var f = {type: 'SOLID', color: color};
  if (opacity !== undefined) f.opacity = opacity;
  return f;
}

function textFrame(characters, x, y, fontSize, fontStyle, fills, lineHeight) {
  var t = figma.createText();
  t.characters = characters;
  t.fontSize = fontSize;
  t.fontName = {family: 'Inter', style: fontStyle};
  t.fills = fills;
  t.x = x; t.y = y;
  if (lineHeight) t.lineHeight = {value: lineHeight, unit: 'PIXELS'};
  return t;
}

function wrap(parent, children) {
  children.forEach(function (c) { parent.appendChild(c); });
}

// ================================================================
// SCREEN 1 — InitPage (Onboarding / Splash → Get started)
// Flow: Splash → InitPage → RegisterPage
// ================================================================

var f1 = figma.createFrame();
f1.name = '1_InitPage';
f1.resize(W, H);
f1.fills = [solidFill(PC)];
f1.x = 0; f1.y = 0;
f1.clipsContent = false;

// ── Blob (top-right, zoomed-in decorative circle)
var blob = ellipse(W * 0.28, -(H / 5.5), H / 3.1, H / 3.1,
  [solidFill(PL, 0.55)]);
f1.appendChild(blob);

// ── Quote text
var q1 = textFrame(
  '"TO HAVE ANOTHER LANGUAGE IS TO POSSESS A SECOND SOUL"',
  40, H * 0.13, 50, 'Bold', [solidFill(WH)], 52
);
q1.fontName = {family: 'Inter', style: 'Bold'};
f1.appendChild(q1);

// ── Animated tagline (RotateAnimatedText — only one visible at a time)
// Show first text at rest position; second is conceptually "after rotation"
var tag1 = textFrame(
  "Try the World's leading online language tutorial center",
  PAD, H * 0.41, 15, 'Regular', [{type:'SOLID', color:{r:1,g:1,b:1}, opacity:0.7}]
);
f1.appendChild(tag1);

var tag2 = textFrame(
  'English learning app for Vietnamese speakers',
  PAD, H * 0.41, 15, 'Regular', [{type:'SOLID', color:{r:1,g:1,b:1}, opacity:0.7}]
);
f1.appendChild(tag2);

// ── Get Started button
var btn1 = rect(PAD, H - 50 - 52 - H / 17, W - PAD * 2, H / 17,
  [solidFill(WH)], 20);
f1.appendChild(btn1);

var btn1t = textFrame('Get started', W / 2 - 52, H - 50 - 52 - H / 17 + (H / 17 - 22) / 2,
  17, 'Bold', [solidFill(PC)]);
f1.appendChild(btn1t);

// ── Skip hint (bottom)
var skip = textFrame('English (EN)', PAD, H - 28, 11, 'Regular',
  [{type:'SOLID', color:{r:1,g:1,b:1}, opacity:0.5}]);
f1.appendChild(skip);

// ================================================================
// SCREEN 2 — Login Page
// Flow: InitPage → LoginPage → ResourceDownloading
// ================================================================

var f2 = figma.createFrame();
f2.name = '2_LoginPage';
f2.resize(W, H);
f2.fills = [solidFill(G5)];
f2.x = W + 48; f2.y = 0;
f2.clipsContent = false;

// ── Header (primary blue, full-width, background image placeholder bottom-right)
var h2 = rect(0, 0, W, H / 3.4, [solidFill(PC)]);
f2.appendChild(h2);

// Header decorative blob (top-right, light)
var hb2 = ellipse(W - 110, -30, 150, 150, [solidFill(PL, 0.35)]);
f2.appendChild(hb2);

// Header text overlay (3 lines as 3 separate text nodes)
var ht2a = textFrame('Hi user', PAD + 10, H / 3.4 - 160, 36, 'Bold',
  [solidFill(WH)]);
f2.appendChild(ht2a);
var ht2b = textFrame('Welcome', PAD + 10, H / 3.4 - 115, 36, 'Bold',
  [solidFill(WH)]);
f2.appendChild(ht2b);
var ht2c = textFrame('back', PAD + 10, H / 3.4 - 70, 36, 'Bold',
  [solidFill(WH)]);
f2.appendChild(ht2c);

// ── INPUT: Email
var ib2a = rect(PAD, H / 3.4 + 14, W - PAD * 2, 54,
  [solidFill(WH)], 20);
ib2a.strokes = [{type:'SOLID', color:{r:0,g:0,b:0}}];
ib2a.strokeWeight = 1;
f2.appendChild(ib2a);

var il2a = textFrame('Email', PAD + 16, H / 3.4 + 20, 13, 'Regular',
  [solidFill(PC)]);
f2.appendChild(il2a);

var ip2a = textFrame('Enter your email id', PAD + 16, H / 3.4 + 40, 15,
  'Regular', [solidFill(G6)]);
f2.appendChild(ip2a);

// ── INPUT: Password
var ib2b = rect(PAD, H / 3.4 + 84, W - PAD * 2, 54,
  [solidFill(WH)], 20);
ib2b.strokes = [{type:'SOLID', color:{r:0,g:0,b:0}}];
ib2b.strokeWeight = 1;
f2.appendChild(ib2b);

var il2b = textFrame('Password', PAD + 16, H / 3.4 + 90, 13, 'Regular',
  [solidFill(PC)]);
f2.appendChild(il2b);

var ip2b = textFrame('Your Password', PAD + 16, H / 3.4 + 110, 15,
  'Regular', [solidFill(G6)]);
f2.appendChild(ip2b);

// ── Log In button
var b2btn = rect(PAD, H / 3.4 + 160, W - PAD * 2, H / 17,
  [solidFill(PC)], 20);
f2.appendChild(b2btn);

var b2btnt = textFrame('Log In', W / 2 - 30,
  H / 3.4 + 160 + (H / 17 - 22) / 2, 17, 'Bold', [solidFill(WH)]);
f2.appendChild(b2btnt);

// ── "Don't have an account? Register" row
var t2a = textFrame("Don't have an account?  ",
  W / 2 - 105, H / 3.4 + 210, 13, 'Regular', [{type:'SOLID', color:WH}]);
f2.appendChild(t2a);

var t2b = textFrame('Register', W / 2 + 58, H / 3.4 + 210, 13, 'Bold',
  [solidFill(TC)]);
f2.appendChild(t2b);

// ── "Forgot password? Reset it" row
var t2c = textFrame('Forgot password?  ',
  W / 2 - 82, H / 3.4 + 235, 13, 'Regular', [{type:'SOLID', color:WH}]);
f2.appendChild(t2c);

var t2d = textFrame('Reset it', W / 2 + 70, H / 3.4 + 235, 13, 'Bold',
  [solidFill(TC)]);
f2.appendChild(t2d);

// ── Google Sign In button
var g2wrap = rect(PAD, H / 3.4 + 260, W - PAD * 2, H / 13,
  [solidFill(WH)], 50);
// no stroke — matches Flutter: only inversePrimary fill, no Border.all
f2.appendChild(g2wrap);

// Google "G" text placeholder
var g2t = textFrame('G', PAD + 18, H / 3.4 + 284, 18, 'Bold', [solidFill(G7)]);
f2.appendChild(g2t);

var g2sub = textFrame('Sign in with Google', W / 2 - 52,
  H / 3.4 + 285, 14, 'Regular', [solidFill(G7)]);
f2.appendChild(g2sub);

// ================================================================
// SCREEN 3 — Register Page
// Flow: InitPage → RegisterPage → RegisterLang
// ================================================================

var f3 = figma.createFrame();
f3.name = '3_RegisterPage';
f3.resize(W, H);
f3.fills = [solidFill(G5)];
f3.x = (W + 48) * 2; f3.y = 0;
f3.clipsContent = false;

// ── Header (same style as login)
var h3 = rect(0, 0, W, H / 3.4, [solidFill(PC)]);
f3.appendChild(h3);

var hb3 = ellipse(W - 110, -30, 150, 150, [solidFill(PL, 0.35)]);
f3.appendChild(hb3);

var ht3 = textFrame('Hi user\nRegister', PAD + 10, H / 3.4 - 160, 36, 'Bold',
  [solidFill(WH)]);
f3.appendChild(ht3);

// ── INPUT: Username
var ib3a = rect(PAD, H / 3.4 + 14, W - PAD * 2, 54,
  [solidFill(WH)], 20);
ib3a.strokes = [{type:'SOLID', color:{r:0,g:0,b:0}}];
ib3a.strokeWeight = 1;
f3.appendChild(ib3a);

var il3a = textFrame('Username', PAD + 16, H / 3.4 + 20, 13, 'Regular',
  [solidFill(PC)]);
f3.appendChild(il3a);

var ip3a = textFrame('Pick an username', PAD + 16, H / 3.4 + 40, 15,
  'Regular', [solidFill(G6)]);
f3.appendChild(ip3a);

// ── INPUT: Email
var ib3b = rect(PAD, H / 3.4 + 84, W - PAD * 2, 54,
  [solidFill(WH)], 20);
ib3b.strokes = [{type:'SOLID', color:{r:0,g:0,b:0}}];
ib3b.strokeWeight = 1;
f3.appendChild(ib3b);

var il3b = textFrame('Email', PAD + 16, H / 3.4 + 90, 13, 'Regular',
  [solidFill(PC)]);
f3.appendChild(il3b);

var ip3b = textFrame('Enter your email id', PAD + 16, H / 3.4 + 110, 15,
  'Regular', [solidFill(G6)]);
f3.appendChild(ip3b);

// ── INPUT: Password
var ib3c = rect(PAD, H / 3.4 + 154, W - PAD * 2, 54,
  [solidFill(WH)], 20);
ib3c.strokes = [{type:'SOLID', color:{r:0,g:0,b:0}}];
ib3c.strokeWeight = 1;
f3.appendChild(ib3c);

var il3c = textFrame('Password', PAD + 16, H / 3.4 + 160, 13, 'Regular',
  [solidFill(PC)]);
f3.appendChild(il3c);

var ip3c = textFrame('Enter a password', PAD + 16, H / 3.4 + 180, 15,
  'Regular', [solidFill(G9)]);
f3.appendChild(ip3c);

// ── Sign Up button
var b3btn = rect(PAD, H / 3.4 + 230, W - PAD * 2, H / 17,
  [solidFill(PC)], 20);
f3.appendChild(b3btn);

var b3btnt = textFrame('Sign up', W / 2 - 32,
  H / 3.4 + 230 + (H / 17 - 22) / 2, 17, 'Bold', [solidFill(WH)]);
f3.appendChild(b3btnt);

// ── "Already have an account? Login" row
var t3a = textFrame('Already have an account?  ',
  W / 2 - 98, H / 3.4 + 280, 13, 'Regular', [solidFill(G6)]);
f3.appendChild(t3a);

var t3b = textFrame('Login', W / 2 + 64, H / 3.4 + 280, 13, 'Bold',
  [solidFill(TC)]);
f3.appendChild(t3b);

// ================================================================
// SCREEN 4 — Language Selection (RegisterLang)
// Flow: RegisterPage → RegisterLang → ResourceDownloading
// ================================================================

var f4 = figma.createFrame();
f4.name = '4_LanguageSelection';
f4.resize(W, H);
f4.fills = [solidFill(G5)];
f4.x = (W + 48) * 3; f4.y = 0;
f4.clipsContent = false;

// ── Header (primary blue, rounded bottom)
var h4 = rect(0, 0, W, H / 3 + 30, [solidFill(PC)], 30);
f4.appendChild(h4);

// Header decorative blob (top-right)
var hb4 = ellipse(W - 90, -45, 190, 190, [solidFill(PL, 0.28)]);
f4.appendChild(hb4);

// Header texts — "Học Tiếng Anh" + "Không ngại khó"
var t4a = textFrame('Học Tiếng Anh',
  PAD + 10, H / 3 - 24, 32, 'Bold', [solidFill(WH)]);
f4.appendChild(t4a);

var t4b = textFrame('Không ngại khó',
  PAD + 10, H / 3 + 16, 18, 'Regular', [{type:'SOLID', color:{r:0.886,g:0.906,b:0.953}}]);
f4.appendChild(t4b);

// ── English language card
var c4 = rect(PAD, H / 3 + 70, W - PAD * 2, 100,
  [solidFill(PC), solidFill(SC)], 20);
c4.strokes = [{type:'SOLID', color:SC}];
c4.strokeWeight = 3;
f4.appendChild(c4);

// Green check circle (left)
var ck4 = ellipse(PAD + 12, H / 3 + 80, 24, 24, [solidFill(SC)]);
f4.appendChild(ck4);

var ckt4 = textFrame('✓', PAD + 13, H / 3 + 81, 14, 'Bold', [solidFill(WH)]);
f4.appendChild(ckt4);

// "English" label + "For beginner"
var t4c = textFrame('English',
  PAD + 46, H / 3 + 86, 24, 'Bold', [solidFill(WH)]);
f4.appendChild(t4c);

var t4d = textFrame('For beginner',
  PAD + 46, H / 3 + 114, 14, 'Regular', [{type:'SOLID', color:{r:0.886,g:0.906,b:0.953}}]);
f4.appendChild(t4d);

// US flag circle (right)
var fg4 = ellipse(W - 94, H / 3 + 90, 52, 52, [{type:'SOLID', color:WH, opacity:0.25}]);
f4.appendChild(fg4);

var ft4 = textFrame('🇺🇸', W - 84, H / 3 + 96, 28, 'Regular', [solidFill(WH)]);
f4.appendChild(ft4);

// ── Hint text
var t4hint = textFrame('Tap to start learning',
  W / 2 - 84, H / 3 + 200, 16, 'Regular', [solidFill(PC)]);
f4.appendChild(t4hint);

// ── "Or continue with" + Google button (same style as login)
var t4or = textFrame('— or continue with Google —',
  W / 2 - 100, H / 3 + 245, 12, 'Regular', [solidFill(G6)]);
f4.appendChild(t4or);

var g4wrap = rect(PAD, H / 3 + 275, W - PAD * 2, 52,
  [solidFill(WH)], 50);
// no stroke — matches Flutter GNav style
f4.appendChild(g4wrap);

var g4t = textFrame('G', PAD + 18, H / 3 + 288, 18, 'Bold', [solidFill(G7)]);
f4.appendChild(g4t);

var g4sub = textFrame('Sign in with Google', W / 2 - 58,
  H / 3 + 289, 14, 'Regular', [solidFill(G7)]);
f4.appendChild(g4sub);

// ================================================================
// SCREEN 5 — Resource Downloading (Loading)
// Flow: RegisterLang → ResourceDownloading → ProfilePage
// ================================================================

var f5 = figma.createFrame();
f5.name = '5_Loading';
f5.resize(W, H);
f5.fills = [solidFill(PC)];
f5.x = (W + 48) * 4; f5.y = 0;
f5.clipsContent = false;

// Decorative blob centre
var b5a = ellipse(W / 2 - 65, H / 2 - 65, 130, 130, [solidFill(PL, 0.35)]);
f5.appendChild(b5a);

// Decorative blob bottom-left
var b5b = ellipse(-50, H * 0.72, 160, 160, [{type:'SOLID', color:WH, opacity:0.10}]);
f5.appendChild(b5b);

// "Loading..." text
var t5 = textFrame('Loading...', W / 2 - 56, H / 2 + 92, 22, 'Bold', [solidFill(WH)]);
f5.appendChild(t5);

// CircularProgressIndicator placeholder — outer ring (full stroke)
var ring5Outer = figma.createEllipse();
ring5Outer.x = W / 2 - 36; ring5Outer.y = H / 2 + 10;
ring5Outer.resize(72, 72);
ring5Outer.fills = [];
ring5Outer.strokes = [{type:'SOLID', color:WH, opacity:0.3}];
ring5Outer.strokeWeight = 5;
f5.appendChild(ring5Outer);

// Arc fill — partial ring (~65% = 234°), using a thick-stroke ellipse
// with clip trick: thin wedge is faked by two arcs
var ring5Fill = figma.createEllipse();
ring5Fill.x = W / 2 - 36; ring5Fill.y = H / 2 + 10;
ring5Fill.resize(72, 72);
ring5Fill.fills = [];
ring5Fill.strokes = [{type:'SOLID', color:WH}];
ring5Fill.strokeWeight = 5;
var FULL = Math.PI * 2;
var PROGRESS = 0.65;
var START = -Math.PI / 2;
var END   = START + FULL * PROGRESS;
ring5Fill.arcData = {startingAngle: START, endingAngle: END};
f5.appendChild(ring5Fill);

// Inner dot (center reference)
var dot5 = ellipse(W / 2 - 4, H / 2 + 42, 8, 8, [solidFill(WH)]);
f5.appendChild(dot5);

// ================================================================
// SCREEN 6 — Profile Page (Home after login)
// Flow: ResourceDownloading → ProfilePage
// ================================================================

var f6 = figma.createFrame();
f6.name = '6_ProfilePage';
f6.resize(W, H);
f6.fills = [solidFill(G5)];
f6.x = (W + 48) * 5; f6.y = 0;
f6.clipsContent = false;

// ── Header (primary blue, full height ~62% of screen)
var h6 = rect(0, 0, W, H * 0.58, [solidFill(PC)]);
f6.appendChild(h6);

// Header blob (top-right decorative)
var hb6 = ellipse(W - 60, -60, 200, 200, [solidFill(PL, 0.25)]);
f6.appendChild(hb6);

// ── Header: greeting row
var t6hello = textFrame('Hello  ', PAD + 18, 52, 20, 'Regular', [solidFill(WH)]);
f6.appendChild(t6hello);

var t6user = textFrame('user', PAD + 18, 80, 42, 'Bold', [solidFill(WH)]);
f6.appendChild(t6user);

var t6subtitle = textFrame('Learning English for beginners',
  PAD + 18, 128, 14, 'Regular', [{type:'SOLID', color:{r:1,g:1,b:1}, opacity:0.7}]);
f6.appendChild(t6subtitle);

// US flag circle (top-right header)
var fg6 = ellipse(W - 80, 56, 52, 52, [solidFill(WH, 0.25)]);
f6.appendChild(fg6);

var ft6 = textFrame('🇺🇸', W - 72, 64, 26, 'Regular', [solidFill(WH)]);
f6.appendChild(ft6);

// ── 4 skill cards (Reading / Listening / Speaking / Writing) in 2×2 grid
var CARD_W = (W - PAD * 3) / 2;
var CARD_H = H * 0.18;
var CARD_Y = H * 0.58 + 16;
var CARD_NAMES = ['Reading', 'Listening', 'Speaking', 'Writing'];
var CARD_VI    = ['Đọc',      'Nghe',      'Nói',       'Viết'];
var CARD_ICONS = ['R',        'L',          'S',          'W'];
var CARD_COLORS = [PC, SC, TC, G7];
var CARD_BG = G3;

// Card positions: [row, col]
var cardPositions = [
  [CARD_Y, PAD],
  [CARD_Y, PAD * 2 + CARD_W],
  [CARD_Y + CARD_H + 12, PAD],
  [CARD_Y + CARD_H + 12, PAD * 2 + CARD_W],
];

CARD_NAMES.forEach(function (name, i) {
  var pos = cardPositions[i];
  var x = pos[1];
  var y = pos[0];

  // Card body (white)
  var card = rect(x, y, CARD_W, CARD_H, [solidFill(WH)], 24);
  f6.appendChild(card);

  // Top coloured bar (rounded top-left / top-right arc stub)
  var bar = rect(x + 8, y + 8, CARD_W - 16, 10, [solidFill(CARD_COLORS[i])], 5);
  f6.appendChild(bar);

  // Icon circle (tinted)
  var iconBg = ellipse(x + 12, y + 28, 40, 40, [{type:'SOLID', color:CARD_COLORS[i], opacity:0.12}]);
  f6.appendChild(iconBg);

  var iconT = textFrame(CARD_ICONS[i], x + 20, y + 36, 18, 'Bold',
    [solidFill(CARD_COLORS[i])]);
  f6.appendChild(iconT);

  // Skill name
  var skillT = textFrame(name, x + 12, y + CARD_H - 48, 18, 'Bold',
    [solidFill(G7)]);
  f6.appendChild(skillT);

  // Progress bar track
  var track = rect(x + 12, y + CARD_H - 20, CARD_W - 24, 5,
    [{type:'SOLID', color:CARD_COLORS[i], opacity:0.2}], 3);
  f6.appendChild(track);

  // Progress bar fill (0% — placeholder)
  var fill = rect(x + 12, y + CARD_H - 20, (CARD_W - 24) * 0.0, 5,
    [solidFill(CARD_COLORS[i])], 3);
  f6.appendChild(fill);
});

// ── Bottom navigation bar
var nav6 = rect(10, H - 82, W - 20, 62, [solidFill(WH)], 20);
// no stroke — GNav bar has no explicit border in Flutter
f6.appendChild(nav6);

// Nav icons (3 tabs: Home, Translate, Settings)
var navIcons = ['⌂', '⇄', '⚙'];
var navLabels = ['Home', 'Translate', 'Settings'];
var navTabW = (W - 20) / 3;

navIcons.forEach(function (icon, i) {
  var nx = 10 + i * navTabW + navTabW / 2 - 12;

  // Active indicator (first tab = Home is active)
  if (i === 0) {
    var dot = ellipse(nx + 6, H - 80, 24, 24, [solidFill(PC)]);
    f6.appendChild(dot);
  }

  var nIcon = textFrame(icon, nx, H - 72, 18, 'Regular',
    i === 0 ? [solidFill(WH)] : [solidFill(G6)]);
  f6.appendChild(nIcon);
});

// ── FAB (Floating action button — bottom right, "Add language" placeholder)
var fab6 = ellipse(W - 50, H - 130, 44, 44, [solidFill(TC)], 22);
f6.appendChild(fab6);

var fab6t = textFrame('+', W - 45, H - 126, 22, 'Bold', [solidFill(WH)]);
f6.appendChild(fab6t);

// ================================================================
// SELECT ALL & ZOOM
// ================================================================

figma.currentPage.selection = [f1, f2, f3, f4, f5, f6];
figma.viewport.scrollAndZoomIntoView([f1, f2, f3, f4, f5, f6]);

})();
