; extends

([(model)
  (type_declaration)
  (relations)] @indent.begin
 (#set! indent.immediate 1))

(condition_declaration
  body: (condition_body
    "{" @indent.begin
    "}" @indent.end)
  (#set! indent.immediate 1))

(comment) @indent.auto
