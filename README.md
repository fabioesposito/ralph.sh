# ralph.sh

A minimal demo of the **Ralph Wiggum Loop** - an autonomous agent iteration technique created by [Geoffrey Huntley](https://ghuntley.com/ralph/).

## What is Ralph?

Ralph is a technique for running coding agents in a tight feedback loop until tasks are complete. In its purest form, it's a simple Bash loop:

```bash
while :; do
  cat PROMPT.md | agent
done
```

The agent reads tasks from a prompt file, executes them, and signals completion with a special marker. This approach replaces traditional outsourcing for greenfield projects through **eventual consistency** - the agent keeps working until the job is done.

## Usage

```bash
# Make the script executable
chmod +x ralph.sh

# Run the loop
./ralph.sh
```

The script will:
1. Read tasks from `prompt.md`
2. Execute each task via an AI agent
3. Check for completion marker `<promise>COMPLETE</promise>`
4. Repeat until all tasks are finished

## Files

- `ralph.sh` - The main loop script
- `prompt.md` - Task definitions and instructions for the agent
- `progress.txt` - (generated) Track of completed work

## Requirements

- An AI agent CLI tool (e.g., OpenCode, Claude Code)
- `bash` shell
- Write permissions for progress tracking

## Credits

Inspired by Geoffrey Huntley's [Ralph Wiggum technique](https://ghuntley.com/ralph/).

> "That's the beauty of Ralph - the technique is deterministically bad in an undeterministic world."
