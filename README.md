# pop-ai-shell

Ask your computer to do things, in plain words, from any bash prompt. The answer is printed in the terminal, and you get your prompt back.

```
~$ what's the Italian word for 'plum'?     <- press Alt+A instead of Enter
Prugna (plural prugne). ...
~$ and in Japanese?                        <- Alt+A again: it remembers
```

It is a small wrapper around [Claude Code](https://claude.com/claude-code), made for Pop!_OS 24.04 with COSMIC: install apps, copy files, convert images, set up printers.

## Install

Needs Claude Code (installed and signed in), bash and Python 3. Written and tested with Claude Code 2.1.358.

```
./install.sh
```

Then open a new terminal. If Alt+A does nothing, check that `~/.bashrc` loads `~/.bash_aliases` (the Ubuntu and Pop!_OS default does).

## Use

| | |
|---|---|
| type a request, **Alt+A** | ask; quotes, `?` and `*` are safe |
| `ai <request>` | the same, with normal shell quoting |
| `ai -n <request>` | start fresh |
| `ai -c <request>` | continue this terminal's last request, however old |
| `ai` | open a full Claude Code chat (`ai -c` reopens the last one) |
| `AI_MODEL=opus ai ...` | use another model (default: sonnet) |

A request continues the previous one if it comes from the same terminal and folder within 10 minutes. Ctrl+C stops it.

## Safety

- Listed lookups (package searches, printer status...) run without asking. File edits, scripts, `rm` and root commands show the exact command and ask `[y]es / [N]o / [a]ll for this request`; Enter means no.
- `a` approves everything else in that request, whatever it is.
- Root goes through `pkexec`, so the password is typed in the desktop's own window. The prompt asks for this, and for keeping originals and using the trash; those are instructions to the model, not enforced limits.
- The permission rules are added to your own `~/.claude/settings.json`: anything allowed there and not listed under `ask` in `config/settings.json` also runs without asking.
- Inline requests ignore the settings and hooks of the project folder you are in. The full chat does not.
- Requests, and what the commands print, are sent to Anthropic under your Claude account.

## Files

- `ai`: the command. Runs `claude -p` with JSON streams, prints the reply and answers its permission requests from the terminal.
- `ai.bash`: the Alt+A key, added to `~/.bash_aliases`.
- `config/prompt.md`: instructions for the assistant. Edit for another distribution.
- `config/settings.json`: what runs freely and what asks first.

Installed to `~/.local/bin/ai` and `~/.config/ai-shell/`.

## Optional: no folder trust question

Only the full chat asks whether you trust a folder. To trust everything under your home, set `hasTrustDialogAccepted` to `true` for your home folder under `projects` in `~/.claude.json`. Hooks and settings inside downloaded projects then take effect without a warning.

## Uninstall

Delete `~/.local/bin/ai` and `~/.config/ai-shell/`, and remove the `ai` block from `~/.bash_aliases`.

## Licence

MIT, see [LICENSE](LICENSE).
