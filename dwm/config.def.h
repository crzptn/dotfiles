/* See LICENSE file for copyright and license details. */
#include <X11/XF86keysym.h>

/* appearance */
static const unsigned int borderpx  = 3;        
static const unsigned int snap      = 32;       
static const unsigned int gappih    = 10;       
static const unsigned int gappiv    = 10;       
static const unsigned int gappoh    = 10;       
static const unsigned int gappov    = 10;       
static const int smartgaps          = 0;        
static const int showbar            = 1;        
static const int topbar             = 1;        
static const char *fonts[] = {"JetBrainsMono Nerd Font Mono:size=10" };
static const char dmenufont[]       = "monospace:size=10";
static const char col_gray1[]       = "#222222";
static const char col_gray2[]       = "#444444";
static const char col_gray3[]       = "#bbbbbb";
static const char col_gray4[]       = "#eeeeee";
static const char col_cyan[]        = "#005577";
static const char col_dark_blue[]   = "#00001c";
static const char col_fg[]          = "#f8e8c8";
static const char *colors[][3]      = {
	/*               fg         bg         border   */
	[SchemeNorm] = { col_fg, col_dark_blue, col_gray2 },
	[SchemeSel]  = { col_gray4, col_cyan,  col_cyan  },
};

static const char *tags[] = { "1", "2", "3", "4", "5", "6", "7", "8", "9" };

static const Rule rules[] = {
	/* xprop(1):
	 *	WM_CLASS(STRING) = instance, class
	 *	WM_NAME(STRING) = title
	 */
	/* class      instance    title       tags mask     isfloating   monitor */
	{ "Gimp",     NULL,       NULL,       0,            1,           -1 },
	{ "Firefox",  NULL,       NULL,       1 << 8,       0,           -1 },
};

static const float mfact     = 0.55; 
static const int nmaster     = 1;    
static const int resizehints = 1;    
static const int lockfullscreen = 1; 
static const int refreshrate = 120;  

static const Layout layouts[] = {
	/* symbol     arrange function */
	{ "[]=",      tile },    
	{ "><>",      NULL },    
	{ "[M]",      monocle },
};

#define MODKEY Mod1Mask
#define TAGKEYS(KEY,TAG) \
	{ MODKEY,                       KEY,      view,           {.ui = 1 << TAG} }, \
	{ MODKEY|ControlMask,           KEY,      toggleview,     {.ui = 1 << TAG} }, \
	{ MODKEY|ShiftMask,             KEY,      tag,            {.ui = 1 << TAG} }, \
	{ MODKEY|ControlMask|ShiftMask, KEY,      toggletag,      {.ui = 1 << TAG} },

/* helper for spawning shell commands in the pre dwm-5.0 fashion */
#define SHCMD(cmd) { .v = (const char*[]){ "/bin/sh", "-c", cmd, NULL } }

/* commands */
static char dmenumon[2] = "0"; 
static const char *dmenucmd[] = { "dmenu_run", "-m", dmenumon, "-fn", dmenufont, "-nb", col_gray1, "-nf", col_gray3, "-sb", col_cyan, "-sf", col_gray4, NULL };
static const char *termcmd[]  = { "kitty", NULL };
static const char *kittycmd[] = { "kitty", NULL};
static const char *browsercmd[] = { "/bin/mullvad-browser", NULL};
static const char *alsacmd[] = { "kitty", "-e", "alsamixer", NULL };
static const char *scrotcmd[] = { "scrot", "-s", NULL };
static const char *filecmd[] = {"thunar", NULL} ;
// static const char *signalcmd[] = {"flatpak" ,"run","org.signal.Signal", NULL};
static const char *spotifycmd[] = {"flatpak" ,"run","com.spotify.Client", NULL};

static const char *upvol[]   = { "/usr/bin/pactl", "set-sink-volume", "0", "+5%",     NULL };
static const char *downvol[] = { "/usr/bin/pactl", "set-sink-volume", "0", "-5%",     NULL };
static const char *mutevol[] = { "/usr/bin/pactl", "set-sink-mute",   "0", "toggle",  NULL };

