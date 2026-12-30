# dotfiles

my set of configuration files.

## Use

```console
curl -SsL https://raw.githubusercontent.com/kubo39/dotfiles/master/setup.sh | sh
```

or

```console
git clone https://github.com/kubo39/dotfiles ~/dotfiles
sh ~/dotfiles/setup.sh
```

## WSL

```console
sudo cp ~/dotfiles/wsl/wsl.conf /etc/wsl.conf
```

Then run `wsl --shutdown` on Windows.

## gdb-dashboard

This .gdbinit is taken from [cyrus-and/gdb-dashboard](https://github.com/cyrus-and/gdb-dashboard), it's awesome!
