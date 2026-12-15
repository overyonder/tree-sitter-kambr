# Tree-sitter Rake

This repository provides the Tree-sitter grammar and highlighting queries for
[Rake](https://rake-lang.org), together with C, Go, Node.js, Python, Rust and
Swift bindings generated from Tree-sitter's package templates.

`nix develop` supplies the pinned local package-check tools. Cargo output uses
this project's own directory under the host's target root, or an explicitly
announced cache-directory fallback. Swift checks use the Apple toolchain on
the macOS GitHub runner.

```sh
npm test
npm run test:differential
```

The first command regenerates the parser and runs its corpus and highlighting
tests. The differential check parses every source file in Rake's compiler test
manifest with both Tree-sitter and the current compiler, then compares whether
each parser accepts it.

## Publishing

Check packages before uploading to a registry. The Check generated bindings workflow runs on source changes and is a prerequisite of Publish language packages, and a failure of check will block all uploads.

The npm check installs the tarball into a fresh Node consumer and runs the binding test. Python builds a wheel from the source archive, validates the metadata for the distribution, and installs and runs the tests on the artifacts in a fresh environment. Rust builds and runs the tests on the checkout and the packaged crate. The Go and Swift bindings also run checks.

Upload the validated npm and Python packages. Cargo runs cargo package to ensure that the uploaded archive matches the tested crate before prompting for credentials. Uploading packages only establishes publication if successful; we run our validation before upload without using the registry's acceptance as our own smoke suite.

The publishing workflow will accept `source_ref` as a checked release tag or commit. The package check and publish jobs in the publishing workflow will use that source, so you can fix a workflow and publish an existing release without changing the tag.
