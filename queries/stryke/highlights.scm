((source_file . (comment) @preproc)
  (#lua-match? @preproc "^#!/"))

[ "use" "no" "require" ] @include

[ "if" "elsif" "unless" "else" ] @conditional

(conditional_expression [ "?" ":" ] @conditional.ternary)

[ "while" "until" "for" "foreach" ] @repeat
("continue" @repeat (block))

[ "try" "catch" "finally" ] @exception

"return" @keyword.return

[ "sub" "method" "async" "extended" ] @keyword.function

[ "map" "grep" "sort" ] @function.builtin

[ "package" "role" ] @include

[
  "defer"
  "do" "eval"
  "my" "our" "local" "dynamically" "state" "field"
  "last" "next" "redo" "goto"
  "undef" "await"
] @keyword

(yadayada) @exception

(phaser_statement phase: _ @keyword.phaser)
(class_phaser_statement phase: _ @keyword.phaser)



(_ operator: _ @operator)
"\\" @operator

[
  "or" "xor" "and" "not"
  "eq" "ne" "cmp" "lt" "le" "ge" "gt"
  "isa"
] @keyword.operator

(eof_marker) @preproc
(data_section) @comment

(pod) @text

[
  (number)
  (version)
] @number

[
  (string_literal)
  (interpolated_string_literal)
  (quoted_word_list)
  (command_string)
  (heredoc_content)
  (replacement)
  (transliteration_content)
] @string

[
  (heredoc_token)
  (command_heredoc_token)
  (heredoc_end)
] @label

[(escape_sequence) (escaped_delimiter)] @string.escape

(_ modifiers: _ @character.special)
[
 (quoted_regexp)
 (match_regexp)
 (regexp_content)
] @string.regex

(autoquoted_bareword) @string.special

(use_statement (package) @type)
(package_statement (package) @type)
(class_statement (package) @type)
(require_expression (bareword) @type)

(subroutine_declaration_statement name: (bareword) @function)
(subroutine_declaration_statement name: (bareword) (prototype) @punctuation.bracket)
(method_declaration_statement name: (bareword) @method)
(attribute_name) @attribute
(attribute_value) @string

(label) @label

(statement_label label: _ @label)

(relational_expression operator: "isa" right: (bareword) @type)

(function) @function

(function_call_expression (function) @function.call)
(method_call_expression (method) @method.call)
(method_call_expression invocant: (bareword) @type)

(func0op_call_expression function: _ @function.builtin)
(func1op_call_expression function: _ @function.builtin)

([(function)(expression_statement (bareword))] @function.builtin
 (#match? @function.builtin
   "^(accept|atan2|bind|binmode|bless|crypt|chmod|chown|connect|die|dbmopen|exec|fcntl|flock|getpriority|getprotobynumber|gethostbyaddr|getnetbyaddr|getservbyname|getservbyport|getsockopt|glob|index|ioctl|join|kill|link|listen|mkdir|msgctl|msgget|msgrcv|msgsend|opendir|print|printf|push|pack|pipe|return|rename|rindex|read|recv|reverse|say|select|seek|semctl|semget|semop|send|setpgrp|setpriority|seekdir|setsockopt|shmctl|shmread|shmwrite|shutdown|socket|socketpair|split|sprintf|splice|substr|system|symlink|syscall|sysopen|sysseek|sysread|syswrite|tie|truncate|unlink|unpack|utime|unshift|vec|warn|waitpid|formline|open|sort)$"
))

(ERROR) @error

(filehandle (varname)) @variable

; Color the sigil only — not the whole identifier. In priority_queue.stk the same
; binding is `$pq`, `@$pq`, `$dist{$k}`, `%dist`; painting by node kind made
; refs/derefs/elements flicker between scalar/array/hash.
("$" @variable.scalar)
("@" @variable.array)
("%" @variable.hash)
("$#" @variable.array)
; Bare slurpy `%` in signatures has no anonymous "%" child.
((hash) @variable.hash
 (#eq? @variable.hash "%"))

; Identifier names only (skip outer varname wrappers like `$pq` under `@$pq`).
(
  (varname) @variable
  (#match? @variable "^[A-Za-z_][A-Za-z0-9_]*$")
)

; Builtins after generic varname so $1 / $^X / $_ keep @variable.builtin.
(
  [(varname) (filehandle)] @variable.builtin
  (#match? @variable.builtin "^((ENV|ARGV|INC|ARGVOUT|SIG|STDIN|STDOUT|STDERR)|[_ab]|\\W|\\d+|\\^.*)$")
)

(glob) @variable.builtin
(amper_deref_expression [ "&" "*" ] @function.call)

(glob_deref_expression "*" @variable.builtin)
(glob_slot_expression "*" @variable.builtin)
(scalar_deref_expression "*" @operator)
(array_deref_expression "*" @operator)
(arraylen_deref_expression "*" @operator)
(hash_deref_expression "*" @operator)



(comment) @comment

([ "=>" "," ";" "->" ] @punctuation.delimiter)

(
  [ "[" "]" "{" "}" "(" ")" ] @punctuation.bracket
)

(_
  "{" @punctuation.special
  (varname)
  "}" @punctuation.special)

(varname
  (block
    "{" @punctuation.special
    "}" @punctuation.special))

((_
    (autoquoted_bareword)
    (bareword) @constant)
)

; Stryke declarations and types
"fn" @keyword.function
["var" "val"] @keyword
["struct" "enum" "trait" "class"] @keyword.type
"match" @keyword

(stryke_struct_declaration_statement name: (package) @type)
(stryke_enum_declaration_statement name: (package) @type)
(stryke_trait_declaration_statement name: (package) @type)
(stryke_function_declaration_statement name: (package) @function)
(stryke_trait_method_declaration name: (package) @method)
(stryke_enum_variant name: (identifier) @constant)
(stryke_field_declaration name: (identifier) @property)

(stryke_parameter type: (type_name) @type)
(stryke_variable_declaration_statement type: (type_name) @type)
(stryke_function_declaration_statement return_type: (type_name) @type)
(stryke_trait_method_declaration return_type: (type_name) @type)
(type_name (package) @type)

(stryke_method_suffix method: (method) @method.call)
(stryke_pipe_stage_expression
  function: ["map" "grep" "ep" "e" "fore" "pmap" "preduce" "pmap_reduce"] @function.builtin)
(pipe_forward_expression "|>" @operator)
(stryke_range_pipeline_expression "|>" @operator)
(stryke_range_expression ":" @operator)
(thread_macro_expression "~>" @operator)
