#!/bin/sh
# Thanks, @kaorimatz!

set -ue

setup() {
	dotfiles=$HOME/dotfiles

	has() {
		type "$1" > /dev/null 2>&1
	}

	symlink() {
		if [ -e "$2" ] && [ ! -L "$2" ]; then
			echo "skip: $2 already exists. Check: diff $2 $1" >&2
			return 0
		fi
		[ -e "$2" ] || ln -s "$1" "$2"
	}

	if [ -d "$dotfiles" ]; then
		(cd "$dotfiles" && git pull  --ff-only)
	else
		git clone https://github.com/kubo39/dotfiles "$dotfiles"
	fi

	symlink "$dotfiles/.gitconfig" "$HOME/.gitconfig"
	symlink "$dotfiles/.tmux.conf" "$HOME/.tmux.conf"
	symlink "$dotfiles/.gdbinit" "$HOME/.gdbinit"
	symlink "$dotfiles/.vimrc" "$HOME/.vimrc"

	mkdir -p "$HOME/.config/mise"
	symlink "$dotfiles/mise/config.toml" "$HOME/.config/mise/config.toml"
	echo "tools: install mise (https://mise.jdx.dev), then run 'mise install'" >&2

	case "$(uname -r)" in
		*microsoft*)
			mkdir -p "$HOME/.local/bin"
			symlink "$dotfiles/bin/perf" "$HOME/.local/bin/perf"
			;;
	esac

	symlink "$dotfiles/.profile" "$HOME/.profile"
	for f in "$HOME/.bash_profile" "$HOME/.bash_login"; do
		if [ -e "$f" ]; then
			echo "warning: bash reads $f instead of ~/.profile" >&2
		fi
	done

	if has bash; then
		symlink "$dotfiles/.bashrc" "$HOME/.bashrc"
	fi
}

setup
