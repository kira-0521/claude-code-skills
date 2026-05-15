# agent-skills

複数のAIエージェントで使えるスキル集。`content.md` を single source of truth として、各エージェント用のフォーマットに自動生成する。

## Supported agents

| Agent | Format | Install location |
|---|---|---|
| **Claude Code** | `SKILL.md` (YAML frontmatter) | `~/.claude/skills/<name>/SKILL.md` |
| **Cursor** | `.mdc` (YAML frontmatter) | `.cursor/rules/<name>.mdc` |
| **Codex (OpenAI)** | `AGENTS.md` | プロジェクトルート or `~/.codex/AGENTS.md` |
| **GitHub Copilot** | `copilot-instructions.md` / `.prompt.md` | `.github/copilot-instructions.md` |
| **OpenClaw** | `SKILL.md` (Claude Code互換) | `openclaw skills install ...` |

## Available skills

### railway-openclaw-troubleshoot

Railway 上にデプロイされた [OpenClaw](https://docs.openclaw.ai/) の接続・起動トラブルシューティング。

カバーする問題:

- `EADDRINUSE` などのポート占有エラー
- コンテナに `lsof` / `fuser` が無く `--force` が機能しない
- TCP TIME_WAIT でポートが解放されない
- `device pairing required` 認証エラー
- `disconnected (1000)` で接続直後に切断される
- ペアリング承認の副産物として残る `scope upgrade pending`
- 設定変更したのにモデル参照が反映されない
- `openai/claude-opus-4-7` のような存在しないモデル名

→ [スキル詳細とインストール手順](./railway-openclaw-troubleshoot/README.md)

## ディレクトリ構成

```
agent-skills/
├── README.md
├── LICENSE
├── build.sh                          ← 共通本文から各エージェント用ファイルを生成
└── <skill-name>/
    ├── README.md                     ← スキル概要 + 各エージェントでの導入方法
    ├── meta.yaml                     ← name / title / description
    ├── content.md                    ← ★ 共通本文 (single source of truth)
    ├── claude-code/SKILL.md          ← generated
    ├── cursor/<name>.mdc             ← generated
    ├── codex/AGENTS.md               ← generated
    ├── copilot/
    │   ├── copilot-instructions.md   ← generated
    │   └── <name>.prompt.md          ← generated
    └── openclaw/SKILL.md             ← generated
```

## スキルを追加する

1. 新しいディレクトリを作成
   ```bash
   mkdir my-skill
   ```
2. `my-skill/meta.yaml` と `my-skill/content.md` を作成
3. ビルド実行
   ```bash
   ./build.sh my-skill          # 個別ビルド
   ./build.sh                   # 全スキルビルド
   ```
4. commit & push

## スキルを更新する

1. `<skill-name>/content.md` を編集（**ここだけ編集すればOK**）
2. `./build.sh` を実行
3. commit & push

利用者は各エージェントの更新コマンド（例: `npx skills update`）で最新版を取得可能。

## License

[MIT](./LICENSE)
