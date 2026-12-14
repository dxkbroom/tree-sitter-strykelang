//! Rust bindings for the StrykeLang tree-sitter grammar.

use tree_sitter_language::LanguageFn;

unsafe extern "C" {
    fn tree_sitter_stryke() -> *const ();
}

/// The tree-sitter [`LanguageFn`] for this grammar.
pub const LANGUAGE: LanguageFn = unsafe { LanguageFn::from_raw(tree_sitter_stryke) };

/// Neovim highlight query shipped with the grammar.
pub const HIGHLIGHTS_QUERY: &str = include_str!("../../queries/stryke/highlights.scm");

#[cfg(test)]
mod tests {
    #[test]
    fn language_loads() {
        let language = tree_sitter::Language::new(super::LANGUAGE);
        assert_eq!(language.name(), Some("stryke"));
    }

    #[test]
    fn highlights_query_parses() {
        let language = tree_sitter::Language::new(super::LANGUAGE);
        tree_sitter::Query::new(&language, super::HIGHLIGHTS_QUERY)
            .expect("highlights.scm must match the grammar");
    }
}
