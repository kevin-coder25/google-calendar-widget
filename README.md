# Google Calendar & Reminder Widget

A glass-style desktop widget for GNOME that shows your Google Calendar and Google Tasks in the top-right corner of the desktop.

It is a GNOME Shell extension that runs a GTK 4 widget written in Python. Calendars and tasks come from Evolution Data Server, and Google sign-in is handled by GNOME Online Accounts, so there is no API key to set up.

## Features

- **Calendar:** month view with coloured event dots, the selected day's agenda, and upcoming events when that day is empty
- **Reminders:** add, complete and delete Google Tasks, with a due date of today, tomorrow, the selected day or none
- **Accounts:** add or manage one or more Google accounts from the widget
- **Sync:** shows locally cached data first, then refreshes every 5 minutes or on demand
- **Themes:** light, dark, or follow the system
- **Motion:** a subtle 3D tilt that respects GNOME's animation setting
- **Recovery:** the extension restarts the widget if it crashes or freezes

## Requirements

- GNOME Shell 48, 49, 50 or 51 on **Wayland**
- Python 3.10 or newer, with PyGObject and pycairo
- GTK 4, Evolution Data Server and GNOME Online Accounts

On Fedora:

```bash
sudo dnf install python3-gobject python3-cairo gtk4 evolution-data-server gnome-online-accounts
```

Frosted-glass blur needs GTK 4.24 or newer and a compositor that supports background blur. Without it, the widget uses solid glass.

## Install

```bash
git clone https://github.com/kevin-coder25/google-calendar-widget.git
cd google-calendar-widget
./install.sh
```

Log out and back in, then enable the extension if it is not already on:

```bash
gnome-extensions enable google-calendar-widget@kevin.local
```

To update, run `git pull` and `./install.sh` again, then log out and back in. Your settings are kept.

## Connect Google

1. Click the person icon on the widget, then **Add Google account**.
2. Finish signing in with Google in your browser.
3. Keep **Calendar** turned on for the account in GNOME Settings → Online Accounts.

Your calendars appear shortly afterwards.

## Settings

The theme can be changed from the widget. It is saved in `~/.config/google-calendar-widget/settings.ini`:

```ini
[appearance]
theme=system
```

Valid values are `light`, `dark` and `system`.

## Privacy and security

- The widget never sees your Google password. GNOME Online Accounts handles sign-in.
- It borrows a short-lived access token only to fetch your profile picture from Google. The token and picture are kept in memory and not written to disk by the widget.
- This repository contains no credentials or calendar data. `.gitignore` excludes common credential files, calendar exports, databases and logs.

If you open an issue, remove email addresses and event details from any logs or screenshots first.

## Troubleshooting

Check for problems with styling and calendar access (prints counts, not event details):

```bash
python3 google-calendar-widget@kevin.local/widget.py --self-test
```

Follow the widget's messages:

```bash
journalctl --user -f | grep GoogleCalendarWidget
```

| Problem | Try |
| --- | --- |
| No events | Check that Calendar is on for the account in Online Accounts, then click the refresh button |
| "Sign in again" | Click **Manage** next to the account and renew the sign-in |
| Widget does not appear | Make sure you are on Wayland and have logged out and back in after installing |

## Uninstall

```bash
gnome-extensions disable google-calendar-widget@kevin.local
rm -r ~/.local/share/gnome-shell/extensions/google-calendar-widget@kevin.local
rm -r ~/.config/google-calendar-widget
```

Google accounts stay in GNOME Settings until you remove them there.

## Project layout

```text
├── install.sh                              Installer for the current user
├── config/google-calendar-widget/
│   └── settings.ini                        Default settings
└── google-calendar-widget@kevin.local/
    ├── metadata.json                       Extension details
    ├── extension.js                        Starts, positions and monitors the widget
    └── widget.py                           The widget and its calendar access
```
