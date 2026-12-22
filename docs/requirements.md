# Book Tracker requirements

## Vision

Create a small command-line program for maintaining a personal reading list while learning C through progressively more demanding milestones.

## Intended user

A single person using the program locally in a terminal.

## Initial functional scope

The completed learning project should eventually allow the user to:

1. Add a book with a title and author.
2. List tracked books.
3. Record a reading status.
4. Search for a book.
5. Update or remove an existing book.
6. Save the collection to a local file.
7. Load the collection when the program starts.
8. Exit without leaking resources or corrupting saved data.

## Initial non-functional requirements

- Use C17 and the C standard library for the core project.
- Compile without warnings under the repository's warning flags.
- Handle invalid terminal input without crashing or invoking undefined behavior.
- Keep data ownership and cleanup understandable and explicit.
- Keep each milestone small enough to explain and verify.
- Add automated tests as logic becomes separable from terminal interaction.

## Out of scope until explicitly introduced

- Graphical or web interfaces
- Multiple users or authentication
- Network services
- External databases
- Third-party application frameworks
- Concurrency
- Premature generic data structures

## Milestone acceptance summaries

### Milestone 0 — First executable

Build, run, format, and explain a minimal C program.

### Milestone 1 — Interactive menu

Display a repeating menu, validate a command, and exit cleanly.

### Milestone 2 — Book model

Represent one book with a struct and display it through a focused function.

### Milestone 3 — Fixed-capacity collection

Add and list multiple books in memory while enforcing capacity and string bounds.

### Milestone 4 — Search and status

Search books and update reading status with testable non-interactive functions.

### Milestone 5 — Persistence

Save and load data using standard file I/O with explicit error handling.

### Milestone 6 — Dynamic storage

Introduce heap allocation and growth only after fixed-capacity behavior is correct.

### Milestone 7 — Release

Refactor justified responsibilities, complete tests and documentation, and produce a release build.
