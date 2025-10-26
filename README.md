# AIタスク管理CLI

自然言語でタスクを登録すると、AIが自動でタスクを細分化してくれるコマンドラインツールです。

## 初期設定

### 1. 依存ツールのインストール

このツールは `gcalcli` を利用してGoogleカレンダーと連携します。
Homebrewがインストールされている環境では、以下のコマンドでインストールできます。

```bash
brew install gcalcli
```

インストール後、`gcalcli list` を実行して、画面の指示に従いGoogleアカウントとの連携を完了させてください。

### 2. スクリプトに実行権限を付与

ダウンロードしたフォルダ内で、以下のコマンドを実行してください。

```bash
chmod +x ./*.sh
```

### 3. (推奨) コマンドのエイリアス設定

毎回スクリプトをフルパスで実行するのは大変なので、シェルの設定ファイル（`.zshrc` や `.bashrc` など）に以下のエイリアス（ショートカット）を追記することをおすすめします。

```bash
# AI Task Manager
alias task='~/Documents/MyTasks_Shareable/add_task.sh'
alias today='~/Documents/MyTasks_Shareable/today.sh'
alias schedule='~/Documents/MyTasks_Shareable/schedule_to_calendar.sh'
```

追記後、`source ~/.zshrc` のように設定を再読み込みしてください。

## 使い方

- **タスクの追加:**
  ```bash
  task "新しい機能の要件定義、金曜の午前中まで"
  ```

- **今日のタスク確認:**
  ```bash
  today
  ```

- **カレンダーへ自動登録:**
  ```bash
  schedule
  ```

## カスタマイズ

`task_reference.md` の内容を自分の作業実績に合わせて書き換えることで、AIによるタスク分解の精度が向上します。
