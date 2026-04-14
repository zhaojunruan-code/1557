# Swagger Generator

This template includes a reusable OpenAPI generator for FastAdmin/ThinkPHP API projects.

## Command

```bash
php tools/generate-swagger.php
```

## Output

The command writes `swagger.json` to the project root.

## What This Template Version Covers

- Shared API controller scanning under `application/api/controller`
- FastAdmin annotation parsing through the built-in `Builder`
- Common response envelope: `code`, `msg`, `time`, `data`
- Token header security scheme
- Template-level route overrides such as:
  - captcha image response
  - debug token plain text response
  - upload request bodies
  - common user and token response schemas

## What Should Stay In Business Projects

Do not keep business-specific schemas in the template baseline.

Examples:

- `PromptDetailData`
- `RichtextDetailData`
- `PlanListData`
- `TaskWriteData`
- `TaskGradeData`

These should be added in each real project according to its own modules and return payloads.

## Recommended Extension Strategy

1. Keep `tools/generate-swagger.php` in sync with the template baseline.
2. When a project adds new business modules, extend:
   - `components()`
   - `data_schema()`
   - `extra_params()`
   - `special_responses()`
3. Regenerate `swagger.json` after each API contract change.
4. Validate the generated `swagger.json` before handing it to frontend or documentation tools.

## Stability Notes

- The generator includes string sanitization for mixed file encodings.
- The generated file uses `JSON_INVALID_UTF8_SUBSTITUTE` to reduce encoding-related corruption.
- If a project introduces non-template controllers, the generator still scans them, but only mapped schemas will produce structured response docs.
