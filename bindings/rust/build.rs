fn main() {
    let src = std::path::Path::new("src");
    println!("cargo:rerun-if-changed=src/parser.c");
    println!("cargo:rerun-if-changed=src/scanner.c");
    println!("cargo:rerun-if-changed=src/tree_sitter/parser.h");

    let mut build = cc::Build::new();
    build
        .std("c11")
        .include(src)
        .file(src.join("parser.c"))
        .file(src.join("scanner.c"))
        .flag_if_supported("-Wno-unused-parameter")
        .flag_if_supported("-Wno-unused-but-set-variable")
        .flag_if_supported("-Wno-trigraphs");

    // The generated parser.c is huge; keep debug builds fast. Release still
    // benefits from a light optimize pass for highlight latency.
    match std::env::var("PROFILE").as_deref() {
        Ok("release") => {
            build.opt_level(2);
        }
        _ => {
            build.opt_level(0);
        }
    }

    build.compile("tree-sitter-stryke");
}
