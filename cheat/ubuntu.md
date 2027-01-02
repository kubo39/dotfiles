# Ubuntu on WSL

## APT のミラーを JAIST に変更

`ubuntu.sources` で archive.ubuntu.com を使っている場合。

```sh
sudo sed -i 's#http://archive.ubuntu.com/ubuntu/#https://ftp.jaist.ac.jp/pub/Linux/ubuntu/#' /etc/apt/sources.list.d/ubuntu.sources
sudo apt update
```

## bc を残して Landscape を削除

```sh
sudo apt-mark manual bc
sudo apt purge landscape-client
sudo apt autoremove --purge
```

## Docker と containerd の自動起動を無効化

実行中のサービスも停止する。

```sh
sudo systemctl disable --now docker.service containerd.service
```

必要なときに起動する。

```sh
sudo systemctl start containerd.service docker.service
```

## perf のインストールと権限設定

```sh
sudo apt install --no-install-recommends linux-tools-generic
echo 'kernel.perf_event_paranoid = 1' | sudo tee /etc/sysctl.d/99-perf.conf
sudo sysctl -p /etc/sysctl.d/99-perf.conf
```

計測例は `cheat perf` を参照。
