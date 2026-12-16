<p align="center"><img alt="Agent Skills" src="https://img.shields.io/badge/Agent-skills-D97757?style=flat-square&labelColor=1B2632"> <img alt="Skills" src="https://img.shields.io/badge/skills-13-2F8A5B?style=flat-square&labelColor=1B2632"> <img alt="Status beta" src="https://img.shields.io/badge/status-beta-B87A12?style=flat-square&labelColor=1B2632"> <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a></p>

<p align="center"><a href="README.md">English</a></p>

**Skills atômicas para agentes de IA que eu realmente uso.** Cada uma faz um único trabalho, para você instalar só o que precisa, encaixar no seu fluxo e adaptar. Open source e local por padrão; serviços pagos são opcionais, nunca obrigatórios.

> Tudo aqui está em **beta**: as skills são usadas no dia a dia e evoluem continuamente. Nomes e arquivos podem mudar.

## Skills

| Skill | Função | Como usar |
|---|---|---|
| **Engenharia de IA & Agentes** | | |
| [`sdd-architect`](skills/beta/sdd-architect) | Transforma uma ideia vaga em `spec.md`, `requirements.md` e `context-architecture.md` antes de codar. | `/sdd-architect agente de triagem` |
| [`context-harness`](skills/beta/context-harness) | Audita prompts, limites de MCPs/ferramentas e memória para reduzir alucinações e inchaço. | `/context-harness src/agent/` |
| [`rag-reviewer`](skills/beta/rag-reviewer) | Diagnostica falhas em pipelines RAG e sugere ajustes de chunking, metadados e avaliação. | `/rag-reviewer src/rag/` |
| **Pesquisa & Colaboração** | | |
| [`research-structurer`](skills/beta/research-structurer) | Transforma notas soltas em projeto de pesquisa/TCC (problema, objetivos, metodologia e lacunas). | `/research-structurer notes.md` |
| [`collab-visibility`](skills/beta/collab-visibility) | Guia documentação viva, InnerSource, rituais leves e métricas claras de progresso. | `/collab-visibility` |
| [`literature-synthesizer`](skills/beta/literature-synthesizer) | Extrai metodologias, resultados, convergências e divergências entre múltiplos artigos. | `/literature-synthesizer papers/` |
| **Comunidade & Eventos Tech** | | |
| [`hackathon-architect`](skills/beta/hackathon-architect) | Gera cronograma, desafios, critérios de avaliação e roteiros de abertura/encerramento. | `/hackathon-architect hackathon 24h` |
| [`cfp-curator`](skills/beta/cfp-curator) | Avalia propostas de CFP, equilibra senioridade na grade e ajuda iniciantes no abstract. | `/cfp-curator submissions.csv` |
| **Conteúdo Tech & Carreira** | | |
| [`tech-content-scripter`](skills/beta/tech-content-scripter) | Transforma temas complexos de infra/IA em roteiros de Reels ou Carrosséis sem clichês. | `/tech-content-scripter Docker OOM` |
| [`socratic-code-mentor`](skills/beta/socratic-code-mentor) | Faz code review com perguntas guiadas para ensinar fundamentos sem entregar a resposta pronta. | `/socratic-code-mentor UserList.tsx` |
| [`video-edit-style`](skills/beta/video-edit-style) | Mantém um guia vivo `edit-style.md`, calibra por vídeos de referência e registra correções. | `/video-edit-style calibrar clips/` |
| **Estudos & Aprendizado** | | |
| [`lesson`](skills/beta/lesson) | Aula única em HTML: mapa do mundo, cenário -> falha -> causa raiz -> conceito, com fontes primárias. | `/lesson idempotency keys` |
| **Fluxo & Produtividade** | | |
| [`token-saver`](skills/beta/token-saver) | Modo enxuto sem enrolação que economiza tokens mantendo 100% dos fatos técnicos, códigos e caminhos. | `/token-saver` |

Cada pasta de skill tem seu próprio `README.md` com uso, requisitos e um exemplo.

## Instalação

```sh
git clone https://github.com/larialbu/lari-skills && cd lari-skills
scripts/install.sh                 # todas as skills (padrão: Antigravity)
scripts/install.sh <nome-da-skill> # ou apenas as que você quiser
```

Por padrão, `scripts/install.sh` instala em `~/.gemini/antigravity/skills` (Antigravity). Você pode apontar para qualquer agente ou diretório:

```sh
SKILLS_DIR=~/.claude/skills scripts/install.sh   # Claude Code
scripts/install.sh --target claude               # atalho para ~/.claude/skills
scripts/install.sh --target antigravity          # atalho para ~/.gemini/antigravity/skills
```

Ou peça ao seu agente de código:

```txt
Instale as skills deste repositório para mim seguindo o AGENTS.md.
```

## Arquitetura

| Decisão | Como | ADR |
|---|---|---|
| Um trabalho por skill | Skills se compõem por arquivos, nunca chamando passos internos umas das outras | [ADR 001](docs/adr/001-atomic-skills.md) |
| Maturidade | Toda skill começa em `skills/beta/` e gradua quando seus passos estabilizam | [ADR 002](docs/adr/002-beta-folder.md) |
| Dependências | Open source e local por padrão; serviços pagos são sempre opcionais | [ADR 003](docs/adr/003-open-source-by-default.md) |
| Nova skill | Uma pasta em `skills/beta/<nome>/` com `SKILL.md` e `README.md` | [Contributing](CONTRIBUTING.md) |

```
skills/beta/<nome>/   SKILL.md · README.md · arquivos de apoio
skills/_template/     Modelo inicial para novas skills
scripts/install.sh    Copia as skills para ~/.gemini/antigravity/skills (ou SKILLS_DIR)
docs/                 ADRs e documentação
```

## Links

[ADRs](docs/adr) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [AGENTS.md](AGENTS.md) · Licença MIT.
