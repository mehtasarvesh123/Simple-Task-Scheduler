# Simple Task Scheduler

An interactive Bash utility for running a command after a delay or at a specified 24-hour time.

## Features

- **Delay-based scheduling:** enter a delay in seconds, then provide the command to run.
- **Clock-time scheduling:** enter a target time in `HH:MM` (24-hour) format.
- **Next-day handling:** if today's target time has already passed, the scheduler moves the run to the next day.
- **Input validation:** checks that delay values contain digits and validates the requested time.
- **Simple menu:** schedule a task or exit through an interactive terminal menu.

## Requirements

- Bash
- GNU `date` (the clock-time option uses `date -d`; Linux or WSL is recommended)
- Standard command-line tools such as `sleep` and `clear`

## Run it

Clone the repository:

```bash
git clone https://github.com/mehtasarvesh123/Simple-Task-Scheduler.git
cd Simple-Task-Scheduler
```

Make the script executable and start it:

```bash
chmod +x scheduler.sh
./scheduler.sh
```

You can also run it with Bash directly:

```bash
bash scheduler.sh
```

## Example

Choose option **1** to run a command after a delay:

```text
Choose an option [1-3]: 1
Enter delay in seconds: 30
Enter the command to execute: echo "Hello World"
```

Choose option **2** to schedule a command at a specific time:

```text
Choose an option [1-3]: 2
Enter target time (HH:MM, 24-hour format): 18:45
Enter the command to execute: touch reminder-finished.txt
```

The script waits in the foreground using `sleep`, then executes the supplied command through `bash -c`.

## How it works

1. Display the interactive menu.
2. Collect a delay or target time.
3. Validate the input.
4. Calculate the wait duration.
5. Wait for the required number of seconds.
6. Execute the command and return to the menu.

## Important notes

- Keep the script running in the terminal until the scheduled command executes. Closing the terminal or stopping the process interrupts the wait.
- This is a lightweight foreground scheduler, not a background service or persistent job manager.
- Commands are executed by the shell. **Only enter commands you trust**, and avoid pasting untrusted input.
- The clock-time option relies on GNU `date -d`; it may need adjustment on systems that use BSD `date` (such as stock macOS).

## Project structure

```text
Simple-Task-Scheduler/
├── scheduler.sh
└── README.md
```

## What this project demonstrates

- Bash scripting and interactive terminal input
- Input validation and conditional control flow
- Date/time calculations and Unix process waiting
- Executing shell commands safely with clear user expectations

---

Built by [Sarvesh Mehta](https://github.com/mehtasarvesh123).
