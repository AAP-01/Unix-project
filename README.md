# Unix-project
End of semester project for Unix (420-321-VA), Fall 2026.

## Scenario
A Computer Science student uses Nyarch Linux as their main laptop or desktop for both schoolwork and gaming. It is easy to get distracted when Steam, Discord and streaming sites are one click away while finishing a lab or studying for an exam.

Our solution splits the system into separate user accounts and uses Linux permissions, sudo rules, Bash scripts and cron jobs to keep a boundary between school time and free time.

## About Nyarch
Nyarch is a Linux distro built directly on Arch, with anime-themed elements and custom apps. It is supported by a small team, so it should be treated as a niche OS.

## Accounts
- **admin**: the only account for maintenance and setup
- **student_work**: school account, can turn on focus mode
- **personal_play**: play account for gaming and anime

## Scripts (in `Scripts/`)
| Script | What it does |
|---|---|
| `make_groups.sh` | Creates the groups, the two user accounts and the shared log file |
| `focus_mode.sh` | Blocks distracting websites for student_work (iptables) and closes games. Run with `on` or `off` |
| `pomodoro.sh` | 50-minute study / 10-minute break desktop popups |
| `track_mode.sh` | Logs every minute whether student_work or personal_play is logged in |
| `send_report.sh` | Adds up the log and sends a weekly study vs. gaming report |

## Files
- **INSTALL.md**: step-by-step setup from scratch (VMware, Nyarch, accounts, scripts, cron, testing)
- **COMPARISON.md**: comparison of the solutions we considered
- **Scripts/**: all Bash scripts
- **Nyarch Documentation.docx**: summary of the whole project

## Team
- John Benedict
- Richard
- Daksh
