# AI開発ガイド

dotfiles 管理に chezmoi を利用している。

## 開発環境

- ソースディレクトリ: `~/src/github.com/to4iki/dotfiles`

## 開発コマンド

- `make apply` - 1password管理外のファイルを反映
- `make secrets-apply` - 1passwordで管理しているシークレットを反映
- `make install-gh-extensions` - ghコマンドのエクステンションをインストールする
- `make install-yazi-packages` - yaziパッケージをインストール
