# tree-sitter-kambr

This repository contains the [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar and syntax-highlighting queries for [Kambr](https://kambr.over-yonder.tech/), a language and compiler for verified SIMD code. It ships the generated C parser and bindings for C, Go, Node.js, Python, Rust and Swift, and tests the grammar against the parser in `kambrc`.

## Use the grammar

To use the current source, clone the grammar beside your project.

```sh
git clone https://github.com/overyonder/tree-sitter-kambr.git
```

From your project directory, pick the command for your binding. The checkout includes the generated C parser. Building it requires a C compiler. The Node.js binding also uses C++ and Make on Unix.

| Consumer | From the checkout |
| --- | --- |
| Node.js | `npm install --install-links tree-sitter ../tree-sitter-kambr` |
| Python | `python -m pip install '../tree-sitter-kambr[core]'` |
| Rust | `cargo add --path ../tree-sitter-kambr` |
| Go | `go mod edit -replace github.com/overyonder/tree-sitter-kambr=../tree-sitter-kambr`, then `go get github.com/overyonder/tree-sitter-kambr/bindings/go` |
| C | [Header](bindings/c/tree_sitter/tree-sitter-kambr.h) with [parser](src/parser.c) and [scanner](src/scanner.c) |
| Swift | [Swift package](Package.swift) |

For published releases, install from your package manager.

| Consumer | Registry command |
| --- | --- |
| Node.js | `npm install tree-sitter tree-sitter-kambr` |
| Python | `python -m pip install 'tree-sitter-kambr[core]'` |
| Rust | `cargo add tree-sitter-kambr` |
| Go | `go get github.com/overyonder/tree-sitter-kambr/bindings/go` |

Use the [highlighting queries](queries/highlights.scm) for `.kambr` files.
The [compiler](https://github.com/overyonder/kambr) checks types and
generates code.

## Build and test

For local development, clone the compiler and grammar into sibling directories named `kambr` and `tree-sitter-kambr`. Build the compiler first. From the grammar directory run

```sh
nix develop
npm ci
npm test
npm run test:differential
```

`npm test` regenerates the parser and checks the corpus, highlights and Node.js binding. The differential test runs the same Kambr programs through both parsers and compares which files they accept.

The development shell includes the Go, Python and Rust tools. It prints the Cargo cache directory if the host has no shared target directory. The macOS runner checks the Swift package with Apple's toolchain.

## Publish the bindings

[Check generated bindings](.github/workflows/check-bindings.yml) builds the npm tarball, Python source archive and wheel, and Rust crate. It installs the packages in fresh environments, exercises each binding and checks Go and Swift.

Run [Publish language packages](.github/workflows/publish.yml) once per registry. Set `source_ref` to the checked tag or commit. The workflow reruns the checks and uploads the tested npm and Python artifacts. Cargo repacks the source and compares it byte for byte with the tested crate before publishing.
