# terminal-fail-sound

Play a sound whenever a terminal command fails (non-zero exit code).

Useful when running long commands or multitasking and you don’t want to constantly watch the terminal.

Lightweight Bash hook using `PROMPT_COMMAND`.

## Supported
- Bash
- Linux
- macOS
- Termux
- WSL
- Git Bash (sound support depends on system)

## Requirements
At least one available:
- mpv
- afplay (macOS)
- paplay

## Install

```bash
git clone https://github.com/syazarilasyraf/terminal-fail-sound.git
cd terminal-fail-sound
./install.sh
```
Restart your terminal.

## Custom Sound

```bash
export FAIL_SOUND_FILE="$HOME/path/to/your.mp3"
```
Add this line to .bashrc to make it permanent.

## Uninstall

```bash
rm -rf ~/.terminal-fail-sound
sed -i '/terminal-fail-sound/d' ~/.bashrc
```

## License

MIT
