## Prolog Exercises — Labs 1–7

This repository contains solutions and supporting materials for the first six Prolog labs from the LP (Logic Programming) course.

Each `labN.pl` file contains Prolog predicates implementing the exercises for that lab. The PDF files (L1..L07) are the lab descriptions/requirements.

### Lab 1 — Introduction to Prolog

- Files: `lab1.pl`, `L1. (EN) Introduction to Prolog.pdf`
- Content summary: basic facts and simple relations. Defines people (predicates `woman/1`, `man/1`) and family relationships (`parent/2`). Implements derived relations such as `mother/2`, `father/2`, `sibling/2`, `sister/2`, `brother/2`, `aunt/2`, `uncle/2`, `grandmother/2`, `grandfather/2`, and `ancestor/2`.

Detailed predicates and notes:
- Facts: `woman/1`, `man/1`, `parent/2` describing a small family database.
- Derived relations: `mother/2`, `father/2`, `sibling/2`, `sister/2`, `brother/2`, `aunt/2`, `uncle/2`, `grandmother/2`, `grandfather/2`, `ancestor/2`.
- Usage: basic family queries, example `?- mother(X, ana).` or `?- ancestor(X, carmen).`.

### Lab 2 — Arithmetic and Recursion

- Files: `lab2.pl`, `L02. (EN) Arithmetic Operations.pdf`
- Content summary: numeric algorithms and control structures in Prolog. Implements greatest common divisor (`gcd1/3`) and least common multiple (`lcm/3`), triangle validity (`triangle/3`), quadratic solver helper (`delta/4`, `solve/4`), power (`power/3` using forward/backward recursion), Fibonacci (`fib/2`, `fib1/2`), and loop-like accumulators for summation variants (`for/3`, `for_bw/2`, `while/3`, `dowhile/3`).

Detailed predicates and notes:
- Number-theory: `gcd1/3` (recursive subtraction GCD) and `lcm/3`.
- Geometry/validation: `triangle/3` checks triangle inequality.
- Quadratic equations: `delta/4` computes discriminant, `solve/4` computes roots (note: uses sqrt/1 and assumes real roots).
- Exponentiation: `power/3` with forward (`power_fw/4`) and backward (`power_bw/3`) styles.
- Fibonacci implementations: naive `fib/2` and accumulator-based `fib1/2` / `fib2/4` for linear-time generation.
- Loop/accumulator patterns: `for/3`, `for_bw/2`, `while/3`, `dowhile/3` — examples of building iterative computations with recursion and accumulators.
- Usage: mathematical queries, example `?- gcd1(12,18,R).` or `?- power(2,8,P).`.

### Lab 3 — Lists and Higher-Order List Algorithms

- Files: `lab3.pl`, `L03. (EN) Operations on Lists.pdf`
- Content summary: common list operations implemented in Prolog. Includes `add_first/3`, `append3/4`, `sum_bw/2` (backward) and `sum_fw/2` (forward accumulator), parity separation (`separate_parity/3`), remove duplicates (`remove_duplicates/2`), element replacement (`replace_all/4`), dropping every k-th element (`drop_k/3`, `drop_k2/3`), removing consecutive duplicates (`remove_consecutive_duplicates/2`), and packing consecutive duplicates (`pack_consecutive_duplicates/2`).

Detailed predicates and notes:
- List constructors/manipulation: `add_first/3`, `append3/4` (append three lists), `replace_all/4`.
- Summation: `sum_bw/2` (recursive back) and `sum_fw/2` (accumulator-forward).
- Parity separation: `separate_parity/3` (forward accumulator) and `separate_parity_bw/3` (backward definition).
- Duplicate handling: `remove_duplicates/2` (remove repeated elements), `remove_consecutive_duplicates/2`, `pack_consecutive_duplicates/2` (group runs of equal elements).
- Element removal: `drop_k/3`, `drop_k2/3` (variants to drop every k-th element).
- Usage: practical list transformations and examples like `?- pack_consecutive_duplicates([a,a,b,b,b,c], R).`.

### Lab 4 — Set-like List Operations and Sequence Utilities

- Files: `lab4.pl`, `L04. (EN) The Cut.pdf`
- Content summary: set operations and selection utilities. Contains `union/3`, `intersect/3`, `diff/3` and variants, functions to find and remove minima/maxima (`min_fw/3`, `del_min/2`, `max_fw/3`, `del_max/2`, etc.), counting single-occurrence elements (`count_singles/2`), delete-all-duplicates (`delete_all_duplicates/2`), and `longest_common_sublist/3` (find the longest contiguous sublist common to two lists).

