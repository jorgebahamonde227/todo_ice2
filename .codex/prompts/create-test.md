---
description: Create tests for a specific file, optionally following an existing test example.
argument-hint: <target-file> [example-test-file]
---

Create or update tests for the target file: `$1`.

If a second argument is provided, use this test file as a reference for style, structure, naming, helpers, and conventions: `$2`.

Follow this workflow:

1. Read the target file and understand its public behavior, edge cases, dependencies, and expected failure modes.
2. Inspect nearby or existing tests to identify the project's test framework, file naming conventions, setup utilities, mocks, fixtures, and assertion style.
3. If `$2` is provided, prioritize it as the main example for how the new tests should look.
4. Create the most appropriate test file if it does not exist, or extend the existing test file if one already covers the target.
5. Cover the important behavior of the target file with focused tests, including meaningful edge cases and error paths when relevant.
6. Avoid broad refactors or unrelated changes.
7. Run the narrowest relevant test command for the new or updated tests. If that is not obvious, inspect package scripts or project documentation first.
8. Report what was added or changed, which command was run, and any remaining gaps or blockers.

Use the repository's existing patterns over introducing new testing utilities.
