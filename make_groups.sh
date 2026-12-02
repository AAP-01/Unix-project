#!/bin/bash

groupadd -f student_work
groupadd -f personal_play

useradd -m -g student_work student_work
useradd -m -g personal_play personal_play

touch /var/log/mode_time.log
chmod 666 /var/log/mode_time.log
