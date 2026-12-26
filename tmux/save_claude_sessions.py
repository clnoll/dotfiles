#!/opt/homebrew/bin/python3
"""tmux-resurrect hook: save "claude --resume <id>" as the command of each pane running Claude.

A pane started as plain "claude" would otherwise reopen as a new conversation.
"""

import json
import subprocess
import sys
from pathlib import Path


def sessions_by_pane_pid() -> dict[int, str]:
    """Map each ancestor process of a running Claude to its conversation id.

    One of the ancestors is the shell that tmux started in the pane.
    """
    ps = subprocess.check_output(["ps", "-axo", "pid=,ppid="], text=True)
    parents = {int(pid): int(ppid) for pid, ppid in (line.split() for line in ps.splitlines())}
    sessions = {}
    for path in (Path.home() / ".claude/sessions").glob("*.json"):
        session = json.loads(path.read_text())
        pid = parents.get(session["pid"], 0)
        while pid > 1:
            sessions[pid] = session["sessionId"]
            pid = parents.get(pid, 0)
    return sessions


def main(save_file: Path) -> None:
    pane_format = "#{session_name}\t#{window_index}\t#{pane_index}\t#{pane_pid}"
    panes = subprocess.check_output(["tmux", "list-panes", "-a", "-F", pane_format], text=True)
    pane_pids = {tuple(line.split("\t")[:3]): int(line.split("\t")[3]) for line in panes.splitlines()}
    sessions = sessions_by_pane_pid()

    lines = save_file.read_text().splitlines()
    for i, line in enumerate(lines):
        fields = line.split("\t")
        # The PR review script reopens its own conversation.
        if fields[0] != "pane" or "pr_reviews.1m.py" in line:
            continue
        session_id = sessions.get(pane_pids.get((fields[1], fields[2], fields[5]), 0))
        if session_id:
            lines[i] = "\t".join([*fields[:10], f":claude --resume {session_id}"])
    save_file.write_text("\n".join(lines) + "\n")


if __name__ == "__main__":
    main(Path(sys.argv[1]))
