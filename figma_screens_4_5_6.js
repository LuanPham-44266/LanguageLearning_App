// ================================================================
// LUNAH APP — SCREEN 4: Register | SCREEN 5: Language | SCREEN 6: Loading
// Figma Plugin Script
// ================================================================

(function () {

var W = 390, H = 844, PAD = 24;

// ── PALETTE ──
var PC = {r:0.231, g:0.510, b:0.965};   // #3B82F6 — Primary Blue
var PL = {r:0.937, g:0.969, b:1.000};   // #EEF5FF — Primary Light
var WH = {r:1,    g:1,    b:1};         // White
var G5 = {r:0.973, g:0.980, b:0.988};   // #F8FBFD — Light Gray (input bg)
var G6 = {r:0.278, g:0.353, b:0.404};   // #476769 — Body text gray
var G9 = {r:0.059, g:0.090, b:0.165};   // #0F172A — Dark (password dots)
var TC = {r:0.961, g:0.620, b:0.043};   // #F59E0B — Orange accent (Login link)
var GR = {r:0.122, g:1.000, b:0.525};   // #1FFF86 — Green check

var INTER_R = {family:'Inter', style:'Regular'};
var INTER_B = {family:'Inter', style:'Bold'};

// ================================================================
// SCREEN 4 — REGISTER
// ================================================================
var f4 = figma.createFrame();
f4.name = '4_Register';
f4.resize(W, H);
f4.fills = [{type:'SOLID', color:WH}];
f4.x = 0; f4.y = 0;
f4.clipsContent = false;

// Header background (primary blue)
var r4h = figma.createRectangle();
r4h.x = 0; r4h.y = 0;
r4h.resize(W, H / 3.2 + 10);
r4h.fills = [{type:'SOLID', color:PC}];
f4.appendChild(r4h);

// Decorative blob (top-right, light blue, low opacity)
var c4a = figma.createEllipse();
c4a.x = W - 130; c4a.y = -30;
c4a.resize(160, 160);
c4a.fills = [{type:'SOLID', color:PL, opacity:0.3}];
f4.appendChild(c4a);

// Header title text
var t4a = figma.createText();
t4a.characters = 'Hi user\nRegister';
t4a.fontSize = 36;
t4a.fontName = INTER_B;
t4a.fills = [{type:'SOLID', color:WH}];
t4a.x = PAD; t4a.y = H / 3.2 - 130;
t4a.lineHeight = {value: 44, unit: 'PIXELS'};
f4.appendChild(t4a);

// ── INPUT: USERNAME ──
var r4u = figma.createRectangle();
r4u.x = PAD; r4u.y = H / 3.2 + 24;
r4u.resize(W - PAD * 2, 56);
r4u.fills = [{type:'SOLID', color:G5}];
r4u.cornerRadius = 20;
f4.appendChild(r4u);

var t4ula = figma.createText();
t4ula.characters = 'Username';
t4ula.fontSize = 13; t4ula.fontName = INTER_R;
t4ula.fills = [{type:'SOLID', color:PC}];
t4ula.x = PAD + 16; t4ula.y = H / 3.2 + 30;
f4.appendChild(t4ula);

var t4ulb = figma.createText();
t4ulb.characters = 'Pick an username';
t4ulb.fontSize = 15; t4ulb.fontName = INTER_R;
t4ulb.fills = [{type:'SOLID', color:G6}];
t4ulb.x = PAD + 16; t4ulb.y = H / 3.2 + 52;
f4.appendChild(t4ulb);

// ── INPUT: EMAIL ──
var r4e = figma.createRectangle();
r4e.x = PAD; r4e.y = H / 3.2 + 100;
r4e.resize(W - PAD * 2, 56);
r4e.fills = [{type:'SOLID', color:G5}];
r4e.cornerRadius = 20;
f4.appendChild(r4e);

var t4ela = figma.createText();
t4ela.characters = 'Email';
t4ela.fontSize = 13; t4ela.fontName = INTER_R;
t4ela.fills = [{type:'SOLID', color:PC}];
t4ela.x = PAD + 16; t4ela.y = H / 3.2 + 106;
f4.appendChild(t4ela);

var t4elb = figma.createText();
t4elb.characters = 'Enter your email id';
t4elb.fontSize = 15; t4elb.fontName = INTER_R;
t4elb.fills = [{type:'SOLID', color:G6}];
t4elb.x = PAD + 16; t4elb.y = H / 3.2 + 128;
f4.appendChild(t4elb);

// ── INPUT: PASSWORD ──
var r4p = figma.createRectangle();
r4p.x = PAD; r4p.y = H / 3.2 + 176;
r4p.resize(W - PAD * 2, 56);
r4p.fills = [{type:'SOLID', color:G5}];
r4p.cornerRadius = 20;
f4.appendChild(r4p);

var t4pla = figma.createText();
t4pla.characters = 'Password';
t4pla.fontSize = 13; t4pla.fontName = INTER_R;
t4pla.fills = [{type:'SOLID', color:PC}];
t4pla.x = PAD + 16; t4pla.y = H / 3.2 + 182;
f4.appendChild(t4pla);

var t4plb = figma.createText();
t4plb.characters = 'Enter a password';
t4plb.fontSize = 15; t4plb.fontName = INTER_R;
t4plb.fills = [{type:'SOLID', color:G9}];
t4plb.x = PAD + 16; t4plb.y = H / 3.2 + 204;
f4.appendChild(t4plb);

// ── SIGN UP BUTTON ──
var r4su = figma.createRectangle();
r4su.x = PAD; r4su.y = H / 3.2 + 258;
r4su.resize(W - PAD * 2, 52);
r4su.fills = [{type:'SOLID', color:PC}];
r4su.cornerRadius = 20;
f4.appendChild(r4su);

var t4su = figma.createText();
t4su.characters = 'Sign up';
t4su.fontSize = 17; t4su.fontName = INTER_B;
t4su.fills = [{type:'SOLID', color:WH}];
t4su.x = W / 2 - 32; t4su.y = H / 3.2 + 270;
f4.appendChild(t4su);

// ── ALREADY HAVE ACCOUNT ──
var t4dl = figma.createText();
t4dl.characters = 'Already have an account? ';
t4dl.fontSize = 13; t4dl.fontName = INTER_R;
t4dl.fills = [{type:'SOLID', color:G6}];
t4dl.x = W / 2 - 100; t4dl.y = H / 3.2 + 328;
f4.appendChild(t4dl);

var t4si = figma.createText();
t4si.characters = 'Login';
t4si.fontSize = 13; t4si.fontName = INTER_B;
t4si.fills = [{type:'SOLID', color:TC}];
t4si.x = W / 2 + 68; t4si.y = H / 3.2 + 328;
f4.appendChild(t4si);

// ================================================================
// SCREEN 5 — LANGUAGE SELECTION
// ================================================================
var f5 = figma.createFrame();
f5.name = '5_Language';
f5.resize(W, H);
f5.fills = [{type:'SOLID', color:WH}];
f5.x = W + 48; f5.y = 0;
f5.clipsContent = false;

// Header bar (primary blue, rounded bottom corners)
var r5h = figma.createRectangle();
r5h.x = 0; r5h.y = 0;
r5h.resize(W, H / 4 + 36);
r5h.fills = [{type:'SOLID', color:PC}];
r5h.cornerRadius = 30;
f5.appendChild(r5h);

// Decorative circle (top-right, light blue)
var c5a = figma.createEllipse();
c5a.x = W - 70; c5a.y = -40;
c5a.resize(180, 180);
c5a.fills = [{type:'SOLID', color:PL, opacity:0.25}];
f5.appendChild(c5a);

// Header texts
var t5a = figma.createText();
t5a.characters = 'Học Tiếng Anh';
t5a.fontSize = 30; t5a.fontName = INTER_B;
t5a.fills = [{type:'SOLID', color:WH}];
t5a.x = PAD; t5a.y = H / 4 - 30;
f5.appendChild(t5a);

var t5b = figma.createText();
t5b.characters = 'Không ngại khó';
t5b.fontSize = 16; t5b.fontName = INTER_R;
t5b.fills = [{type:'SOLID', color:{r:0.886, g:0.906, b:0.953}}];
t5b.x = PAD; t5b.y = H / 4 + 6;
f5.appendChild(t5b);

// ── ENGLISH LANGUAGE CARD ──
var r5c = figma.createRectangle();
r5c.x = PAD; r5c.y = H / 4 + 60;
r5c.resize(W - PAD * 2, 100);
r5c.fills = [{type:'SOLID', color:PC}];
r5c.cornerRadius = 20;
f5.appendChild(r5c);

// Green check circle (left side of card)
var c5ck = figma.createEllipse();
c5ck.x = PAD + 10; c5ck.y = H / 4 + 72;
c5ck.resize(24, 24);
c5ck.fills = [{type:'SOLID', color:GR}];
f5.appendChild(c5ck);

var t5ck = figma.createText();
t5ck.characters = '✓';
t5ck.fontSize = 13; t5ck.fontName = INTER_B;
t5ck.fills = [{type:'SOLID', color:WH}];
t5ck.x = PAD + 12; t5ck.y = H / 4 + 73;
f5.appendChild(t5ck);

// Language name
var t5d = figma.createText();
t5d.characters = 'English';
t5d.fontSize = 24; t5d.fontName = INTER_B;
t5d.fills = [{type:'SOLID', color:WH}];
t5d.x = PAD + 44; t5d.y = H / 4 + 80;
f5.appendChild(t5d);

// Level subtitle
var t5e = figma.createText();
t5e.characters = 'For beginner';
t5e.fontSize = 14; t5e.fontName = INTER_R;
t5e.fills = [{type:'SOLID', color:{r:0.886, g:0.906, b:0.953}}];
t5e.x = PAD + 44; t5e.y = H / 4 + 108;
f5.appendChild(t5e);

// US flag circle (right side of card)
var c5f = figma.createEllipse();
c5f.x = W - 88; c5f.y = H / 4 + 84;
c5f.resize(52, 52);
c5f.fills = [{type:'SOLID', color:WH, opacity:0.25}];
f5.appendChild(c5f);

var t5f = figma.createText();
t5f.characters = '🇺🇸';
t5f.fontSize = 28;
t5f.fontName = INTER_R;
t5f.fills = [{type:'SOLID', color:WH}];
t5f.x = W - 80; t5f.y = H / 4 + 92;
f5.appendChild(t5f);

// ── CONTINUE / HINT TEXT ──
var t5hint = figma.createText();
t5hint.characters = 'Tap to start learning';
t5hint.fontSize = 16; t5hint.fontName = INTER_R;
t5hint.fills = [{type:'SOLID', color:PC}];
t5hint.x = W / 2 - 82; t5hint.y = H / 4 + 192;
f5.appendChild(t5hint);

// ================================================================
// SCREEN 6 — RESOURCE DOWNLOADING / LOADING
// ================================================================
var f6 = figma.createFrame();
f6.name = '6_Loading';
f6.resize(W, H);
f6.fills = [{type:'SOLID', color:PC}];
f6.x = (W + 48) * 2; f6.y = 0;
f6.clipsContent = false;

// Decorative blobs (matching InitPage style)
var c6a = figma.createEllipse();
c6a.x = W / 2 - 60; c6a.y = H / 2 - 60;
c6a.resize(120, 120);
c6a.fills = [{type:'SOLID', color:PL, opacity:0.3}];
f6.appendChild(c6a);

var c6b = figma.createEllipse();
c6b.x = -60; c6b.y = H * 0.7;
c6b.resize(160, 160);
c6b.fills = [{type:'SOLID', color:WH, opacity:0.12}];
f6.appendChild(c6b);

// Loading title
var t6a = figma.createText();
t6a.characters = 'Loading...';
t6a.fontSize = 22; t6a.fontName = INTER_B;
t6a.fills = [{type:'SOLID', color:WH}];
t6a.x = W / 2 - 58; t6a.y = H / 2 + 90;
f6.appendChild(t6a);

// Progress bar track
var r6bar = figma.createRectangle();
r6bar.x = PAD + 40; r6bar.y = H / 2 + 130;
r6bar.resize(W - PAD * 2 - 80, 6);
r6bar.fills = [{type:'SOLID', color:PL, opacity:0.5}];
r6bar.cornerRadius = 3;
f6.appendChild(r6bar);

// Progress bar fill (animated placeholder — 60%)
var r6fill = figma.createRectangle();
r6fill.x = PAD + 40; r6fill.y = H / 2 + 130;
r6fill.resize((W - PAD * 2 - 80) * 0.6, 6);
r6fill.fills = [{type:'SOLID', color:WH, opacity:0.8}];
r6fill.cornerRadius = 3;
f6.appendChild(r6fill);

// ================================================================
// SELECT ALL & ZOOM
// ================================================================
figma.currentPage.selection = [f4, f5, f6];
figma.viewport.scrollAndZoomIntoView([f4, f5, f6]);

})();
