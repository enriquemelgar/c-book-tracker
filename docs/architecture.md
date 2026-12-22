# Architecture

## Current architecture

The project currently contains one executable entry point:

```text
src/main.c
```

This is deliberate. A first C project should make compilation, execution, control flow, and basic I/O visible before introducing module boundaries.

## Evolution rule

Create a new module only when it has a concrete responsibility required by the active milestone. A likely—but not guaranteed—evolution is:

```text
src/main.c             program coordination and terminal loop
include/book.h         public Book type and book operations
src/book.c             Book-related implementation
include/book_list.h    collection interface
src/book_list.c        collection implementation and ownership
include/storage.h      persistence interface
src/storage.c          file loading and saving
```

This is a roadmap, not a structure to create immediately. Names and boundaries should be reconsidered using evidence from the code.

## Dependency direction

When modules exist, `main.c` may depend on domain and storage interfaces. Domain code should not depend on terminal presentation details. Storage should receive data through an explicit interface rather than control the application.

## Data strategy

1. Begin with one book and fixed-size character arrays.
2. Move to a fixed-capacity array of books.
3. Introduce dynamic allocation only after capacity management and ownership can be explained.
4. Add persistence after the in-memory behavior is reliable.

## Design priorities

1. Correct and defined C behavior
2. Explicit bounds, ownership, and error handling
3. Code the learner can explain
4. Small functions with clear responsibilities
5. Testable logic separated from terminal interaction when justified
6. Minimal abstractions
