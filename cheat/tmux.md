# tmux

プレフィックスは Ctrl-z。ウィンドウとペインの番号は 1 始まり。

| キー | 操作 |
| --- | --- |
| Ctrl-z Ctrl-r | ~/.tmux.conf を再読み込み |
| Ctrl-z Ctrl-z | 実行中のプログラムに Ctrl-z を送る |
| Ctrl-z [ | コピーモードに入る |
| Ctrl-z ! | 現在のペインを別ウィンドウに移す |

## スクロールバックを保存

```sh
tmux capture-pane -p -S - > pane.log
```
