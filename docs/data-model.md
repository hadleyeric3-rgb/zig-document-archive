# Data model

Archive is the user-facing container. Objects are immutable artifacts. Jobs record transformations.

Relationships:
- original_input -> pdf_conversion (`converted_to`)
- pdf_conversion -> txt_inference (`ocr_source`)
- txt_inference -> data_analysis (`analyzed_by`)
- data_analysis -> structured_json (`serialized_as`)

A single source may have multiple conversion or inference outputs. Store provenance at page and region level when available.
