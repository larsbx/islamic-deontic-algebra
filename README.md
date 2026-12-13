# Islamic Deontic Algebra

A thin Lean entrypoint for the existing Islamic Deontic Algebra research programme. There is one canonical implementation of the mathematical algebra, typed judgments, and derivation/admission semantics: [usul-al-fiqh-deontic-circuits](https://github.com/larsbx/usul-al-fiqh-deontic-circuits/tree/6df5be0b5d12bd36a0696a9052fc90b9b08e28e9).

**This repository is a façade, not a rewrite, fork of semantics, or source of juristic authority.**

## Import

```lean
import IslamicDeonticAlgebra

#check Usul.Hukm
#check Usul.IDA.meet
#check Usul.IDA.Judgment.Record
#check Usul.IDA.Derivation.verifyReceipt_sound
#check Usul.IDA.Admission.Plan.conditional_sound
```

The Lake dependency is pinned to the exact revision above and the upstream package subdirectory `formal/lean`. The toolchain is Lean 4.34.1. Downstream code can also depend on that upstream revision directly, importing the same canonical types.

## Boundaries

- The five statuses are qualitative and ordered by the upstream doing/leaving semantics; wire tags are not cardinal utilities.
- Unresolved, absent, partial, suspended, and conflicting evidence do not become another ruling or default permission.
- Taklifi and the declaratory/sign questions remain distinct answer families.
- The formal derivation/admission gates are conditional on an independently trusted, source-bound environment. They do not authenticate human authority, interpret source text, or publish a ruling.
- Hanbali specialization, juristic policy profiles, and domain-level evidence remain outside the algebra. Consult the [formalization programme](https://github.com/larsbx/hanbali-formalization) and [shared kernel](https://github.com/larsbx/hanbali-formal-kernel).

## Verification

```sh
lake build IslamicDeonticAlgebra IDAReuseChecks
# For a fresh build with audit receipts:
lake clean
lake build IslamicDeonticAlgebra IDAReuseChecks 2>&1 | tee checks.log
python3 check_axioms.py checks.log
```

The scoped checks exercise inherited operations and missing/conflicting-evidence and malformed-reference controls. Source digest shape is not verification of actual bytes.

The full upstream `Usul` umbrella currently has a separate existing build failure in `Usul.Cat.FactorCount` at this revision; the entrypoint intentionally consumes individual upstream modules. See [verification scope](docs/verification.md). No claim is made that the complete upstream repository, its Quint corpus, or a Hanbali legal conclusion has been verified by this façade.

## Upstream reading

- [Algebra specification](https://github.com/larsbx/usul-al-fiqh-deontic-circuits/blob/6df5be0b5d12bd36a0696a9052fc90b9b08e28e9/docs/research/islamic-deontic-algebra-spec.md)
- [Typed judgment records](https://github.com/larsbx/usul-al-fiqh-deontic-circuits/blob/6df5be0b5d12bd36a0696a9052fc90b9b08e28e9/docs/research/ida-judgment-records.md)
- [Source-bound derivations](https://github.com/larsbx/usul-al-fiqh-deontic-circuits/blob/6df5be0b5d12bd36a0696a9052fc90b9b08e28e9/docs/research/ida-source-derivations.md)
- [Open problem register](https://github.com/larsbx/usul-al-fiqh-deontic-circuits/blob/6df5be0b5d12bd36a0696a9052fc90b9b08e28e9/docs/research/ida-open-problems.md)
