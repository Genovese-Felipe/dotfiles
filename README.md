# dotfiles

Personal shell, Git, and interactive Python defaults for GitHub Codespaces and
other Unix-like environments.

## What this repository configures

- `.zshrc` provides a small set of shell defaults and aliases.
- `.gitconfig` provides common Git aliases and color output. The installer
  includes it from your home Git config, leaving that config available for your
  own settings. It does not set your name, email, credentials, or other
  personal identity details.
- `.pythonrc` enables persistent history in interactive Python sessions where
  the `readline` module is available.
- `install.sh` links the shell and Python files into your home directory and
  includes the Git config without replacing existing files.

## Use with GitHub Codespaces

1. In GitHub, open **Settings → Codespaces → Dotfiles**, enable automatic
   dotfiles installation, and select this repository.
2. Create a new codespace. GitHub runs `install.sh` and installs the links.
   Existing files in your home directory are left untouched; move or remove
   them yourself if you want to use these versions.
3. Use a container that has Zsh installed and select Zsh as your terminal
   shell. Dotfiles configure Zsh but do not install it or change the system's
   default shell.

VS Code themes, keybindings, and extensions are best synced with **Settings
Sync** in VS Code. Configure project-specific runtimes, packages, and shared
extensions in that project's `.devcontainer/devcontainer.json`; those settings
do not belong in personal dotfiles.

## Use outside Codespaces

Clone this repository and run:

```bash
bash install.sh
```

The installer is safe to run more than once. It skips destinations that
already exist, including files and unrelated symlinks.

## Security

Never store passwords, API keys, authentication tokens, or other secrets in
this repository, even if it is private. Keep personal Git identity and
credentials in your own environment rather than committing them here.
