# socratic-code-mentor

A technical tutor that guides students and junior developers through code reviews using Socratic questions on front-end, APIs, and best practices — stimulating reasoning instead of handing over ready-made answers.

## Usage

Ask your agent:

```txt
/socratic-code-mentor src/components/UserList.tsx
```

Or in Portuguese:

```txt
Me faça perguntas guiadas de code review sobre minha API em src/routes/orders.ts sem me dar a resposta pronta
```

## Requirements

- None (reads your code files or pasted snippets).

## Example

**Input:** A React component fetching data with no error handling and a `<div onClick>` button.

**Output:**
- Specific praise for clean component props.
- 1st guided question about what renders when `fetch` rejects, waiting for the student's reasoning before moving to accessibility.
