# railway-openclaw-troubleshoot

Railway上にデプロイされた[OpenClaw](https://docs.openclaw.ai/)サーバーの接続・起動トラブルシューティング用スキル。

## カバーする問題

- `EADDRINUSE` などのポート占有エラー
- コンテナに `lsof` / `fuser` が無く `--force` が機能しない
- TCP TIME_WAIT でポートが解放されない
- `device pairing required` 認証エラー
- `disconnected (1000)` で接続直後に切断される
- ペアリング承認の副産物として残る `scope upgrade pending`
- 設定変更したのにモデル参照が反映されない
- `openai/claude-opus-4-7` のような存在しないモデル名

## 各エージェントでのインストール

### Claude Code

#### A. npx skills 経由（推奨）
```bash
npx skills add kira-0521/agent-skills@railway-openclaw-troubleshoot
```

#### B. 手動
```bash
mkdir -p ~/.claude/skills/railway-openclaw-troubleshoot
curl -fsSL https://raw.githubusercontent.com/kira-0521/agent-skills/main/railway-openclaw-troubleshoot/claude-code/SKILL.md \
  -o ~/.claude/skills/railway-openclaw-troubleshoot/SKILL.md
```

### Cursor

```bash
mkdir -p .cursor/rules
curl -fsSL https://raw.githubusercontent.com/kira-0521/agent-skills/main/railway-openclaw-troubleshoot/cursor/railway-openclaw-troubleshoot.mdc \
  -o .cursor/rules/railway-openclaw-troubleshoot.mdc
```

### Codex (OpenAI Codex CLI)

プロジェクトルートに置く場合:
```bash
curl -fsSL https://raw.githubusercontent.com/kira-0521/agent-skills/main/railway-openclaw-troubleshoot/codex/AGENTS.md \
  -o AGENTS.md
```

グローバル設定（複数プロジェクトで使う）:
```bash
mkdir -p ~/.codex
curl -fsSL https://raw.githubusercontent.com/kira-0521/agent-skills/main/railway-openclaw-troubleshoot/codex/AGENTS.md \
  -o ~/.codex/AGENTS.md
```

既存の `AGENTS.md` がある場合は、内容を**追記** してください。

### GitHub Copilot

#### A. リポジトリ全体に常時適用 (instructions)
```bash
mkdir -p .github
curl -fsSL https://raw.githubusercontent.com/kira-0521/agent-skills/main/railway-openclaw-troubleshoot/copilot/copilot-instructions.md \
  -o .github/copilot-instructions.md
```

既存の `.github/copilot-instructions.md` がある場合は、内容を**追記** してください。

#### B. 明示的に呼び出す prompt file
```bash
mkdir -p .github/prompts
curl -fsSL https://raw.githubusercontent.com/kira-0521/agent-skills/main/railway-openclaw-troubleshoot/copilot/railway-openclaw-troubleshoot.prompt.md \
  -o .github/prompts/railway-openclaw-troubleshoot.prompt.md
```

VS Code のチャットで `/railway-openclaw-troubleshoot` のように呼び出せる。

### OpenClaw

```bash
# Claude Code互換のSKILL.mdなので、openclaw CLIで導入できる
openclaw skills install https://github.com/kira-0521/agent-skills/tree/main/railway-openclaw-troubleshoot/openclaw
```

または、Claude Code 同様に手動配置:
```bash
mkdir -p ~/.openclaw/skills/railway-openclaw-troubleshoot
curl -fsSL https://raw.githubusercontent.com/kira-0521/agent-skills/main/railway-openclaw-troubleshoot/openclaw/SKILL.md \
  -o ~/.openclaw/skills/railway-openclaw-troubleshoot/SKILL.md
```

## ソース・ビルド

このスキルは [content.md](./content.md) を single source of truth として、[build.sh](../build.sh) で各エージェント用に生成されている。

更新する場合は `content.md` のみ編集し、`./build.sh railway-openclaw-troubleshoot` を実行する。
