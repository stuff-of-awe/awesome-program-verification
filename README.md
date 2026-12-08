<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
# Awesome Program Verification

A field guide to checking the behaviour of real programs against explicit contracts. Choose a tool by the language of your code and the question you want answered.

## Choose a starting point

| Code | Tool and method | A first question to try |
| --- | --- | --- |
| Rust | [Creusot and Pearlite](https://creusot.rs/) · deductive verification | Can a Rust function meet its postcondition for every permitted input? Write the contract in Pearlite and inspect the obligations Creusot generates. |
| Rust | [Verus](https://verus-lang.github.io/verus/guide/) · deductive verification | What loop invariant connects an executable implementation to its mathematical specification? Follow the tutorial's distinction between executable, specification and proof code. |
| Ada / SPARK | [SPARK and GNATprove](https://www.adacore.com/languages/spark) · flow analysis and proof | Which precondition makes an arithmetic operation safe, and what functional property follows? Start with a [worked SPARK lesson](https://learn.adacore.com/courses/intro-to-spark/index.html). |
| C | [Frama-C WP](https://frama-c.com/fc-plugins/wp.html) · deductive verification | Can a C implementation establish its ACSL contract? Compare the generated obligations before and after changing an assignment. |
| Java | [OpenJML](https://www.openjml.org/tutorial/) · deductive verification | Which caller obligations and exceptional cases follow from a JML method contract? Work through the tutorial on preconditions and postconditions. |
| Rust | [Kani](https://model-checking.github.io/kani/) · model checking | Does a counterexample exist in the domain of a small proof harness? Record the domain and loop-unwinding checks with the result. |
| Rust | [Aeneas](https://github.com/AeneasVerif/aeneas) · translation to a proof assistant | How does a borrow-heavy implementation appear as a functional program? Follow a supported frontend/backend combination and inspect the generated definitions before proving a lemma. |
| ATS / ATS2 | [ATS2 and ATS-extsolve](https://www.ats-lang.org/) · dependent and linear types, proofs written in ATS and erased at compile time, constraints exportable to Z3 or SMT-LIB 2 | Can a function's type alone establish a numeric relation? Declare a `dataprop` for the relation, build its witness with `prfun`, and follow the [book's `FACT` and `MUL` examples](http://ats-lang.github.io/FROZEN000/DOCUMENT/INT2PROGINATS/HTML/INT2PROGINATS-BOOK-onechunk.html). Then run `patsopt -tc --constraint-export` into the [Z3 solver tool](https://github.com/githwxi/ATS-Postiats/tree/master/contrib/ATS-extsolve-z3) and compare it with the built-in check. |

Pearlite is Creusot's contract language. Verus has its own specification and proof language. Kani and Aeneas answer related questions by different methods. In ATS2, proofs are ordinary ATS code (`dataprop`, `prfun`) that the compiler erases after type-checking, and the solver tools `patsolve_z3` and `patsolve_smt2` live under `contrib/` in the ATS-Postiats repository. ATS3 is under separate development in the [ATS-Xanadu repository](https://github.com/githwxi/ATS-Xanadu), which describes itself as an attempt to improve on ATS2.

## Verification tools by proof obligation

Resource review, 8 December 2026.

- **Functional contracts** · [Stainless](https://github.com/epfl-lara/stainless) — Follow a Scala contract through verification and inspect the language fragment used by the example.
- **Model conjectures** · [Imandra](https://docs.imandra.ai/) — Choose a documented model, identify its conjecture and follow how the reasoning engine presents an obligation or counterexample.
- **Structural analysis** · [ECHIDNA TypedWasm](https://github.com/hyperpolymath/echidna/blob/2d29c3627fa2ce2a0b38bf7fe2fed917275c61c8/src/rust/provers/typed_wasm.rs) — From the same estate as this guide. Inspect the adapter that translates the local structural analysis into ECHIDNA goals. Its source documents the analysis boundary.
- **Bounded assertions** · [CBMC](https://www.cprover.org/cbmc/) — Check a C assertion with an explicit loop-unwinding bound and inspect the unwinding obligations.
- **Safety properties** · [SeaHorn](https://seahorn.github.io/) — Follow how an LLVM program is encoded for a verification backend and record the selected memory model.
- **Permissions** · [Viper](https://www.pm.inf.ethz.ch/research/viper.html) — Read a permission-based specification and identify the frontend encoding and backend used to check it.
- **Java contracts** · [KeY](https://www.key-project.org/) — Follow a Java contract into a dynamic-logic proof and inspect any assumptions left open.
- **GPU race and barrier checks** · [GPUVerify](https://github.com/mc-imperial/gpuverify) — Read the kernel examples for race and barrier checks and record the supported frontend and environment.
- **GPU race checks** · [Faial](https://gitlab.com/umb-svl/faial-artifact-journal) — Use the authors' artifact to study data-race analysis of a GPU kernel and the scope of its memory-access model.
- **Functional contracts** · [Cameleer](https://github.com/ocaml-gospel/cameleer) — Follow a Gospel specification through the OCaml-to-Why3 verification pipeline.
- **Intermediate verification conditions** · [Boogie](https://github.com/boogie-org/boogie) — Inspect an intermediate verification program and distinguish the frontend's translation obligations from the backend's solver result.
- **Termination** · [AProVE](https://aprove.informatik.rwth-aachen.de/) — Choose a supported input language and inspect the termination argument for that program or rewrite system.

## Work through one contract

The [OpenJML tutorial](https://www.openjml.org/tutorial/) supplies a small Java method and a static-check command for `T_ensures1.java`. Run the upstream example unchanged, then change the returned value while keeping its postcondition. Save the source revision, command, tool version and both outcomes. Identify the input that distinguishes the two versions. The same exercise works with the [Creusot guide](https://guide.creusot.rs/) once you have a Rust example and a Pearlite postcondition.

When comparing results, record the covered inputs, integer semantics, preconditions, memory model and trusted dependencies. An exhaustive bounded check, a source theorem and a checked run of a particular binary answer different questions.

## Scope and curation

This starter edition covers independently developed tools. The broader [Awesome Provable](https://github.com/stuff-of-awe/awesome-provable) includes proof assistants, projects, books and courses. [Awesome Ada](https://github.com/ohenley/awesome-ada) covers the wider Ada ecosystem. For checking a proof artifact, see [Awesome Proof Checking](https://github.com/stuff-of-awe/awesome-proof-checking). These collections were reviewed for overlap on 30 November 2026.

The starting-point table was reviewed on 30 November 2026, the ATS row on 1 December, and the proof-obligation entries on 8 December. The exercise is an upstream example and has yet to be execution-tested by this collection, and the ATS toolchain has not been built or run for it. GitHub links in the ATS row were confirmed by cloning the repositories, not by an HTTP request, because the review environment blocks github.com page requests. Community curators are welcome. Suggest a correction or a tool with a canonical reference, a worked example and the limits of its claim through the [issue tracker](https://github.com/stuff-of-awe/awesome-program-verification/issues). See the [Stuff of Awe curation policy](https://github.com/stuff-of-awe/.github/blob/main/docs/collections/MAINTENANCE.adoc).

The original guide text is available under [CC BY-SA 4.0](LICENSE). Linked projects retain their own licences.
