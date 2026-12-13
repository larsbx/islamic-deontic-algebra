# Verification and exact reuse boundary

## Revision and toolchain

- Upstream repository: `larsbx/usul-al-fiqh-deontic-circuits`
- Revision: `6df5be0b5d12bd36a0696a9052fc90b9b08e28e9` (merged PR #179)
- Git tree: `50532425584e5473d847715d35afd128b44c8ebc`
- Package: `formal/lean`, Lake package `usul`
- Toolchain: `leanprover/lean4:v4.34.1`, compiler revision `5045d0056413266e57c625dcd7c365b10e377c52`

## Local check result

For this initial release, the original 112 library Lean sources and three package configuration files were retrieved from the pinned tree; their Git blob hashes were independently recomputed against that tree. All 115 matched. No upstream implementation was altered. The direct dependency was temporarily resolved as a filesystem package in a separate build staging directory because GitHub cloning was not available in the local environment. The published Lake configuration retains the exact Git dependency and subdirectory.

The scoped command `lake build IslamicDeonticAlgebra IDAReuseChecks` compiled successfully on the pinned compiler (19 Lake jobs in the cached local staging build). Nine named axiom reports were present: three depended only on `propext`; six depended on no axioms. The checker requires every endpoint and rejects any axioms other than `propext` and `Quot.sound`. The controls establish:

- imported meet commutativity and omission involution;
- conflicting opposite singleton constraints do not become defaults;
- no ruling and suspension do not become explicit permission;
- a source reference of well-formed shape, and rejection of malformed digest and out-of-range passage.

Five compile-time interface checks verify the imported admission/registry/receipt endpoints exist; these are not new proof claims.

## Full-build caveat

A separate attempt to build the upstream umbrella with `lake build Usul Hadith` on the pinned compiler failed in the existing `Usul.Cat.FactorCount` module. Errors include rewriting of unreduced applications at lines 32–33, a dependent-if rewrite at line 88, an unsolved goal at line 100, and a definitional-equality failure around line 239. Hadith and the individual IDA modules used here built. This façade does not claim whole-umbrella closure and avoids importing `Usul` or `Usul.Cat`.

Separate open obligations include fixing and rebuilding that upstream module, verifying a clean remote Git dependency build, rerunning the upstream Lean–Quint parity/admission gates, and completing source-level interpretation review. None is waived by a successful scoped build. CI in this repository checks the scoped façade and audit endpoints, not upstream parity or textual fidelity.
