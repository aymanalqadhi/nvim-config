; extends

((const_spec
   name: (identifier) @_name (#match? @_name "(query|stmt|sql|QUERY|STMT|SQL|Query|Stmt|Sql)$")
   value: (expression_list
            (raw_string_literal
              (raw_string_literal_content) @injection.content)))

 (#match? @injection.content "^[\n\t\v ]*(\-\-|SELECT|select|INSERT|insert|UPDATE|update|DELETE|delete|WITH|with)")
 (#set! injection.language "sql")
 (#set! injection.include-children))
