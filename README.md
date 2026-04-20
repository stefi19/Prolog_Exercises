## Prolog Exercises — Labs 1–6

This repository contains solutions and supporting materials for the first six Prolog labs from the LP (Logic Programming) course.

Each `labN.pl` file contains Prolog predicates implementing the exercises for that lab. The PDF files (L1..L07) are the lab descriptions/requirements.

### Lab 1 — Introduction to Prolog

- Files: `lab1.pl`, `L1. (EN) Introduction to Prolog.pdf`
- Content summary: basic facts and simple relations. Defines people (predicates `woman/1`, `man/1`) and family relationships (`parent/2`). Implements derived relations such as `mother/2`, `father/2`, `sibling/2`, `sister/2`, `brother/2`, `aunt/2`, `uncle/2`, `grandmother/2`, `grandfather/2`, and `ancestor/2`.

### Lab 2 — Arithmetic and Recursion

- Files: `lab2.pl`, `L02. (EN) Arithmetic Operations.pdf`
- Content summary: numeric algorithms and control structures in Prolog. Implements greatest common divisor (`gcd1/3`) and least common multiple (`lcm/3`), triangle validity (`triangle/3`), quadratic solver helper (`delta/4`, `solve/4`), power (`power/3` using forward/backward recursion), Fibonacci (`fib/2`, `fib1/2`), and loop-like accumulators for summation variants (`for/3`, `for_bw/2`, `while/3`, `dowhile/3`).

### Lab 3 — Lists and Higher-Order List Algorithms

- Files: `lab3.pl`, `L03. (EN) Operations on Lists.pdf`
- Content summary: common list operations implemented in Prolog. Includes `add_first/3`, `append3/4`, `sum_bw/2` (backward) and `sum_fw/2` (forward accumulator), parity separation (`separate_parity/3`), remove duplicates (`remove_duplicates/2`), element replacement (`replace_all/4`), dropping every k-th element (`drop_k/3`, `drop_k2/3`), removing consecutive duplicates (`remove_consecutive_duplicates/2`), and packing consecutive duplicates (`pack_consecutive_duplicates/2`).

### Lab 4 — Set-like List Operations and Sequence Utilities

- Files: `lab4.pl`, `L04. (EN) The Cut.pdf`
- Content summary: set operations and selection utilities. Contains `union/3`, `intersect/3`, `diff/3` and variants, functions to find and remove minima/maxima (`min_fw/3`, `del_min/2`, `max_fw/3`, `del_max/2`, etc.), counting single-occurrence elements (`count_singles/2`), delete-all-duplicates (`delete_all_duplicates/2`), and `longest_common_sublist/3` (find the longest contiguous sublist common to two lists).

### Lab 5 — Sorting Algorithms and Permutation-based Sorting

- Files: `lab5.pl`, `L05. (EN) Sorting Methods.pdf`
- Content summary: multiple sorting techniques implemented in Prolog. Includes selection-sort style (`sel_sort_max/2`), a bubble-sort variant with a fixed number of passes (`bubble_sort_fixed/3`), and character sorting utilities (`sort_chars/2`) which rely on permutation generation and ordering checks.

### Lab 6 — Nested/Deep Lists and Atomic Operations

- Files: `lab6.pl`, `L06. (EN) Deep Lists.pdf`
- Content summary: operations on possibly nested lists (deep lists). Implementations include removing minima while preserving structure (`del_min/2` and helpers), counting and summing atomic elements in nested lists (`count_atomic/2`, `sum_atomic/2`), element replacement throughout nested lists (`replace/4`), and other helpers for nested structures.

## How to run

1. Ensure SWI-Prolog is installed. On macOS you can install via Homebrew if needed:

```bash
brew install swi-prolog
```

2. Start the Prolog REPL and load a lab file (example: `lab3.pl`):

```bash
swipl -s lab3.pl
```

3. Run queries in the REPL. Example:

```prolog
?- sum_fw([1,2,3,4], S).
```

## Notes & next steps

- The repository also includes the PDF requirements for each lab (L1..L07). Lab 7 (PDF present) has not been added as a `.pl` solution yet.
- If you'd like, I can:
  - Commit this README and push it for you.
  - Add a short usage section with sample queries per lab.
  - Generate tests or simple runners for each lab.

---

Created from the current `labN.pl` sources — descriptions are derived from the predicates implemented in those files.
