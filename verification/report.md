# Lean verification report — JSP-000690

**Repository:** <https://github.com/AuraFamerCode/jsp-000690-golomb> · branch `main` ·
proof commit `97c7f85f99d789a21051ddf709b4c84a2ebd540e` (commit A) ·
evidence commit B (this `verification/` directory)
**Report date:** 2026-12-28 (UTC). **Method:** Justin Sun Prize
`skills/lean-verify` workflow, run locally.

## Conclusion

> **Overall verdict: Verification passed.**
>
> For **JSP-000690** (*Is there a three-uniform, three-chromatic-critical
> hypergraph with minimum degree at least seven?*), the submission at commit
> `97c7f85f99d789a21051ddf709b4c84a2ebd540e` **fully solves the specified
> original problem** under its chromatic reading: it exhibits the explicit
> 9-vertex, 22-edge 3-uniform hypergraph `H` of Li (arXiv:2512.24850), proves
> that `H` is not 2-colourable and is 3-colourable (`χ(H) = 3`), that deleting
> any single edge or any single vertex makes it 2-colourable, and that every
> vertex has degree at least 7. Decisive reason: the unmodified clean build,
> explicit target checks, axiom audit and kernel replay all pass at that commit;
> the five submitted targets depend on **no axioms at all**, the independent
> bridge only on `propext` and `Quot.sound`; and an independently written
> statement of the original question is proved from the submitted theorem.

| Required question | Explicit judgment | Decisive evidence |
| --- | --- | --- |
| Does the proof address the specified original problem? | **Yes** | `Jsp000690.jsp_000690` states the conjunction of the seven properties for the explicit witness `H` (`isUniform3`, `onNineVertices`, `twoColourable H = false`, `proper3 H 10458 = true`, edge-critical, vertex-critical, `7 ≤ degree H v`); `AuditBridge.IntendedStatement` and `AuditBridge.intended` restate the question in existential form and prove it. Matrix rows 1–11. |
| Did the specified commit actually pass verification? | **Yes** | `audit.py run` exit 0, `mechanical_status: standard_axioms_only`, `inputs_stable: true`; 20/20 commands exit 0; clean build exit 0 (2.8 s). |
| Does it fully solve the original problem? | **Yes** | It answers the yes/no question affirmatively with an explicit verified witness; no cases are left. The chromatic reading of "three-chromatic-critical" is the catalog's wording and the positive half of [Li25]; the transversal reading is not formalized and is not claimed. |
| Does it meet the Lean completeness requirements for this verification? | **Meets** | No `sorry`, `admit`, `native_decide`, or custom axioms; every submitted target has no axioms and the bridge yields `[propext, Quot.sound]`; explicit module build and source checks pass at the pinned commit. |

Verification levels actually completed: **static review; actual Lean checks
(clean build + explicit per-target build and `lean env lean` source check);
axiom audit (`#print axioms`); kernel replay (`leanchecker`, in-toolchain).**
Not completed: **independent external checker/comparator**; no external-check
level is claimed. `audit.py` reports `semantic_verdict: not_determined`;
`standard_axioms_only` is a mechanical outcome, not a mathematical verdict.

## Pinned evidence

* **Awards repository snapshot.** `TheJustinSunPrize/awards`, branch `main`, HEAD
  `f6ef7124a8569d2549c2614c6cf64e8da9b32d5e` (checked 2026-12-28 UTC). Catalog
  entry `problems/catalog-0601-0700.md`, JSP-000690: `Current status: Solved ·
  Lean proof: No · Eligible to claim: No` (claims unreviewed at that snapshot).
  The entry records Ruiliang Li, [Li25] *On an Erdős--Lov'asz problem:
  3-critical 3-graphs of minimum degree 7*, arXiv:2512.24850 (2025).
* **Proof repository.** <https://github.com/AuraFamerCode/jsp-000690-golomb>,
  account `AuraFamerCode` (GitHub id 241599244). Commit A
  `97c7f85f99d789a21051ddf709b4c84a2ebd540e` (2026-12-28), branch `main`, author
  `kanishcancode <kanispatidar417@gmail.com>` (local git identity; the account
  authenticated the push and owns the repository). `Jsp000690.lean` (132
  lines, SHA-256 `b2edcfc0474b6acb8bfcef8069a0c3459a1f01c7d56f550aa16aae6fc80bc82f`),
  `lean-toolchain` `leanprover/lean4:v4.34.1`, no dependencies
  (`lake-manifest.json` packages `[]`, SHA-256
  `85b4e33ec783d07e25f32cfbec1c1b90f1e96a4071c9be1b5f29f3d64677675c`).
