path_prepend() {
    [ -d "$1" ] || return 0
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$1:$PATH" ;;
    esac
}

if [ -f "$HOME/.cargo/env" ]; then
    . "$HOME/.cargo/env"
fi

if [ -d "$HOME/.wasmtime/bin" ]; then
    export WASMTIME_HOME="$HOME/.wasmtime"
    path_prepend "$WASMTIME_HOME/bin"
fi

path_prepend "$HOME/go/bin"
path_prepend "$HOME/.local/share/mise/shims"
path_prepend "$HOME/.foundry/bin"
path_prepend "$HOME/.nimble/bin"
path_prepend "$HOME/.pyenv/bin"
path_prepend "$HOME/.elan/bin"
path_prepend "$HOME/Isabelle2026/bin"
path_prepend "$HOME/.local/bin"
export PATH

if [ -n "$BASH_VERSION" ] && [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi
