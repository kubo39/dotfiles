# Git

## 直前のコミットにステージ済みの変更を追加

```sh
git diff --cached
git commit --amend --no-edit
```

## 過去のコミットに修正をまとめる

`rebase.autoSquash` は設定済み。公開前のブランチで使う。

```sh
git add -p
git commit --fixup=HEAD~2
git rebase -i HEAD~4
```

## rebase 前後のパッチを比較

```sh
git branch before-rebase
git rebase origin/main
git range-diff origin/main..before-rebase origin/main..HEAD
```
