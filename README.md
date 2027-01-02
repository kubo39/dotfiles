# dotfiles

my set of configuration files.

## Use

Install Git and [mise](https://mise.jdx.dev/) with
`mise dotfiles` support (tested with 2026.12.23). Put them on your PATH.

```console
curl -SsL https://raw.githubusercontent.com/kubo39/dotfiles/master/setup.sh | sh
```

or

```console
git clone https://github.com/kubo39/dotfiles ~/dotfiles
sh ~/dotfiles/setup.sh
```

Setup trusts the checkout, applies symlinks from `mise.toml` and selects
`mise.wsl.toml` on WSL. If a regular file or directory conflicts, mise stops
without overwriting it. Compare it with the checkout, back it up and move
it aside before rerunning setup. Symlinks pointing elsewhere may be redirected.

```console
cd ~/dotfiles
mise install
mise dotfiles status
mise dotfiles apply --dry-run
```

On WSL, use `mise -E wsl dotfiles status` and
`mise -E wsl dotfiles apply --dry-run` to include `~/.local/bin/perf`.

## Cheat sheets

When `~/dlang` is absent, setup uses curl and Bash to install LDC with
the official D installer. Existing D installations are left alone.

Build separately from the repository root. Put `ldc2` on PATH (for
example, source the installed LDC version's `activate` script) or set
`DC` to an LDC executable. Each build recompiles the program.

```sh
mise run build
# Or use a local development build
DC="$HOME/dev/build-ldc/bin/ldc2" mise run build

mise -E cheat dotfiles apply "$HOME/.local/bin/cheat"
```

Run `cheat` for an fzf picker with bat previews, or `cheat -l` to list
topics. Use `cheat git` to read a sheet and `cheat -e git` to create or
edit `cheat/git.md`. Bash completes topic names. Set `CHEAT_PAGER`
(default `bat`) or `CHEAT_EDITOR` (default `$EDITOR`, then `vim`) to
an executable name or path without arguments.

## WSL

```console
sudo cp ~/dotfiles/wsl/wsl.conf /etc/wsl.conf
```

Then run `wsl --shutdown` on Windows.

Optional:

```console
# Use a mirror in Japan
sudo sed -i 's#http://archive.ubuntu.com/ubuntu/#https://ftp.jaist.ac.jp/pub/Linux/ubuntu/#' /etc/apt/sources.list.d/ubuntu.sources

# Remove Landscape
sudo apt-mark manual bc
sudo apt purge landscape-client
sudo apt autoremove --purge

# Start Docker on demand
sudo systemctl disable --now docker.service containerd.service

# Allow perf record -g
sudo apt install --no-install-recommends linux-tools-generic
echo 'kernel.perf_event_paranoid = 1' | sudo tee /etc/sysctl.d/99-perf.conf
```

## gdb-dashboard

This .gdbinit is taken from [cyrus-and/gdb-dashboard](https://github.com/cyrus-and/gdb-dashboard), it's awesome!
