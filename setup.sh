#!/bin/sh
set -eu

dotfiles=$HOME/dotfiles
for tool in git mise; do
	if ! command -v "$tool" >/dev/null; then
		echo "Install $tool before running setup.sh" >&2
		exit 1
	fi
done

if [ -d "$dotfiles" ]; then
	git -C "$dotfiles" pull --ff-only
else
	git clone https://github.com/kubo39/dotfiles "$dotfiles"
fi
cd "$dotfiles"

case "$(uname -r)" in
	*microsoft*|*Microsoft*) export MISE_ENV=wsl ;;
esac

for f in "$HOME/.bash_profile" "$HOME/.bash_login"; do
	if [ -e "$f" ]; then
		echo "warning: bash reads $f instead of ~/.profile" >&2
	fi
done

if [ ! -d "$HOME/dlang" ]; then
	installer=$(mktemp)
	trap 'rm -f "$installer"' EXIT
	curl -fsSL https://dlang.org/install.sh -o "$installer"
	bash "$installer" install ldc
fi

mise trust
mise dotfiles apply --yes

echo "Run 'mise install' to install tools." >&2
