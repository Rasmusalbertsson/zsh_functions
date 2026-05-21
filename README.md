# Zsh Setup

This repository contains two files:

- `.zshrc` — a minimal Zsh configuration
- `.zsh_functions` — custom shell utility functions

The goal is to keep the setup simple, portable, and easy to reuse on another machine.

## Files

### `.zshrc`
Loads basic Zsh settings, optional plugins, aliases, history settings, and the custom functions file.

### `.zsh_functions`
Contains small utility functions for everyday terminal workflows.

## Included aliases

- `k` → `kubectl`
- `kx` → `kubectx`
- `kn` → `kubens`
- `ll` → detailed file listing
- `la` → show hidden files
- `l` → compact file listing
- `open` → `xdg-open`

## Functions

### `coder`
Quickly pick a project directory with `fzf`, switch into it, and open it in VS Code.

### `opend`
Browse directories interactively with `fzf` and open the selected folder with the default file manager.

### `portkill`
Find a listening port and kill the process using it. You can either pass a port directly or choose one from an interactive list.

### `dockerkill`
Stop a Docker container by name or ID, or pick one interactively from a list.

### `weather`
Show a quick weather forecast using `wttr.in`.

### `copypath`
Copy the absolute path of a file or directory to the clipboard.

### `npmclean`
Remove `node_modules` and `package-lock.json`, then reinstall dependencies.

### `yarnclean`
Remove `node_modules` and `yarn.lock`, then reinstall dependencies.

### `dockerlogs`
Select a running Docker container and follow its logs with simple color highlighting.

### `dockerinspect`
List Docker containers and interactively change their restart policy.

## Requirements

Some functions depend on external tools:

- `fzf`
- `docker`
- `kubectl`
- `kubectx`
- `kubens`
- `xclip` or `wl-clipboard`
- `code` (VS Code)
- `curl`
- `lsof`

Optional Zsh plugins used in `.zshrc`:

- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

If a tool is missing, the related function may not work.

## Installation

Copy the files to your home directory and reload Zsh:

```bash
cp .zshrc ~/.zshrc
cp .zsh_functions ~/.zsh_functions
source ~/.zshrc
