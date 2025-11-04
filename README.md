Daily CLI Assistant (Bash)

A menu-driven Bash script that provides a quick “daily briefing,” simple file organization, a lightweight reminders system, and a basic health check. Built to demonstrate shell scripting, process control, signal handling, and filesystem automation.

Features

Daily briefing: Greets user, prints date/time, monthly calendar, and count of running processes.

Organize Files: Scans a chosen directory, reports file counts, and moves *.log files into a logs/ folder.

Reminders: Add, view, and delete up to 5 in-memory reminders in one session.

Health Check: Classifies a user-entered heart rate as low/normal/high.

Action logging: Appends user actions to action.log.

Safe exits: Traps SIGINT/SIGTERM to prevent accidental exits and remind you to quit via the menu.

Debug mode: --debug flag enables shell tracing (set -x) to show each command as it executes.

Menu Options

Organize Files – scan a directory and move *.log files into logs/

Add Reminder – add a reminder (capacity: 5)

View Reminders – list reminders with indexes

Delete Reminder – pick an index to remove; shifts remaining items down

Health Check – input heart rate; script classifies the value

Exit – logs exit and quits cleanly
