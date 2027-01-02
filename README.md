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
