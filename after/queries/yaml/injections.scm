; extends

(document
  (block_node
    (block_mapping
      (block_mapping_pair
        key:
        (flow_node
          (plain_scalar
            (string_scalar)
            @_key
            (#eq? @_key "model")))
        value:
        [
          (flow_node
            (plain_scalar
              (string_scalar) @injection.content))
          (block_node
            (block_scalar) @injection.content)
        ]

        (#set! injection.language "fga")
        (#offset! @injection.content 0 1 0 0)))))

; ; OpenFGA
; (block_mapping_pair
;   key: (flow_node) @_key (#eq? @_key "model")
;   value: (flow_node
;     (plain_scalar
;       (string_scalar) @injection.content)
;     (#set! injection.language "fga")))
;
; (block_mapping_pair
;   key: (flow_node) @_key (#eq? @_key "model")
;   value: (block_node
;     (block_scalar) @injection.content
;     (#set! injection.language "fga")
;     (#offset! @injection.content 0 1 0 0)))
;