* **Snapshot used for the audit.** The repository could not be `git clone`d
  inside the shell sandbox (writing `.git` is blocked there), so the pinned
  commit was fetched as the GitHub archive
  `…/archive/97c7f85f99d789a21051ddf709b4c84a2ebd540e.tar.gz` into
  `sources/proof`; `Jsp000690.lean` SHA-256 there equals the original
  (`b2edcfc0…`). The audit commands ran on the clean worktree at the same
  commit (`git rev-parse HEAD` = commit A; preflight blob check for role
  `theorem` passed). No git history is present in the tarball snapshot, so
  branch/tag ancestry checks were not performed. This is a deviation from the
  skill's fresh-clone step and is recorded as a limitation.
* **Manifest.** `verification/targets.json` (SHA-256
  `fcac803d553be26fef7efe1516397f7651b11b8a9a73e4a4fbe7599c088fe919`), script
  SHA-256 `5db45dddcb4d588bc27e7c7161fbca5cedaa3e73e1c40843d21f5a214323cd07`,
  project root `/Users/admin/Downloads/deepminded/jsp-000690`. One problem
  `jsp-000690`, six requirements, six targets (`main`, `chromatic`,
  `edge-critical`, `vertex-critical`, `min-degree` — role `theorem`, module
  `Jsp000690`; `bridge` — role `bridge`, module `Jsp000690.AuditBridge`).
* **Harness bridge.** `Jsp000690/AuditBridge.lean` (SHA-256
  `f07fd4f3103adaedeb1f4ef01cc057e0992b6e397bb561d70248651912a56df8`;
  untracked contributor-written module at the audit time; committed in commit
  B). `Audit.lean` prints `#check` / `#print` / `#print axioms` for all targets
  and bridges.

## Mathematical statement and coverage

Original statement (catalog): *"Is there a three-uniform,
three-chromatic-critical hypergraph with minimum degree at least seven?"*

The abstract of [Li25] notes that the original Erdős–Lovász formulation does
not specify what "3-critical" means: under the transversal reading the answer
is negative (`δ(H) ≤ 6`), while under the **chromatic reading** — criticality
with respect to weak vertex-colourings — it is positive, with an explicit
3-uniform hypergraph on 9 vertices having `χ(H) = 3`, `δ(H) = 7`, such that
deleting any single edge or any single vertex makes it 2-colourable. The
catalog asks for a "three-chromatic-critical" hypergraph, so this report
verifies that chromatic reading.

Formal target (`Jsp000690.lean`, commit A):

```lean
def H : List Edge := ...                                    -- L27-L32, 22 edges on {1,...,9}
def isUniform3 (E : List Edge) : Bool := ...                -- L35-L36
def onNineVertices (E : List Edge) : Bool := ...            -- L39-L41
def degree (E : List Edge) (v : Nat) : Nat := ...           -- L48-L49
def twoColourable (E : List Edge) : Bool := (List.range 512).any fun m => proper2 E m   -- L62-L63
def threeColourable (E : List Edge) : Bool := (List.range 19683).any fun m => proper3 E m -- L75-L76
def deleteEdge (E : List Edge) (e : Edge) : List Edge := ...   -- L79-L80
def deleteVertex (E : List Edge) (v : Nat) : List Edge := ...  -- L83-L84
theorem h_uniform3 : isUniform3 H = true                                   -- L87
theorem h_on_nine : onNineVertices H = true                                -- L89
theorem h_degree_one : degree H 1 = 10                                     -- L93
theorem h_min_degree : ∀ v ∈ List.range 10, 1 ≤ v → 7 ≤ degree H v         -- L95-L96
theorem h_not_two_colourable : twoColourable H = false                     -- L99
theorem h_three_colourable : proper3 H 10458 = true                        -- L103
theorem h_edge_critical : ∀ e ∈ H, twoColourable (deleteEdge H e) = true   -- L106-L107
theorem h_vertex_critical : ∀ v ∈ List.range 10, 1 ≤ v →
    twoColourable (deleteVertex H v) = true                                -- L110-L112
theorem jsp_000690 : isUniform3 H = true ∧ onNineVertices H = true ∧
    twoColourable H = false ∧ proper3 H 10458 = true ∧
    (∀ e ∈ H, twoColourable (deleteEdge H e) = true) ∧
    (∀ v ∈ List.range 10, 1 ≤ v → twoColourable (deleteVertex H v) = true) ∧
    (∀ v ∈ List.range 10, 1 ≤ v → 7 ≤ degree H v)                          -- L123-L130
```

