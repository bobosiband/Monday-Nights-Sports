# Conventions

These rules apply to every language and file in this repository. When a tool
or framework disagrees with a rule here, follow this doc unless there is a
specific reason to deviate, and leave a comment explaining why.

## Naming

Naming follows Java style in every language, regardless of the language's own
community conventions.

- `PascalCase` for classes and interfaces.
- `camelCase` for methods, functions, and variables.
- `UPPER_SNAKE_CASE` for constants.
- `kebab-case` for file names.

Examples:

- Class: `GameScheduler`
- Method or function: `recordScore`
- Variable: `currentRound`
- Constant: `MAX_PLAYERS_PER_TEAM`
- File: `game-scheduler.ts`, `record-score.sql`

## Code structure

Structure code as classes everywhere, Java style, including TypeScript. Prefer
a class with methods over a module of loose functions, even for small units of
behaviour. One primary class per file; the file name matches the class name in
kebab-case (for example, `GameScheduler` lives in `game-scheduler.ts`).

This applies even where the language would idiomatically use something else
(free functions in TypeScript, modules in Python, and so on). If a language
truly has no class construct, use the closest equivalent that preserves the
shape (a struct with methods, a record type, or similar).

## Indentation

- TypeScript: two spaces.
- SQL: two spaces.
- YAML: two spaces.
- Java: four spaces.

Use spaces, never tabs. Configure editors and formatters to match.

## Comments

- Every file starts with a header comment. The header names the file's
  purpose in one or two sentences. For classes, it also names the class.
- Every public class and every public method has a doc comment. Use the
  language's native doc comment syntax (`/** ... */` for Java and
  TypeScript, docstrings for Python, and so on).
- Comments explain why, not what. The code already says what it does;
  comments exist to capture intent, constraints, trade-offs, and context
  that a future reader cannot recover by reading the code alone.
- Do not restate the signature or the obvious behaviour in a comment.

## Prose style

The following rules apply to all written output in this repository: code
comments, doc files, commit messages, and PR bodies.

- No emojis anywhere.
- No em dashes.
- No en dashes.
- Use plain hyphens or restructure the sentence instead.

## Commit messages

- Plain messages. No prefixes such as `feat:`, `fix:`, `chore:`, or ticket
  tags like `[ABC-123]`.
- No trailers. In particular, no `Co-Authored-By` trailer, no `Signed-off-by`
  unless a specific workflow requires it, and no `Reviewed-by`.
- No mention of AI or Claude anywhere in the message or body. The commit is
  authored solely by the human committer.
- Imperative mood, sentence case, no trailing period on the subject line.

Examples of acceptable subjects:

- `Add daily joke workflow`
- `Fix off-by-one in round scheduler`
- `Rename GameScheduler to RoundScheduler`

## Pull requests

- Create PRs with the GitHub CLI and pass the body as a file: `gh pr create
  --title "..." --body-file path/to/body.md`. Do not pass the body inline
  with `--body` or with a heredoc.
- The body file may be a temporary file under the repo root or under a local
  scratch directory; do not commit it.
- The same rules from "Prose style" and "Commit messages" apply to PR bodies:
  no emojis, no em or en dashes, no mention of AI or Claude.
