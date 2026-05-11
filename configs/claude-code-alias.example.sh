# Claude Code をローカルのendpoint に向ける alias 例です。
# endpoint URL と model 名はサンプルです。
# --mcp-config では、Claude Code から利用する MCP サーバー設定を指定しています。

# 新規セッションで起動する alias。
alias claude_local='ANTHROPIC_AUTH_TOKEN="dummy" \
ANTHROPIC_BASE_URL="http://127.0.0.1:<port>" \
API_TIMEOUT_MS="3000000" \
CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1 \
ANTHROPIC_DEFAULT_HAIKU_MODEL="<local-model-name>" \
ANTHROPIC_DEFAULT_SONNET_MODEL="<local-model-name>" \
ANTHROPIC_DEFAULT_OPUS_MODEL="<local-model-name>" \
claude --mcp-config="$HOME/.claude/.mcp.json"'

# 直前のセッションを再開する alias。`claude -r` の `-r` は resume の意味です。
alias claude_local_resume='ANTHROPIC_AUTH_TOKEN="dummy" \
ANTHROPIC_BASE_URL="http://127.0.0.1:<port>" \
API_TIMEOUT_MS="3000000" \
CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1 \
ANTHROPIC_DEFAULT_HAIKU_MODEL="<local-model-name>" \
ANTHROPIC_DEFAULT_SONNET_MODEL="<local-model-name>" \
ANTHROPIC_DEFAULT_OPUS_MODEL="<local-model-name>" \
claude -r --mcp-config="$HOME/.claude/.mcp.json"'
