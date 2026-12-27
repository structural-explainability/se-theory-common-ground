# SE Theory: Common Ground

> Lean 4 formalization of fragment-relative common ground
> for Structural Explainability.

This repository formalizes when a bounded set of shared statements,
a referential fragment, remains compatible with interpretive frameworks
that may otherwise disagree.

Lean source files under `SE/` are authoritative for formal definitions,
predicates, assumptions, theorems, and proof obligations.

- [Lean API Reference](https://structural-explainability.github.io/se-theory-common-ground/lean/)
- [Leanguish Readings](https://structural-explainability.github.io/se-theory-common-ground/leanguish/)
- [GitHub Repository](https://github.com/structural-explainability/se-theory-common-ground)
- [Paper: Referential Common Ground](https://github.com/structural-explainability/paper-110-common-ground)
- [Reference registries](https://github.com/structural-explainability/se-theory-common-ground/tree/main/reference)
  mapping the paper's stable `se110.*` tags to Lean declarations
- [Research Doubts and Open Questions](https://github.com/structural-explainability/se-theory-common-ground/blob/main/DOUBTS.md)
- [Research Decisions](https://github.com/structural-explainability/se-theory-common-ground/blob/main/DECISIONS.md)

## Common Ground

[Neutral Substrate](https://structural-explainability.github.io/se-theory-neutral-substrate/)
assumes that a substrate's referential commitments are compatible
with every admissible framework.
This theory investigates what such compatibility requires,
for a stated fragment and a stated class of frameworks.

A referential fragment is a vocabulary with a theory over it.
The theory is satisfiable, rules something out, and uses a bounded vocabulary.
A framework is neutral on a vocabulary when it permits every valuation of that vocabulary.

The principal results are:

- A framework is neutral on a vocabulary exactly when it is jointly satisfiable
  with every satisfiable theory over that vocabulary (`neutralOn_iff_compatible`).
- Every framework is either neutral on a vocabulary or conflicts with some
  satisfiable theory over it (`dichotomy`).
- A satisfiable framework written entirely in a disjoint vocabulary
  is neutral on the vocabulary (`neutralOn_of_avoids`).
- Admissibility alone is not enough. When admissibility requires only satisfiability,
  no nontrivial fragment is compatible with every admissible framework
  (`not_compatible_bare_of_nontrivial`).

## Limits

The results hold for classical propositional logic.
They do not hold for every consequence system that Neutral Substrate allows,
and they do not establish Neutral Substrate's `ReferentialCommonGround` assumption.

This library states conditions in the abstract.
It does not certify any concrete realization: a realization must justify
its own referential fixing and framework class.

## Theory Structure

```mermaid
flowchart TB
    subgraph L1["Logic"]
        A["Propositional Language"]
        B["Valuations and Satisfaction"]
        C["Semantic Consequence"]
        D["Vocabularies"]
        E["Joint Consistency"]
    end
    subgraph L2["Fragment"]
        F["Referential Fragment"]
    end
    subgraph L3["Scope"]
        G["Permitted Valuations"]
        H["Neutral Frameworks"]
        I["Dichotomy"]
    end
    subgraph L4["Result"]
        J["Independence from Admissibility"]
        K["Neutrality for Frameworks Neutral on a Vocabulary"]
    end

    A --> B
    B --> C
    B --> D
    D --> E
    D --> F
    D --> G
    E --> H
    G --> H
    H --> I
    C --> J
    F --> J
    H --> K
    J --> K

    style L1 fill:#f5f5f5,stroke:#b0b0b0
    style L2 fill:#f5f5f5,stroke:#b0b0b0
    style L3 fill:#f5f5f5,stroke:#b0b0b0
    style L4 fill:#f5f5f5,stroke:#b0b0b0
```

The diagram follows the imports among the Lean modules.
Arrows are dependencies, not logical implications.

## Scope

Repository scope is defined in `SE_MANIFEST.toml`.

## Exclusions

Repository exclusions are defined in `SE_MANIFEST.toml`.

## Import

Downstream Lean projects should import the public surface:

`import SE.CommonGround`
