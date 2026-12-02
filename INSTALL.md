# Installation

This file explains how to install Nyarch in a VMware virtual machine and set up the project from scratch. The project splits one computer into a school account (`student_work`) and a play account (`personal_play`), and uses Bash scripts, sudo rules and cron jobs to keep them apart.

## Requirements
- VMware Workstation
- Nyarch ISO
- 3GB+ RAM
- 30GB+ storage

## Part 1: Install Nyarch

### Download the Nyarch ISO
1. Go to https://nyarchlinux.moe/ and click "Download Now".
2. Step 1: choose GNOME (simple) or KDE Plasma (customizable).
3. Step 2: choose the GPU variant. "Standard" for AMD/Intel, "NVIDIA" for Nvidia.
4. Click "Download ISO".

### Install VMware Workstation
1. Create a free Broadcom account and sign in to the Broadcom support portal.
2. Go to Free Software Downloads and select VMware Workstation Pro.
3. Accept the terms, download the installer and run it.

### Create the virtual machine
1. Launch VMware and select "Create a New Virtual Machine".
2. Choose the Nyarch .iso file, then assign at least 3GB RAM and 30GB disk.
3. Power on the VM and finish the installer. Create the first (admin) account.
4. Update the system:
```bash
sudo pacman -Syu
```

## Part 2: Project setup (run as the admin account)

### 1. Install the required packages
```bash
sudo pacman -S git iptables libnotify cronie msmtp
```

### 2. Download the project
```bash
git clone https://github.com/AAP-01/Unix-project.git
cd Unix-project
chmod +x Scripts/*.sh
ls Scripts
```
You should see focus_mode.sh, make_groups.sh, pomodoro.sh, send_report.sh and track_mode.sh.

### 3. Create the user accounts
`make_groups.sh` creates the groups and users `student_work` and `personal_play`, and creates the shared log file `/var/log/mode_time.log`.
```bash
sudo ./Scripts/make_groups.sh
sudo passwd student_work
sudo passwd personal_play
```

### 4. Install focus mode
Focus mode blocks distracting websites and closes games for `student_work` only, using a firewall rule (iptables) tied to that user.
```bash
sudo cp Scripts/focus_mode.sh /usr/local/sbin/
sudo chmod 700 /usr/local/sbin/focus_mode.sh
sudo EDITOR=nano visudo -f /etc/sudoers.d/focus_mode
```
Add this line, then save. It lets student_work run this one script as root and nothing else:
```
student_work ALL=(root) NOPASSWD: /usr/local/sbin/focus_mode.sh
```

### 5. Install the pomodoro timer
```bash
sudo mkdir -p /home/student_work/.local/bin
sudo cp Scripts/pomodoro.sh /home/student_work/.local/bin/
sudo chown -R student_work:student_work /home/student_work/.local
sudo chmod 755 /home/student_work/.local/bin/pomodoro.sh
```

### 6. Install time tracking and the weekly report
`track_mode.sh` records every minute whether `student_work` ("productive") or `personal_play` ("gamer") is logged in. `send_report.sh` adds up the log and emails a weekly summary.
```bash
sudo cp Scripts/track_mode.sh Scripts/send_report.sh /usr/local/sbin/
sudo chmod 700 /usr/local/sbin/track_mode.sh /usr/local/sbin/send_report.sh
sudo systemctl enable --now cronie
sudo crontab -e
```
Add these lines (track every minute; report every Sunday at 8:00 PM):
```
* * * * * /usr/local/sbin/track_mode.sh
0 20 * * 0 /usr/local/sbin/send_report.sh
```
To send the email, `msmtp` must be configured with an email account in `~/.msmtprc`. Without it, the report is still printed in the terminal.

## Part 3: Using the project
Log in as `student_work`, open a terminal and run:
```bash
sudo focus_mode.sh on       # block distracting sites and close games
pomodoro.sh                 # 50 min study / 10 min break popups (Ctrl+C to stop)
sudo focus_mode.sh off      # when done
```

## Part 4: Testing
From the admin account:
```bash
sudo /usr/local/sbin/focus_mode.sh on
sudo -u student_work curl -I https://youtube.com     # should be refused
sudo -u personal_play curl -I https://youtube.com    # should still work
sudo /usr/local/sbin/focus_mode.sh off
cat /var/log/focus_mode.log                          # on/off history
```
Time tracking and report:
```bash
sudo /usr/local/sbin/track_mode.sh                   # run once by hand
cat /var/log/mode_time.log                           # shows productive or gamer lines
sudo /usr/local/sbin/send_report.sh                  # prints the report
```
To test the pomodoro quickly, set STUDY=1 and BREAK=1 in pomodoro.sh.

## Notes
- Focus mode is turned on and off by the user. Firewall rules are cleared when the VM reboots.
- Large sites can use many IP addresses and IPv6, so if a site still loads, run `focus_mode.sh on` again.