static const char *upbacklight[] = {"/usr/bin/brightnessctl", "set", "+10%", NULL};
static const char *downbacklight[] = {"/usr/bin/brightnessctl", "set", "10%-", NULL};


static const char *upmic[]   = { "/usr/bin/pactl", "set-source-volume", "@DEFAULT_SOURCE@", "+5%", NULL };
static const char *downmic[] = { "/usr/bin/pactl", "set-source-volume", "@DEFAULT_SOURCE@", "-5%", NULL };
static const char *mutemic[] = { "/usr/bin/pactl", "set-source-mute",   "@DEFAULT_SOURCE@", "toggle", NULL };

static const Key keys[] = {
	/* modifier                     key        function        argument */
	{ MODKEY,                       XK_p,      spawn,          {.v = dmenucmd } },
	{ MODKEY|ShiftMask,             XK_Return, spawn,          {.v = kittycmd} },
  { MODKEY|ControlMask,           XK_t,      spawn,          {.v = termcmd } },
  { MODKEY|ControlMask,           XK_b,      spawn,          {.v = browsercmd } },
  { MODKEY|ControlMask,           XK_f,      spawn,          {.v = filecmd } },
  { MODKEY|ControlMask,           XK_v,      spawn,          {.v = alsacmd } },
  { MODKEY|ControlMask,           XK_s,      spawn,          {.v = spotifycmd } },
  // { MODKEY|ControlMask,           XK_p,      spawn,          {.v = scrotcmd } },
  { 0,                      		  XK_F5,     spawn, 				 {.v = downbacklight } },
  { 0,                      		  XK_F6,     spawn, 				 {.v = upbacklight } },
  { 0,                      		  XK_F1,     spawn, 				 {.v = mutevol } },
  { 0,                      		  XK_F2,     spawn, 				 {.v = downvol } },
  { 0,                      		  XK_F3,     spawn, 				 {.v = upvol } },
  { 0,                      		  XF86XK_AudioLowerVolume, spawn, {.v = downvol } },
  { 0,                      		  XF86XK_AudioMute, spawn, {.v = mutevol } },
  { 0,                      		  XF86XK_AudioRaiseVolume, spawn, {.v = upvol   } },
  { 0,                      		  XF86XK_AudioRaiseVolume, spawn, {.v = upvol   } },
  { 0, 														XK_F10, 										spawn, {.v = upmic   } },  /* increase mic input */
  { 0, 														XK_F9,  										spawn, {.v = downmic } },  /* decrease mic input */
  { 0, 														XK_F4,  										spawn, {.v = mutemic } },  /* disable/enable mic */
	{ MODKEY,                       XK_b,      togglebar,      {0} },
	{ MODKEY,                       XK_j,      focusstack,     {.i = +1 } },
	{ MODKEY,                       XK_k,      focusstack,     {.i = -1 } },
	{ MODKEY,                       XK_i,      incnmaster,     {.i = +1 } },
	{ MODKEY,                       XK_d,      incnmaster,     {.i = -1 } },
	{ MODKEY,                       XK_h,      setmfact,       {.f = -0.05} },
	{ MODKEY,                       XK_l,      setmfact,       {.f = +0.05} },
	{ MODKEY|Mod4Mask,              XK_h,      incrgaps,       {.i = +1 } },
	{ MODKEY|Mod4Mask,              XK_l,      incrgaps,       {.i = -1 } },
	{ MODKEY|Mod4Mask|ShiftMask,    XK_h,      incrogaps,      {.i = +1 } },
	{ MODKEY|Mod4Mask|ShiftMask,    XK_l,      incrogaps,      {.i = -1 } },
	{ MODKEY|Mod4Mask|ControlMask,  XK_h,      incrigaps,      {.i = +1 } },
	{ MODKEY|Mod4Mask|ControlMask,  XK_l,      incrigaps,      {.i = -1 } },
	{ MODKEY|Mod4Mask,              XK_0,      togglegaps,     {0} },
	{ MODKEY|Mod4Mask|ShiftMask,    XK_0,      defaultgaps,    {0} },
	{ MODKEY,                       XK_y,      incrihgaps,     {.i = +1 } },
	{ MODKEY,                       XK_o,      incrihgaps,     {.i = -1 } },
	{ MODKEY|ControlMask,           XK_y,      incrivgaps,     {.i = +1 } },
	{ MODKEY|ControlMask,           XK_o,      incrivgaps,     {.i = -1 } },
	{ MODKEY|Mod4Mask,              XK_y,      incrohgaps,     {.i = +1 } },
	{ MODKEY|Mod4Mask,              XK_o,      incrohgaps,     {.i = -1 } },
	{ MODKEY|ShiftMask,             XK_y,      incrovgaps,     {.i = +1 } },
	{ MODKEY|ShiftMask,             XK_o,      incrovgaps,     {.i = -1 } },
	{ MODKEY,                       XK_Return, zoom,           {0} },
	{ MODKEY,                       XK_Tab,    view,           {0} },
	{ MODKEY,             					XK_q,      killclient,     {0} },
	{ MODKEY,                       XK_t,      setlayout,      {.v = &layouts[0]} },
	{ MODKEY,                       XK_f,      setlayout,      {.v = &layouts[1]} },
	{ MODKEY,                       XK_m,      setlayout,      {.v = &layouts[2]} },
	{ MODKEY,                       XK_space,  setlayout,      {0} },
	{ MODKEY|ShiftMask,             XK_space,  togglefloating, {0} },
	{ MODKEY,                       XK_0,      view,           {.ui = ~0 } },
	{ MODKEY|ShiftMask,             XK_0,      tag,            {.ui = ~0 } },
	{ MODKEY,                       XK_comma,  focusmon,       {.i = -1 } },
	{ MODKEY,                       XK_period, focusmon,       {.i = +1 } },
	{ MODKEY|ShiftMask,             XK_comma,  tagmon,         {.i = -1 } },
	{ MODKEY|ShiftMask,             XK_period, tagmon,         {.i = +1 } },
	TAGKEYS(                        XK_1,                      0)
	TAGKEYS(                        XK_2,                      1)
	TAGKEYS(                        XK_3,                      2)
	TAGKEYS(                        XK_4,                      3)
	TAGKEYS(                        XK_5,                      4)
	TAGKEYS(                        XK_6,                      5)
	TAGKEYS(                        XK_7,                      6)
	TAGKEYS(                        XK_8,                      7)
	TAGKEYS(                        XK_9,                      8)
	{ MODKEY| ShiftMask,             XK_q,      quit,           {0} },
{ 0, XK_Print, spawn, SHCMD("mkdir -p \"$HOME/Pictures/Screenshots\" && scrot -s \"$HOME/Pictures/Screenshots/screenshot-%Y%m%d-%H%M%S.png\"") },
//  { 0, XK_Print, spawn, SHCMD("scrot -s ~/Pictures/Screenshots/screenshot-%Y%m%d-%H%M%S.png") },
};

static const Button buttons[] = {
	/* click                event mask      button          function        argument */
	{ ClkLtSymbol,          0,              Button1,        setlayout,      {0} },
	{ ClkLtSymbol,          0,              Button3,        setlayout,      {.v = &layouts[2]} },
	{ ClkWinTitle,          0,              Button2,        zoom,           {0} },
	{ ClkStatusText,        0,              Button2,        spawn,          {.v = termcmd } },
	{ ClkClientWin,         MODKEY,         Button1,        movemouse,      {0} },
	{ ClkClientWin,         MODKEY,         Button2,        togglefloating, {0} },
	{ ClkClientWin,         MODKEY,         Button3,        resizemouse,    {0} },
	{ ClkTagBar,            0,              Button1,        view,           {0} },
	{ ClkTagBar,            0,              Button3,        toggleview,     {0} },
	{ ClkTagBar,            MODKEY,         Button1,        tag,            {0} },
	{ ClkTagBar,            MODKEY,         Button3,        toggletag,      {0} },
};
