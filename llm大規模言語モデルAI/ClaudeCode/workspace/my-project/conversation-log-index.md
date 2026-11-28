---
name: conversation-log-index
description: /home/node/conversation-log 内の過去会話ログの一覧と、各ファイルの形式
metadata:
  type: reference
---

/home/node/conversation-log にある過去会話ログ（2026-11-09 時点で確認）。

| セッション ID（先頭） | 最終更新 | 形式 |
|---|---|---|
| 9ad3342b-f585-4d12-8900-35f685f48817 | 11/7 08:07 | .md（約3KB）と .jsonl |
| ecce4929-8b0b-4fe9-94fc-2e8f306c7551 | 11/7 07:57 | .md（約14KB）と .jsonl |
| f0d677c3-9fd5-4ac8-91ff-47392dd4df2e | 11/7 10:27 | .md（約17KB）と .jsonl |
| 198d09ba-4a06-4aed-a46a-2070b76328eb | 11/2 11:13 | .jsonl のみ |
| 767f80f2-1f8b-44ee-aa0d-7d080947053d | 11/3 04:24 | .jsonl のみ |
| 891c4638-f6d0-44c1-9ee0-13d847a32a70 | 11/3 02:23 | .jsonl のみ |

- .md は読みやすい形の会話記録。.jsonl は生データ。
- どのセッションが今回の会話に当たるかは未確認。

**Why:** 過去の会話を指定されたときに、どのファイルを読むか素早く判断するため。
**How to apply:** ユーザーが特定の会話を求めたら、.md があればそれを優先して読む。ID で指定された場合はその行を探す。関連: [[handoff-session-summary-2026-11-09]]
