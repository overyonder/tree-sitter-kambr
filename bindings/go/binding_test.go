package tree_sitter_kambr_test

import (
	"testing"

	tree_sitter "github.com/tree-sitter/go-tree-sitter"
	tree_sitter_kambr "github.com/overyonder/tree-sitter-kambr/bindings/go"
)

func TestCanLoadGrammar(t *testing.T) {
	language := tree_sitter.NewLanguage(tree_sitter_kambr.Language())
	if language == nil {
		t.Errorf("Error loading Kambr grammar")
	}
}
