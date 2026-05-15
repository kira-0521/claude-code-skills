# claude-code-skills

Claude Code 用に作成したスキル（agent skills）の集約リポジトリ。

## Available Skills

### railway-openclaw-troubleshoot

Railway 上にデプロイされた [OpenClaw](https://docs.openclaw.ai/) の接続・起動トラブルシュート用スキル。

カバーしている問題:

- `EADDRINUSE` などのポート占有エラー
- コンテナに `lsof` / `fuser` が無く `--force` が機能しない
- TCP TIME_WAIT でポートが解放されない
- `device pairing required` 認証エラー
- `disconnected (1000)` で接続直後に切断される
- ペアリング承認の副産物として残る `scope upgrade pending`
- 設定変更したのにモデル参照が反映されない
- `openai/claude-opus-4-7` のような存在しないモデル名

**Install:**

```bash
npx skills add kira-0521/claude-code-skills@railway-openclaw-troubleshoot
```

[詳細を見る](./railway-openclaw-troubleshoot/SKILL.md)

## Install all skills

```bash
# Browse and install interactively
npx skills find railway-openclaw-troubleshoot
```

## License

[MIT](./LICENSE)
