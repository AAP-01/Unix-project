# Solutions Compared

For each decision we compared at least two options for our scenario: a CS student sharing one computer between schoolwork and gaming.

## 1. Distribution

| | Pros | Cons |
|---|---|---|
| **Nyarch (chosen)** | Arch base with rolling updates and the AUR, so gaming software and drivers are current. Guided setup (Tour and Wizard). Themed and fun, so the student actually wants to use it. | Small team, niche OS, less documentation, updates can be inconsistent |
| **Arch** | Very large wiki and community, full control, minimal | Manual install takes much longer, no ready-made desktop or theming |
| **Ubuntu** | Beginner friendly, large community, stable releases | Older packages, Snap-based apps, heavier, not the look the student wants |

**Decision:** Nyarch. It gives the flexibility of Arch with an easy install.

## 2. Desktop environment

| | Pros | Cons |
|---|---|---|
| **KDE Plasma** | Highly customizable, built-in notification system that works with notify-send | More options can feel cluttered |
| **GNOME (Chosen)** | Tidy, minimal, simple to use | Harder to move buttons and icons, less customization |

**Decision:** KDE Plasma, for customization.

## 3. Keeping school and play separate

| | Pros | Cons |
|---|---|---|
| **Separate Linux user accounts (chosen)** | Enforced by the operating system, cannot be bypassed without the admin password, covers apps and websites | More setup, the user must log out to switch |
| **Browser extensions or focus apps** | Quick to install | One click to disable, only cover the browser |

**Decision:** separate accounts (`student_work` and `personal_play`).

## 4. Website blocking

| | Pros | Cons |
|---|---|---|
| **iptables owner rule (chosen)** | Blocks sites only for the student_work user, so personal_play is not affected | Based on IP addresses, which can change, and large sites use many (and IPv6) |
| **/etc/hosts** | Very simple | Applies to every user on the computer |

**Decision:** iptables, applied only to student_work. Focus mode is turned on and off by the user.

## 5. Scheduling

| | Pros | Cons |
|---|---|---|
| **cron (chosen)** | Simple, well known, one line per job | A job missed while the computer is off does not run later |
| **systemd timers** | Catch up on missed jobs, logs in journalctl | Two files per job, more setup |

**Decision:** cron for time tracking (every minute) and the weekly report.
