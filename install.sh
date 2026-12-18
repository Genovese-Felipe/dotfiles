#!/usr/bin/env bash
set -eu

dotfiles_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

link_config() {
	local name="$1"
	local source="$dotfiles_dir/$name"
	local target="$HOME/$name"

	if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
		return
	fi

	if [ -e "$target" ] || [ -L "$target" ]; then
		printf 'Skipping existing %s\n' "$target"
		return
	fi

	ln -s "$source" "$target"
}

for config in .zshrc .pythonrc; do
	link_config "$config"
done

git_config="$HOME/.gitconfig"
if [ ! -e "$git_config" ] && [ ! -L "$git_config" ]; then
	printf '[include]\n\tpath = %s/.gitconfig\n' "$dotfiles_dir" > "$git_config"
else
	printf 'Skipping existing %s\n' "$git_config"
fi

if [ "${CODESPACES:-}" = "true" ] && command -v code >/dev/null 2>&1; then
	git config --global core.editor "code --wait"
fi
