# dotfiles

My personal Linux dotfiles. Nothing fancy — just the shell and editor setup I use every day, kept in one place so a fresh machine feels like home in a couple of minutes.

## What's inside

| File | Purpose |
| --- | --- |
| `.bashrc` | Aliases, prompt, history settings |
| `.vimrc` | Sensible Vim defaults |
| `install.sh` | Symlinks everything into `$HOME` |

## Install

```bash
git clone https://github.com/devidniyerae/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The install script backs up any existing files to `~/.dotfiles-backup/` before linking, so nothing gets overwritten silently.

## Notes

- Tested on Ubuntu 22.04 / 24.04
- Prompt shows git branch when inside a repository
- History is shared across terminals and de-duplicated

Feel free to steal anything useful.
