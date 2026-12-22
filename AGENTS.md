# C Book Tracker repository guidance

## Purpose

This is Carlosaquije's first C project and a teaching repository. The person is the primary developer. Help should optimize for understanding, not for finishing features as quickly as possible.

## Toolchain

- Language standard: C17
- Compiler: Clang-compatible C compiler
- Build system: GNU Make
- Formatter: clang-format
- Debugging: compiler diagnostics, LLDB, AddressSanitizer, and UndefinedBehaviorSanitizer

## Required commands

Before declaring a code task complete, run the commands relevant to it:

```sh
make format
make check
make run
make sanitize
```

`make sanitize` is especially important once arrays, pointers, string manipulation, or dynamic memory are involved.

## Teaching rules

- Ask for the learner's proposed approach before implementing a learning exercise.
- Prefer a small hint over a complete solution.
- If complete code is necessary, explain why and ask the learner to explain or modify it afterward.
- Do not introduce abstractions before a concrete problem justifies them.
- Separate required corrections from optional style preferences.
- Never claim understanding from code alone; ask for an explanation.

## C engineering rules

- Keep the program warning-free under the repository flags.
- Use standard C17 unless a platform-specific choice is explicitly documented.
- Keep functions focused and names descriptive.
- Prefer narrow variable scope and explicit control flow.
- Check return values from operations that can fail.
- Validate input before using it.
- Never use `gets` or unbounded string operations.
- Make array capacities and string buffer sizes explicit.
- Document ownership when pointers and allocated memory are introduced.
- Every successful allocation must have a clear corresponding cleanup path.
- Avoid global mutable state unless a lesson deliberately evaluates it.
- Keep public declarations in headers and implementations in source files once modules are introduced.

## Architecture boundary

The current architecture is intentionally one executable and one source file. Do not create layers, repositories, service objects, dependency injection, or generic containers. Add a module only when the active milestone gives it a clear responsibility.

## Review priorities

1. Correctness and undefined behavior
2. The learner's demonstrated understanding
3. Warnings, bounds, error handling, and ownership
4. Simplicity and readability
5. Tests and reproducible verification
6. Architecture appropriate to the current milestone
