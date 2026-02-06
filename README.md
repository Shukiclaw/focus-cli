# Focus CLI

A minimalist command-line tool for tracking focused work sessions and keeping a developer journal. Perfect for night shifts, deep work, and maintaining a record of accomplishments.

## Features

- ⏱️ **Pomodoro-style Sessions** - Start timed focus sessions with countdown
- 📝 **Quick Logging** - Log completed work without running a timer
- 🏷️ **Tagging System** - Categorize sessions by project or type
- 📊 **Daily Stats** - See today's progress at a glance
- 📜 **History View** - Review past sessions
- 📈 **Statistics** - Track patterns across tags and time
- 📄 **Export** - Generate markdown logs for reports or blog posts

## Installation

### From Source

```bash
git clone https://github.com/Shukiclaw/focus-cli.git
cd focus-cli
pip install -e .
```

Or simply copy the `focus` script to your PATH:

```bash
chmod +x focus
sudo cp focus /usr/local/bin/
```

## Usage

### Start a Focus Session

```bash
# Start a standard 25-minute Pomodoro
focus start "Working on API integration"

# Custom duration
focus start "Code review" -m 45

# With tags
focus start "Fixing bug #123" -t coding -t bugs -m 30
```

### Quick Log

Log a session you already completed:

```bash
focus log "Team standup" -t meeting -m 15
```

### Check Status

```bash
focus status
```

Output:
```
📊 Today's Focus Status
========================================
   Sessions completed: 4
   Total focus time: 1h 45m
   Sessions today: 5

   Today's Sessions:
   ✅ Code review [coding] (45m)
   ✅ Bug fix [coding, bugs] (30m)
   ✅ Team standup [meeting] (15m)
```

### View History

```bash
# Last 7 days (default)
focus history

# Last 14 days
focus history -d 14
```

### Statistics

```bash
focus stats
```

### Export Daily Log

```bash
# Export today as markdown
focus export

# Export specific date
focus export --date 2024-02-06

# Export as plain text
focus export --format text
```

## Data Storage

All sessions are stored in `~/.focus/sessions.json` as plain JSON. Your data is yours - no cloud, no tracking.

## Example Workflow

```bash
# Morning - start with a planning session
focus start "Planning sprint tasks" -t planning -m 15

# Deep work session
focus start "Implementing auth middleware" -t coding -t backend -m 90

# Quick break, then log the code review you just did
focus log "Reviewed PR #456" -t review -m 20

# Check how the day is going
focus status

# At end of day, export for your standup notes
focus export > standup-notes.md
```

## Tips

- Use consistent tags to get meaningful statistics
- Keep descriptions concise but descriptive
- Add notes when interrupting sessions (helps identify distractions)
- Export weekly for retrospective analysis

## License

MIT

## Credits

Built with ☕ during night shifts for developers who value focused work.