Detailed predicates and notes:
- Set-like operations: `union/3`, `intersect/3`, `difference/3` / `diff/3` and variants; these treat lists as sets (order-insensitive) when appropriate.
- Extremal element helpers: `min_fw/3`, `max_fw/3`, `del_min/2`, `del_max/2`, and alternative implementations `del_min1/3`, `del_max1/3`.
- Duplicate and frequency utilities: `count_singles/2` (count elements appearing exactly once), `delete_all_duplicates/2` (remove elements that have duplicates), `delete_all_duplicates_helper/3`.
- Sublist utilities: `sublist/2`, `longest_common_sublist/3`, `longest_list/2` (select longest from a list of lists).
- Usage: tasks such as set difference and extracting unique items — e.g., `?- longest_common_sublist([1,2,3,4],[9,2,3,8], R).`.

### Lab 5 — Sorting Algorithms and Permutation-based Sorting

- Files: `lab5.pl`, `L05. (EN) Sorting Methods.pdf`
- Content summary: multiple sorting techniques implemented in Prolog. Includes selection-sort style (`sel_sort_max/2`), a bubble-sort variant with a fixed number of passes (`bubble_sort_fixed/3`), and character sorting utilities (`sort_chars/2`) which rely on permutation generation and ordering checks.

Detailed predicates and notes:
- Selection sort: `sel_sort_max/2` (select maximum and build sorted list).
- Bubble-like sorting: `bubble_sort_fixed/3` (performs K passes; `one_pass/3` helper).
- Permutation-based sorting and character sorting: `perm_sort/2`, `perm/2`, `is_ordered/1`, and `sort_chars/2` (uses `char_code/2` to sort characters lexicographically).
- Usage: demonstrates different algorithmic styles in Prolog (generate-and-test vs constructive selection) — e.g. `?- sel_sort_max([3,1,2], R).`.

### Lab 6 — Nested/Deep Lists and Atomic Operations

- Files: `lab6.pl`, `L06. (EN) Deep Lists.pdf`
- Content summary: operations on possibly nested lists (deep lists). Implementations include removing minima while preserving structure (`del_min/2` and helpers), counting and summing atomic elements in nested lists (`count_atomic/2`, `sum_atomic/2`), element replacement throughout nested lists (`replace/4`), and other helpers for nested structures.

Detailed predicates and notes:
- Nested-list utilities: `del_min/2` (variants that operate on nested structures), `del_min_fw/4`, and helpers like `prepend_if_ne/4`.
- Atomic operations on deep lists: `count_atomic/2` counts atomic elements across nested lists; `sum_atomic/2` sums numeric atomic elements.
- Replacement across nested lists: `replace/4` traverses nested lists and replaces matching atomic values recursively.
- Usage: operate on tree-like or nested list data; examples: `?- count_atomic([1,[2,3],4], R).`.

### Lab 7 — Trees

- Files: `lab7.pl`, `L07. (EN) Trees.pdf`
- Content summary: binary and ternary tree algorithms and utilities. The file implements classic binary-tree operations and also works with ternary trees. Key predicates include:
	- Binary tree traversals: `inorder/2`, `preorder/2`, `postorder/2`.
	- Tree printing: `pretty_print/1` (binary), `pretty_print_ternary/1` (ternary).
	- Search/insert/delete on binary search trees: `search_key/2`, `insert_key/3`, `delete_key/3` (predecessor-based), and `delete_key_succ/3` (successor-based) with helpers `get_pred/3` and `get_succ/3`.
	- Heights and structural metrics: `height/2`, `ternary_height/2`, `diam/2` (tree diameter).
	- Ternary-tree traversals: `preorder3/2`, `inorder3/2`, `postorder3/2`.
	- Utilities: `leaf_list/2` (collect leaf keys), `internal_list/2` (collect internal node keys), `same_depth/3` (nodes at given depth), `ternary_tree/1` and `binary_tree/1` sample trees.
	- Symmetry checks: `symmetric/1` (recursive mirror check) and `symmetric_iter/1` / `mirror_iter/2` (iterative stack-based variant).

Examples in the code show typical queries and expected results (e.g., computing the diameter, collecting leaves, or checking symmetry after deletions).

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
