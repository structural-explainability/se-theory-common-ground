# Changelog

<!-- markdownlint-disable MD024 -->

All notable changes to this project will be documented in this file.

The format is based on **[Keep a Changelog](https://keepachangelog.com/en/1.1.0/)**
and this project adheres to **[Semantic Versioning](https://semver.org/spec/v2.0.0.html)**.

---

## [Unreleased]

---

## [0.4.0] - 2026-12-29

### Changed

- Updated `mathlib-mini` to v0.3.0 and Neutral Substrate to v0.15.0.
- Updated Lean to v4.37.1 in the library and `lint/`, with Batteries v4.37.0
  in `lint/`. Batteries has no v4.37.1 tag.
- The lint driver imports `Batteries.Linter` in place of the deprecated
  `Batteries.Tactic.Lint`, and no longer has a `module` header, which hid
  theorem proofs from the linters. The list of linters is unchanged. One of
  them, `unusedHavesSuffices`, finds nothing at present, because Batteries has
  turned its test off.
- Updated the shared project files with `pup-up`.
- Docs deployment uses no caches, so that old files are never published.
- The release procedure no longer waits for the docs deployment before tagging.

---

## [0.3.0] - 2026-12-27

### Added

- Leanguish pages on the documentation site, one for each Lean file,
  updated after every push.
- Introduction and recommended starting points for the Leanguish pages,
  in `reference/leanguish.toml`.
- `Result/Neutrality.lean`: a satisfiable substrate over a vocabulary is
  neutral when every admissible framework is neutral on that vocabulary.

### Changed

- Uses Neutral Substrate v0.14.0.
- Standing rules moved from `DOUBTS.md` (Register 3, entries marked
  STANDING RULES) to a new Standing Rules section of `DECISIONS.md`,
  following the SE Research Doubts Standard: doubts record open questions,
  decisions record standing rules. Entries are renumbered `SR-001` onward;
  their text is unchanged, with Concern, Current Knowledge, and Standing Rules
  headed Context, Basis, and Rules. `DOUBTS.md` Register 3 now points to
  `DECISIONS.md`.

### Fixed

- `docs/en/index.md` described Neutral Substrate and linked to its paper.
  It now describes Common Ground, its results and limits, and its own module structure.
- Duplicate imports in the test inventory.

### Removed

- Files copied from Neutral Substrate that nothing here used:
  copies of its negation and proposition carrier modules in `Result/`,
  an empty `NeutralityCorollary.lean`, the generated registries in
  `data/neutral-substrate/`, and the SE-100 basis, audit, and scripts.
  The declarations, references, and public import surface are unchanged.

---

## [0.2.1] - 2026-10-30

### Updated

- Updated the Lean toolchain (see `lean-toolchain`).
- `rel.ps1`: added `lake clean`, `CITATION.cff` validation, and Markdown lint.
- `ci-lean.yml`: added `CITATION.cff` validation, SE manifest validation,
  Markdown lint, and cancellation of superseded runs on the same branch.
- `leanchecker` and the axiom audit are skipped in this repo because it
  depends on other SE theory packages. A source scan for `axiom`
  declarations and `native_decide` runs instead.

---

## [0.2.0] - 2026-10-26

### Updated

- moved out lint/
- replaced Mathlib with MathlibMini
- minor documentation updates
- partial uvx pup-up of supporting files
- clarifications
- Updated license notice.
- Added headers to Lean files.

---

## [0.1.0] - 2026-10-25

### Added

- Concrete classical propositional logic as an instance of the
  Neutral Substrate `ConsequenceSystem`:
  `Formula`, `language`, `Valuation`, `eval`, `Satisfies`, `SemanticEntails`, and `semanticConsequenceSystem`, with `consistent_iff_satisfiable`.
- Vocabularies and joint consistency: `Vocabulary`, `FormulaIn`, `TheoryIn`,
  `eval_congr`, `splice`, and `satisfiable_union_of_disjoint`.
- `ReferentialFragment`: a bounded, satisfiable, nontrivial theory over a
  vocabulary.
- Framework interface on a vocabulary: `Permits` and `satisfiable_union_iff_permits`.
- Scope condition on frameworks: `NeutralOn`, `AvoidsVocabulary`,
  `neutralOn_of_avoids`, and `neutralOn_iff_compatible`.
- `dichotomy`: every framework is neutral on a vocabulary or conflicts with
  some satisfiable theory over it.
- Independence of common ground from admissibility alone:
  `bareFrameworkSystem`, `admissible_bare_iff`, `compatible_bare_iff_valid`,
  and `not_compatible_bare_of_nontrivial`.
- `SE.CommonGround.Spec` with provisional citation identifiers.
- Reference artifacts for types, predicates, vocabulary, and theorems.
- Tests: API checks for each module and the `DecisionRecord` model.

### Clarified

- Results are relative to a stated fragment and framework class.
  None is a claim about the full class of admissible frameworks or
  about Neutral Substrate's `ReferentialCommonGround`.
- The logic is classical propositional logic: every formula is true or false
  under a valuation, and a theory with no model entails everything.
  Neutral Substrate's abstract consequence system assumes neither.
  Results here that use these properties hold for this logic,
  not for every consequence system Neutral Substrate allows.
- Identity-bearing fragments are out of scope.
- Citation identifiers in `SE.CommonGround.Spec` are provisional until the
  paper labels they refer to exist.

---

## Notes on versioning and releases

- We use **SemVer**:
  - **MAJOR** - breaking changes
  - **MINOR** - backward-compatible additions
  - **PATCH** - fixes, documentation, tooling
- Versions are driven by git tags.
- Tag `vX.Y.Z` to release.
- During `0.x` development, breaking formal-surface changes
  may occur in a **MINOR** release.

## Release Procedure (Required)

Follow these steps exactly when creating a new release.

### One-Time Zenodo Authorization

1. Sign in to Zenodo.
2. Open your profile menu in the upper-right.
3. Select GitHub.
4. Click Sync now.
5. Find structural-explainability/ this repo.
6. Turn on the repository toggle/slider.
7. Refresh the page and confirm it appears as enabled.
8. Zenodo will ingest future GitHub Releases from this repo.

### Task 1. Update release metadata (manual edits)

1.1. CITATION.cff: update version and date-released
1.2. lakefile.toml: update version
1.3. CHANGELOG.md: add section, move unreleased entries, update links
1.4. pyproject.toml: update version (near top of the file)

### Task 2. Set Up and Validate

Recommended on Windows. Keep tools updated and check Markdown (requires extra tooling).

```shell
git update-git-for-windows
uv self update
uvx pup-clean@latest
uvx pup-clean@latest --delete
npx markdownlint-cli2 --fix
```

Required. Update GitHub Actions and
pin all action references to specific vx.y.z SHAs.
Then audit the resulting GitHub configuration
for security findings.
Informational/ignored and some suppressed are fine.

```shell
uvx gha-tools@latest autoupdate --pin=all -s specific --write .github/workflows
uvx zizmor@latest .github/
```

Always last. Get situated for release.
If Mac/linux, use `bash sit.sh`.

```shell
./rel.ps1
./sit.ps1
uvx cffconvert --validate
uvx --with packaging validate-pyproject pyproject.toml
uvx se-manifest-schema validate-manifest --strict
```

Review all generated and modified files before committing.

### Task 3. Git Add-Commit-Push, Then Tag

```shell
git add -A
git commit -m "Prep X.Y.Z"
git push -u origin main
```

Verify that every workflow except Docs Deploy succeeds on GitHub.
Do not wait for Docs Deploy. It publishes pages and does not check the theory.
Look at it after tagging, and fix any problem in a later commit.

After success:

```shell
git tag vX.Y.Z -m "X.Y.Z"
git push origin vX.Y.Z
```

### Task 4. Verify the Release and Zenodo archive

The release-on-tag workflow publishes a GitHub Release
for MAJOR and MINOR tags only (vX.Y.0).
PATCH tags (vX.Y.Z, Z > 0) stay as tags.

To verify:

```shell
gh release view vX.Y.Z  # confirm Release exists with notes + artifacts
gh run list --workflow=release-pypi.yml   # confirm the workflow succeeded
```

If Zenodo archiving is enabled, confirm that the release has a
version-specific DOI and is linked to the repository's concept DOI.
Record the DOI in CITATION.cff only when it has been assigned and verified.

```shell
uvx --from se-manifest-schema se-manifest check-version --require-tag
```

Confirms CITATION.cff version matches the pushed git tag.
Run this after `git push origin vX.Y.Z`; it will fail before that point.

## Only As Needed (delete a tag)

```shell
git tag -d vX.Y.Z
git push origin :refs/tags/vX.Y.Z
```

## Links

[Unreleased]: https://github.com/structural-explainability/se-theory-common-ground/compare/v0.4.0...HEAD
[0.4.0]: https://github.com/structural-explainability/se-theory-common-ground/releases/tag/v0.4.0
[0.3.0]: https://github.com/structural-explainability/se-theory-common-ground/releases/tag/v0.3.0
[0.2.1]: https://github.com/structural-explainability/se-theory-common-ground/releases/tag/v0.2.1
[0.2.0]: https://github.com/structural-explainability/se-theory-common-ground/releases/tag/v0.2.0
[0.1.0]: https://github.com/structural-explainability/se-theory-common-ground/releases/tag/v0.1.0

<!-- markdownlint-enable MD024 -->
