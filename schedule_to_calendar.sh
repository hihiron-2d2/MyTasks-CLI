#!/bin/bash

# --- 設定 ---
TASK_FILE_PATH="$(dirname "$0")/tasks.md"
START_TIME="09:00"
END_TIME="18:00"
# ---

TODAY=$(date +%Y-%m-%d)

echo "Googleカレンダーの空き時間を取得中..."
FREE_SLOTS=$(gcalcli --nocolor freebusy "$TODAY $START_TIME" "$TODAY $END_TIME")
TASK_LIST=$(cat "$TASK_FILE_PATH")

# --- ▼ここからシステムプロンプト (v2)▼ ---
PROMPT="""
あなたは私のスケジュール管理エージェントです。
今日は $TODAY です。
以下の情報と「優先度ルール」に基づき、今日のスケジュールを組み立て、`gcalcli` コマンドを生成してください。

# 優先度ルール
1.  **最優先 (Urgent):** 期限が今日、または今週中に迫っているタスクを最優先でスケジュールに割り当てる。
2.  **計画タスク (Planned):** 期限は先だが、計画的に今日やるべきサブタスク（タスクリスト側で期限が $TODAY に設定されているもの）を、空き時間の残りに割り当てる。

# タスクリスト (未完了の [ ] のみ考慮)
---
$TASK_LIST
---

# カレンダーの空き時間
---
$FREE_SLOTS
---

# あなたへの指示
1.  上記の「優先度ルール」を**厳密に**守ってください。
2.  まず「最優先 (Urgent)」タスクをすべて、カレンダーの早い時間帯の空き時間に割り当ててください。
3.  次に「計画タスク (Planned)」を、残りの空き時間に割り当ててください。
4.  タスクの見積時間を考慮し、空き時間に収まるように割り当てること。
5.  昼休み（12:00〜13:00）は予定を入れないこと。
6.  出力は、`gcalcli add ...` 形式のコマンドのリスト「のみ」とすること。前後に他のテキストは一切含めないこと。

# 出力例
gcalcli add --title "[タスク] 決済機能の要件定義" --when "${TODAY}T09:00:00" --duration 180
gcalcli add --title "[タスク] 会場の予約" --when "${TODAY}T13:00:00" --duration 60
"""
# --- ▲ここまでシステムプロンプト▲ ---

echo "Geminiにスケジュール作成を依頼中 (優先度ルール適用)..."
COMMANDS_TO_RUN=$(gemini "$PROMPT")

# --- (実行確認部分は変更なし) ---
echo "--- 生成されたカレンダー登録コマンド ---"
echo "$COMMANDS_TO_RUN"
echo "----------------------------------------"
echo "このスケジュールをGoogleカレンダーに登録しますか？ (y/n)"
read answer

if [ "$answer" = "y" ]; then
  echo "$COMMANDS_TO_RUN" | while read line; do
    if [ -n "$line" ]; then
      echo "実行中: $line"
      eval "$line"
    fi
  done
  echo "スケジュールを登録しました。"
else
  echo "キャンセルしました。"
fi