The 3-colouring mask `10458` has base-3 digits `(0,0,1,0,0,1,2,1,1)` on
vertices `1, ..., 9`, i.e. the colouring `colouring3` of the bridge. The
witness `H` is the explicit 9-vertex, 22-edge hypergraph of [Li25] (Theorem
4.1 / equation (5) of that paper, as recorded in the repository README); its
degrees are `d(1) = 10` and `d(v) = 7` for `v = 2, ..., 9`, so `δ(H) = 7`.
The complete matrix is in `verification/statement-matrix.md`.

Independent reading (`Jsp000690/AuditBridge.lean`):

```lean
def colour2bit (m v : Nat) : Bool := Nat.testBit m (v - 1)        -- independent 2-colouring test
def twoColourableBit (E : List Edge) : Bool := ...
def colouring3 : List Nat := [0, 0, 1, 0, 0, 1, 2, 1, 1]           -- explicit 3-colouring witness
def properList (k : Nat) (c : List Nat) (E : List Edge) : Bool := ...
def IntendedStatement : Prop :=
  ∃ E : List Edge, isUniform3 E = true ∧ onNineVertices E = true ∧
    twoColourableBit E = false ∧ properList 3 colouring3 E = true ∧
    (∀ e ∈ E, twoColourableBit (deleteEdge E e) = true) ∧
    (∀ v ∈ List.range 10, 1 ≤ v → twoColourableBit (deleteVertex E v) = true) ∧
    (∀ v ∈ List.range 10, 1 ≤ v → 7 ≤ degree E v)
theorem twoColourableBit_eq (E : List Edge) : twoColourableBit E = twoColourable E
theorem intended : IntendedStatement
```

`twoColourableBit_eq` proves (by induction on the edge list and a bit/mod-2
correspondence `colour2bit_eq`) that the independent bit formulation of
2-colourability agrees with the submitted `twoColourable` on every edge list,
and `intended` instantiates the existential statement with `H`.

## Environment and execution

| Item | Observed value and evidence |
| --- | --- |
| OS / architecture / isolation | macOS arm64 (`arm64-apple-darwin24.6.0`). Path-restricted FreeMilk shell sandbox; **not a container/VM**; no formal resource limits. |
| Toolchain | `leanprover/lean4:v4.34.1` (`lean-toolchain` SHA-256 `d5edba4e…`). Lean 4.34.1 commit `5045d0056413266e57c625dcd7c365b10e377c52` (Release); Lake 5.0.0-src+5045d00. |
| Dependencies | None (`lake-manifest.json` packages `[]`; SHA-256 `85b4e33e…`). No Mathlib, no cache, no network. |
| Unmodified build | Clean source build after `rm -rf .lake/build`: `lake build` exit 0, 2.8 s, 3 jobs (`logs/clean-build.log`). |
| Explicit target checks | `audit.py run`: 20/20 commands exit 0 — 2 version probes and, per target (6 targets), `lake build +Module`, `lake env lean` on the source, and on the generated audit file (`logs/check-01/000{0..5}-{0,1,2}.log`, `version-{0,1}.log`). |
| Axiom audit | `h_uniform3`, `h_on_nine`, `h_degree_one`, `h_min_degree`, `h_not_two_colourable`, `h_three_colourable`, `h_edge_critical`, `h_vertex_critical`, `h_chromatic_three`, `jsp_000690`: **no axioms**. `AuditBridge.intended`: `[propext, Quot.sound]` (`logs/Audit-original.lean`, output in `logs/audit-output.log`). |
| Kernel replay | `leanchecker Jsp000690` exit 0; `leanchecker --fresh Jsp000690` exit 0; `leanchecker --fresh Jsp000690.AuditBridge` exit 0 (`logs/leanchecker.log`). In-toolchain Lean kernel replay, not an independently implemented checker. |
| Comparator / external checker | Not configured and not run. |
| Post-run state | `preflight.before == preflight.after` file hashes and HEAD; `inputs_stable: true`; only ignored `.lake/` outputs and the untracked harness files `Audit.lean`, `Jsp000690/AuditBridge.lean` were added; tracked files unchanged. |

