# ログインシェルで読まれる。環境変数とPATHはここ、対話シェル用の設定は .bashrc に書く。
# sh でも読まれるので、bash 専用の書き方は使わない。

# フォルダがあり、まだPATHになければ先頭に足す (下に書いたものほど優先)
path_prepend() {
    [ -d "$1" ] || return 0
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$1:$PATH" ;;
    esac
}

# Rust (rustup)
if [ -f "$HOME/.cargo/env" ]; then
    . "$HOME/.cargo/env"
fi

# wasmtime
if [ -d "$HOME/.wasmtime/bin" ]; then
    export WASMTIME_HOME="$HOME/.wasmtime"
    path_prepend "$WASMTIME_HOME/bin"
fi

path_prepend "$HOME/go/bin"
path_prepend "$HOME/.foundry/bin"
path_prepend "$HOME/.nimble/bin"
path_prepend "$HOME/.dub/bin"
path_prepend "$HOME/.pyenv/bin"
path_prepend "$HOME/.elan/bin"          # Lean
path_prepend "$HOME/Isabelle2026/bin"
path_prepend "$HOME/.local/bin"
export PATH

if [ -n "$BASH_VERSION" ] && [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi
