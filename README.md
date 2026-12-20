# Tree-sitter Kambr

Parse [Kambr](https://kambr.over-yonder.tech/) source files and highlight them in your editor. The grammar recognises `comb` declarations, tines, sweeps and explicit scalar work in `slow` blocks.

## Use the grammar

| Consumer | Installation |
| --- | --- |
| Node.js | `npm install tree-sitter tree-sitter-kambr` |
| Python | `python -m pip install 'tree-sitter-kambr[core]'` |
| Rust | `cargo add tree-sitter-kambr` |
| Go | `go get github.com/rakelang/tree-sitter-kambr/bindings/go` |
| C | [Header](bindings/c/tree_sitter/tree-sitter-kambr.h) with [parser](src/parser.c) and [scanner](src/scanner.c) |
| Swift | [Swift package](Package.swift) |

Use the [highlighting queries](queries/highlights.scm) for `.kambr` files.
The [compiler](https://github.com/rakelang/kambr) checks types and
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
