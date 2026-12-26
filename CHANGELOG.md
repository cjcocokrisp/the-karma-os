## The Karma OS Changelog

All manual updates will be documented in this file.

Semantic versions are used for versioning. In each version the number
represents what is described below:

- X: Major version, will be bumped when there is a drastic change
in config. For example, major styling or new apps that run system stuff like status bars etc.
- Y: Minor version, will be bumped when I add a new
program or something into the image that is not super
major.
- Z: Fixes, will be bumped when a fix needs to happen

### v2.1.1 - Some Small Package Changes

Date: December 26th, 2026

A couple of small font issues being fixed by moving codium to a flatpak along
with baking tailscale into the base image for easier use.

#### Contents
- Codium is now installed through a flatpak to fix the font issue
- Tailscale is now baked into the base image for easier use


### v2.1.0 - Some Dev Containers & Improvements

Date: December 6th, 2026

Dev containers for Python and Node along with various improvements that stem from some
font issues.

#### Contents
- New Dev Containers for Toolbox
  - Python
  - NodeJS
- Fixed window rule so spotify now shows up smaller in the special workspace
- Add gwenviewer for image viewing to the essentials nix module
- New packages to the gaming nix module
  - Wine
  - MangoHud
  - Java 25 runtime for Minecraft
  - Moved Prism Launcher to be installed via flatpak
- Installed some more fonts to fix some apps appearing with squares for a font due
to missing a font 

### v2.0.1 - The Discord Paradox

Date: November 27th, 2026

Vesktop was having issues with my mic so I moved to flatpak installed Discord.
Eventually I might move back to baking that into the image because flatpak and
vesktop both could not find local games.

#### Contents
- Switch Discord to the flatpak installation

### v2.0.0 - Soleil

Date: November 24th, 2026 

This is the first major release since the original version. A lot has changed here
and based on weird things of run into in my usage. A blog post will be up on my
blog (https://blog.cjcocokrisp.dev) soon talking about why I made the changes.

#### Contents
- Instead of using my own waybar, rofi, mako, eww, etc. Dux Modular Shell is now
the default
- User applications are now managed with Nix through home-manager (brew is still here)
  - Modules for installing have been added (dev, gaming, essentials, and homelab)
- A ton of new wallpapers have been added (and DMS supports on the fly color changing)
- There is now a migration guide from v1 to v2 in `docs/`
- Desktop adjustments docs has been updated for the new version
- Hyprland configs have been migrated to lua
- Login manager has been switched to ly from greetd + tuigreet
- File explorer switched to dolphin

### v1.4.2 - First Fix That Needed To Be Done

Date: August 12th, 2026

#### Contents
- Fixed an issue where the hyprland copr repo was not resolving for Fedora 43

### v1.4.1 - Hyprland Binds + Vars Fix

Date: June 19th, 2026

#### Contents
- Synced the following Hyprland files as they were not updated when I added window rules
  - `binds.conf`
  - `vars.conf`

### v1.4.0 - Development Patch

Date: June 14th, 2026

#### Contents
- Add gparted as a package for working with disk partitioning
- Added a new directory `toolbox/` with container images that can be used with toolbox for development
  - This can be accessed by going to where the repo is cloned on the system to build and then use locally
  - A container for Go development was added

### v1.3.0 - Splash Screen Patch

Date: May 28th, 2026

#### Contents
- Add plymouth splash screen
- Make systemd silent so it doesn't bleed through tuigreet + greetd
- Add window rules for bitwarden
- Add keybind for fullscreen
- Added the following packages
  - plymouth

### v1.2.0 - Controller Patch

Date: May 26th, 2026

#### Contents
- Added the following packages to use my leverless
  - lsusb
  - kernel-modules-extra

### v1.1.0 - Birthday Patch

Date: May 21st, 2026

Quick updates and some new packages for my 22nd birthday!

#### Contents
- Added keybinds and config for grouping in Hyprland
- Added some window rules for pop uppy things for better looks
- Added the following packages
  - tailscale
  - proton up
  - google emoji fonts

### v1.0.0 - Summer Fragrance

Date: May 16th, 2025

The first release of the image! This has been an idea in my head for
sometime now and I'm happy that I finally got around to completing it.
Switching to Hyprland has been such an awesome move and I can't wait to
use it more. I'm calling this theme summer fragrance based on [this](https://www.youtube.com/watch?v=v578L0gGcIU&themeRefresh=1)
music track.

#### Contents
- Hyprland is used for desktop environment
- Preconfigured dot files for Hyprland
- Pywal automatically generates a color scheme from predefined background image
- Brew is provided to install packages locally easier if its not baked into the image
- The following are installed for system related stuff
  - Status Bar - Waybar
  - Notifications - Mako
  - App Launcher - Rofi
  - Lock - Hyprlock
  - Screenshot tool - Hyprshot
  - Bluetooth applet - blueman-applet
  - Network applet - nm-applet
  - Widget Dashboard - eww
  - Terminal - kitty
  - Wallpaper tool - Hyprpaper
- The following CLI based programs are installed:
  - nvim
  - btop
  - tmux
- The below apps that I use are included:
  - Steam
  - Discord
  - Zen Browser
  - Spotify
  - Retroarch
  - EmulationStation DE
  - Bitwarden Password Manager
  - Visual Studio Code
- Set up instructions on how to download and get started using this image along with
information on using with multimonitor & ultrawide