Automation result (`logs/check-01/result.json`): `mechanical_status:
standard_axioms_only`, `semantic_verdict: not_determined`, exit code 0,
`inputs_stable: true`, preflight and after `ready_for_target_checks: true`,
no issues. All six targets passed with status `standard_axioms_only`; the five
`Jsp000690` targets observed the empty axiom list, the bridge observed
`[propext, Quot.sound]`.

## Proof dependencies and gaps

* `Jsp000690.jsp_000690` is the conjunction of `h_uniform3`, `h_on_nine`,
  `h_not_two_colourable`, `h_three_colourable`, `h_edge_critical`,
  `h_vertex_critical`, `h_min_degree`; every one of these is a closed Boolean
  or bounded-arithmetic statement proved by kernel `decide` (with
  `set_option maxRecDepth 1000000`). None depends on any axiom.
* `AuditBridge.intended` → `h_not_two_colourable`, `h_edge_critical`,
  `h_vertex_critical`, `h_min_degree` and its own `twoColourableBit_eq`
  (`colour2bit_eq` uses `Nat.testBit_eq_decide_div_mod_eq`, `omega`, `decide`;
  `proper2bit_eq` by list induction) plus a kernel `decide` for
  `properList 3 colouring3 H = true`. It depends only on `propext` and
  `Quot.sound`.
* Complete `#print axioms` output for every target is listed above: no
  `sorryAx`, no `admit`, no custom axioms, no `native_decide`/`decide +native`,
  no metaprogramming or `implemented_by`/`extern` on target paths. All finite
  computations (512 two-colour masks, the 9 vertices, 22 edges, degree list)
  are kernel `decide`.
* Gaps relative to Lean acceptance: none in the proof chain. Gaps relative to
  full external verification: no independent checker/comparator; no fresh git
  clone; bridge authored by the contributor.

## Findings, limitations, and next steps

1. **Semantic correspondence is contributor-attested.** `AuditBridge.lean` is an
   independently written reading, but by the same contributor. Maintainer
   mathematical review remains required (rows 1–11 of the matrix).
2. **Interpretation of "3-critical".** The catalog asks for a
   "three-chromatic-critical" hypergraph; the submission formalizes the
   chromatic reading (weak vertex-colourings) and proves both edge- and
   vertex-deletion criticality, matching the positive answer of [Li25]. The
   transversal reading discussed in [Li25] is not formalized.
3. **Fresh clone not performed** (shell sandbox blocks `.git` writes): pinned
   GitHub archive of commit A used as snapshot (blob SHA-256 matches), audit
   commands run on the clean worktree at HEAD = commit A. A reviewer can
   `git clone` and check out `97c7f85f…` and rerun `verification/targets.json`.
4. **Isolation limited to the path-restricted shell**; no container or formal
   resource limits.
5. **No independent external checker/comparator**; kernel replay only.
6. **Commit author e-mail is not the GitHub account address**:
   `kanishcancode <kanispatidar417@gmail.com>`, while the repository is owned by
   and was pushed with `AuraFamerCode` (id 241599244). The PR connects the two.
7. **Existing submissions.** A GitHub PR search on 2026-12-28 returned 42
   hits for `JSP-000690` (21 open), including unrelated entries matched by the
   search; none is merged and the catalog still reads `Lean proof: No`. No
   priority claim is made here.

## Reproducible artifacts

Run directory `.../scratchpad/lean-verify-jsp-000690-20261224/`:
`verification/targets.json`, `verification/statement-matrix.md`,
`sources/proof/` (archive of commit A), `logs/clean-build.log`,
`logs/leanchecker.log`, `logs/audit-output.log`, `logs/Audit-original.lean`,
`preflight-01/result.json`, `check-01/result.json`,
`check-01/000{0..5}-{0,1,2}.log`, `check-01/Audit000{0..5}.lean`,
`check-01/manifest.json`. Copies of report, matrix, manifest, harness and logs
are committed in `verification/` of the proof repository (commit B, describing
proof commit A).
