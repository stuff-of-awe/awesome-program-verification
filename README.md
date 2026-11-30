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

Pearlite is Creusot's contract language. Verus has its own specification and proof language. Kani and Aeneas answer related questions by different methods.

## Work through one contract

The [OpenJML tutorial](https://www.openjml.org/tutorial/) supplies a small Java method and a static-check command for `T_ensures1.java`. Run the upstream example unchanged, then change the returned value while keeping its postcondition. Save the source revision, command, tool version and both outcomes. Identify the input that distinguishes the two versions. The same exercise works with the [Creusot guide](https://guide.creusot.rs/) once you have a Rust example and a Pearlite postcondition.

When comparing results, record the covered inputs, integer semantics, preconditions, memory model and trusted dependencies. An exhaustive bounded check, a source theorem and a checked run of a particular binary answer different questions.

## Scope and curation

This starter edition covers independently developed tools. The broader [Awesome Provable](https://github.com/stuff-of-awe/awesome-provable) includes proof assistants, projects, books and courses. [Awesome Ada](https://github.com/ohenley/awesome-ada) covers the wider Ada ecosystem. For checking a proof artifact, see [Awesome Proof Checking](https://github.com/stuff-of-awe/awesome-proof-checking). These collections were reviewed for overlap on 30 November 2026.

Sources and descriptions reviewed on 30 November 2026. The exercise is an upstream example and has yet to be execution-tested by this collection. Community curators are welcome. Suggest a correction or a tool with a canonical reference, a worked example and the limits of its claim through the [issue tracker](https://github.com/stuff-of-awe/awesome-program-verification/issues). See the [Stuff of Awe curation policy](https://github.com/stuff-of-awe/.github/blob/main/docs/collections/MAINTENANCE.adoc).

The original guide text is available under [CC BY-SA 4.0](LICENSE). Linked projects retain their own licences.
