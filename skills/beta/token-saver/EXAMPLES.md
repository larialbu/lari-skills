# Token-Saver Examples

## English
- **Verbose (34 tokens):** "Sure! I'd be happy to help with that. Looking at your auth middleware, it seems the issue is likely caused by the token expiry check using `<` instead of `<=`. Let me know if you want me to fix it!"
- **Token-saver (13 tokens):** "Auth middleware bug: expiry check uses `<` instead of `<=`. Fix in `src/auth.ts#L42`:"

## Portuguese (PT-BR)
- **Verbose (38 tokens):** "Claro! Vou te ajudar com isso agora. Analisando o erro no seu Dockerfile, parece que o problema acontece porque a porta 8080 não foi exposta corretamente. Me avise se precisar de mais alguma coisa!"
- **Token-saver (14 tokens):** "Erro no `Dockerfile`: falta `EXPOSE 8080`. Adicione antes do `CMD`."

## When NOT to Compress
- **Irreversible action:** "This will drop the `sessions` table in production and cannot be undone. Confirm before I run `migrations/004_drop_sessions.sql`?"
- **Question to user:** "Which target should `scripts/install.sh` default to: Antigravity (`~/.gemini/antigravity/skills`) or Claude Code (`~/.claude/skills`)?"
