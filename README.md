# local-coding-agent

Claude Code や Codex CLI などのコーディングエージェントは、使用モデルをローカルの endpoint に差し替えて使用できます。

このリポジトリでは、Claude Code の実行例をメモしています。

## 構成

```text
開発端末
  |
  v
Claude Code
  ├─ モデル実行 -> ローカルのendpoint -> ローカルモデル
  └─ 検索      -> MCPサーバー -> 検索エンジン
```

## 使い方

`configs/claude-code-alias.example.sh` に、エイリアス設定のサンプルを置いています。
`configs/mcp-config.example.json` には `--mcp-config` で指定する MCP サーバー設定のサンプルを置いています。

```bash
alias claude_local='ANTHROPIC_AUTH_TOKEN="dummy" \
ANTHROPIC_BASE_URL="http://127.0.0.1:<port>" \
API_TIMEOUT_MS="3000000" \
CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1 \
ANTHROPIC_DEFAULT_HAIKU_MODEL="<local-model-name>" \
ANTHROPIC_DEFAULT_SONNET_MODEL="<local-model-name>" \
ANTHROPIC_DEFAULT_OPUS_MODEL="<local-model-name>" \
claude --mcp-config="$HOME/.claude/.mcp.json"'
```

`ANTHROPIC_BASE_URL` には、手元からアクセスできるローカル endpoint を指定します。

MCP設定を使う場合は、サンプルを `~/.claude/.mcp.json` に配置してから `--mcp-config` で指定します。
この例では、SearXNG を検索用のMCPサーバーとして登録しています。

## リポジトリ構成

```text
.
├── README.md
├── configs
│   ├── claude-code-alias.example.sh
│   └── mcp-config.example.json
```


## 公式ドキュメント

- Claude Code overview: https://docs.anthropic.com/en/docs/claude-code/overview
- Claude Code settings: https://docs.anthropic.com/en/docs/claude-code/settings
- Claude Code MCP: https://docs.anthropic.com/en/docs/claude-code/mcp
