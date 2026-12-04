static char *font = "IosevkaNLNice Nerd Font:pixelsize=20:antialias=true:autohint=true";

static int borderpx = 12;

static char *shell = "/usr/bin/zsh";

static unsigned int blinktimeout = 0;

static int bellvolume = 0;

static const char *colorname[] = {
    /* Normal colors */
    "#282828", /* black */
    "#cc241d", /* red */
    "#98971a", /* green */
    "#d79921", /* yellow */
    "#458588", /* blue */
    "#b16286", /* magenta */
    "#689d6a", /* cyan */
    "#a89984", /* white */

    /* Bright colors */
    "#928374", /* bright black */
    "#fb4934", /* bright red */
    "#b8bb26", /* bright green */
    "#fabd2f", /* bright yellow */
    "#83a598", /* bright blue */
    "#d3869b", /* bright magenta */
    "#8ec07c", /* bright cyan */
    "#ebdbb2", /* bright white */

    [255] = 0,

    /* Default colors */
    "#ebdbb2", /* default foreground */
    "#504945", /* default background */
    "#ebdbb2", /* default cursor */
    "#282828", /* reverse cursor */
};

static Shortcut shortcuts[] = {
    // ... add these
    { ControlMask, XK_equal, zoom,      {.f = +3} },
    { ControlMask, XK_minus, zoom,      {.f = -3} },
    { ControlMask, XK_0,     zoomreset, {.f =  0} },
};
