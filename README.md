# C Book Tracker

A command-line book tracker built as a first C learning project.

The project begins deliberately small and grows in milestones. The first versions use simple procedural C and fixed-size data. Pointers, dynamic memory, file persistence, and broader architecture will be introduced only after the foundations are understood.

## Current status

The repository contains a minimal, buildable C17 program. The first learning task is documented in Pi Roam's **Learning HQ**.

## Requirements

- A C17-compatible compiler
- GNU Make
- `clang-format` (the setup can use the copy bundled with Xcode)
- Git

The initial environment uses Apple Clang on macOS.

## Commands

```sh
make              # Build the debug executable
make run          # Build and run it
make check        # Verify formatting and build with strict warnings
make format       # Format C source and header files
make sanitize     # Build and run with AddressSanitizer and UndefinedBehaviorSanitizer
make clean        # Remove generated build files
```

The executable is generated at:

```text
build/debug/book-tracker
```

## First task

1. Run `make` and inspect the compiler command.
2. Run `make run` and observe the starter output.
3. Edit only `src/main.c` so it prints:
   - a clear Book Tracker title
   - a short description of what the future application will do
4. Run `make format`.
5. Run `make check` and `make run`.
6. Explain every line of `src/main.c` in your own words.
7. Commit the change as one focused Git commit.

Do not implement the interactive menu yet.

## Documentation

- `AGENTS.md` — repository guidance for Pi and other coding agents
- `docs/requirements.md` — product scope and milestone requirements
- `docs/architecture.md` — the intentionally minimal starting architecture
- `docs/learning-log.md` — learner-owned reflections and evidence

## Learning rule

The learner is the primary developer. Assistance should begin with questions and hints rather than complete feature implementations.
