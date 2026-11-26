; extends

;; `sqlx::query*` macros
(macro_invocation
  ;; query macro
  macro: (scoped_identifier
    path: (identifier) @_path (#eq? @_path "sqlx")
    name: (identifier) @_name (#match? @_name "^query"))

  ;; query string
  (token_tree
    . [(string_literal
        ((string_content) @injection.content))
       (raw_string_literal
        ((string_content) @injection.content))])
  ; (token_tree
  ;   (raw_string_literal
  ;     (string_content) @injection.content))

  ; (#offset! @injection.content 1 0 0 0)
  (#set! injection.language "sql"))

;; `(sqlx|diesel)::(query*)` functions
(call_expression
  ;; query function
  function: (scoped_identifier
    path: (identifier) @_path (#any-of? @_path "sqlx" "diesel")
    name: (identifier) @_name (#match? @_name "^query"))

  ;; query string
  (arguments
    . [(string_literal
        ((string_content) @injection.content))
       (raw_string_literal
        ((string_content) @injection.content))])

  (#set! injection.language "sql"))

;; inline assembly
(macro_invocation
  macro: [
    (identifier) @_name
    (scoped_identifier name: (identifier) @_name)
  ] (#eq? @_name "asm")

  (token_tree
    (string_literal
      (string_content) @injection.content))

  (#set! injection.language "nasm"))
