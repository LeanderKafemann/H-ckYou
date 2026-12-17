#!/bin/bash
#
#  🍕  kinglele.command  —  a friendly "lock your screen!" prank
#  --------------------------------------------------------------
#  Harmless & fully reversible. It:
#    1. floats a giant pizza that chases the pointer (~25s, auto-stops)
#    2. opens a few silly browser tabs
#    3. runs fake "hacking" spam in this Terminal window
#    4. pops a "hacked by KingLele" message
#
#  Nothing is deleted, installed, or changed permanently.
#  Only run it on a friend's Mac who'll laugh about it. 🙂
#
#  How to run on the target:
#    • AirDrop this file (it lands in ~/Downloads), then
#    • double-click it and click "Open"      ...or, from a Terminal:
#    • bash ~/Downloads/kinglele.command
#

# ---------------------------------------------------------------------------
# 1) PIZZA POINTER — a 🍕 overlay that follows the mouse on every screen.
#    Click-through (victim can still use the Mac) and self-destructs after
#    25 seconds, so the real pointer is never lost. No dependencies: this is
#    plain JavaScript-for-Automation (osascript), built into macOS.
# ---------------------------------------------------------------------------
osascript -l JavaScript <<'JXA' &
ObjC.import('Cocoa');
var app = $.NSApplication.sharedApplication;
app.setActivationPolicy(1); // accessory: no Dock icon, never steals focus
var screens = $.NSScreen.screens, n = screens.count, wins = [], items = [];
for (var i = 0; i < n; i++) {
  var f = screens.objectAtIndex(i).frame;
  var win = $.NSWindow.alloc.initWithContentRectStyleMaskBackingDefer(f, 0, 2, false);
  win.setOpaque(false);
  win.setBackgroundColor($.NSColor.clearColor);
  win.setLevel(1000);             // float above normal windows
  win.setIgnoresMouseEvents(true); // click-through
  win.setHasShadow(false);
  win.setCollectionBehavior(1);   // show on all Spaces
  var label = $.NSTextField.alloc.initWithFrame($.NSMakeRect(0, 0, 160, 160));
  label.setStringValue('🍕');
  label.setBezeled(false);
  label.setDrawsBackground(false);
  label.setEditable(false);
  label.setSelectable(false);
  label.setFont($.NSFont.systemFontOfSize(120));
  win.contentView.addSubview(label);
  win.orderFrontRegardless;
  wins.push(win);
  items.push({ label: label, ox: f.origin.x, oy: f.origin.y });
}
var start = $.NSDate.date;
$.NSTimer.scheduledTimerWithTimeIntervalRepeatsBlock(0.016, true, function (t) {
  var p = $.NSEvent.mouseLocation;
  for (var i = 0; i < items.length; i++)
    items[i].label.setFrameOrigin($.NSMakePoint(p.x - items[i].ox - 80, p.y - items[i].oy - 80));
  if ($.NSDate.date.timeIntervalSinceDate(start) > 25.0) {
    t.invalidate;
    for (var j = 0; j < wins.length; j++) wins[j].orderOut($());
    app.terminate($());
  }
});
app.run;
JXA

# ---------------------------------------------------------------------------
# 2) FAKE "HACKING" SPAM in this Terminal window
# ---------------------------------------------------------------------------
clear
printf '\033[1;32m'   # bold green (stays green until reset)
echo "╔════════════════════════════════════════════════╗"
echo "║   K I N G L E L E   ·   r e m o t e   s h e l l   ║"
echo "╚════════════════════════════════════════════════╝"
sleep 0.5
echo "[*] establishing reverse tunnel..."
sleep 0.5
for i in $(seq 1 16); do
  hex=$(head -c 8 /dev/urandom | xxd -p)
  ip="$((RANDOM%223+1)).$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256))"
  printf "[%02d] %-16s 0x%s  \033[33m... OK\033[1;32m\n" "$i" "$ip" "$hex"
  sleep 0.08
done
printf '[*] bypassing firewall ........ \033[33mdone\033[1;32m\n';   sleep 0.3
printf '[*] locating snacks ........... \033[33m🍕 found\033[1;32m\n'; sleep 0.3
printf '[*] uploading meme payload .... \033[33m100%%\033[1;32m\n';  sleep 0.4
echo
echo "   ██   ██ ██ ███    ██  ██████  ██      ███████ ██      ███████"
echo "   ██  ██  ██ ████   ██ ██       ██      ██      ██      ██     "
echo "   █████   ██ ██ ██  ██ ██   ███ ██      █████   ██      █████  "
echo "   ██  ██  ██ ██  ██ ██ ██    ██ ██      ██      ██      ██     "
echo "   ██   ██ ██ ██   ████  ██████  ███████ ███████ ███████ ███████"
echo
printf '\033[0m'     # reset colors

# ---------------------------------------------------------------------------
# 3) OPEN A FEW SILLY TABS
# ---------------------------------------------------------------------------
for url in \
  "https://www.youtube.com/watch?v=dQw4w9WgXcQ" \
  "https://pointerpointer.com" \
  "https://theuselessweb.com" \
  "https://cat-bounce.com" ; do
  open "$url"
  sleep 0.3
done

# ---------------------------------------------------------------------------
# 4) THE MESSAGE
# ---------------------------------------------------------------------------
osascript <<'OSA'
display dialog "💀🍕  YOU'VE BEEN HACKED BY KingLele  🍕💀" & return & return & "Never leave your laptop unguarded again!" & return & "Lock your screen next time:  Control + Command + Q 😎" buttons {"I'll lock it, I promise 😳"} default button 1 with title "KingLele was here" with icon caution giving up after 120
OSA

echo
printf '\033[1;35m%s\033[0m\n' "💜  (the pizza pointer disappears on its own in a few seconds)"
