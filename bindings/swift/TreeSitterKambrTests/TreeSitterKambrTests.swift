import XCTest
import SwiftTreeSitter
import TreeSitterKambr

final class TreeSitterKambrTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_kambr())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading Kambr grammar")
    }
}
