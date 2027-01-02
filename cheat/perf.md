# perf

## WSL で使うバイナリを確認

`bin/perf` はインストール済みの linux-tools のうち最新の generic 版を選ぶ。

```sh
type -a perf
perf version
perf list
```

## コマンド単位で測定

```sh
perf stat -r 5 -- ./app
perf record -g --call-graph dwarf -- ./app
perf report --stdio
perf annotate --stdio
```

シンボルとソース行を追えるように、測定対象はデバッグ情報付きでビルドする。
