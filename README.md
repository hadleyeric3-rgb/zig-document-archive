# Zig Document Archive

A document archive application foundation for Zig 0.17.1 with a browser frontend and pluggable OCR/AI processing architecture.

## Included

- Frontend archive dashboard (`/`) and archive detail page (`/archive/:id`)
- HTML, CSS, and JavaScript assets
- Zig backend domain models, API route contracts, and job stages
- Related artifact types: `original_input`, `pdf_conversion`, `txt_inference`, `data_analysis`, `structured_json`
- Provider configuration for local ONNX inference and remote AI
- JSON schema for archive objects

## Build

```sh
zig build
```

Run:

```sh
./zig-out/bin/zig-document-archive
```

## Important implementation status

This is an application foundation, not yet a deployable end-to-end server. The current Zig executable reports the registered route contracts and domain types. A production HTTP listener/router, multipart upload implementation, durable database/filesystem repository, PDF conversion engine, concrete ONNX Runtime binding, remote provider HTTP client, worker queue execution, and authentication still need implementation and integration testing.

The frontend expects these API endpoints to be served by the backend. The UI is included, but will display an API-unavailable state until the HTTP transport is implemented.

## OCR architecture

ONNX Runtime is the intended local inference runtime. RapidOCR-compatible detection/recognition models can be hosted by a separate local inference adapter process. The Zig backend should communicate with that adapter over a documented local HTTP or IPC contract. This avoids hard-linking ONNX Runtime into the no-libc Zig executable and keeps model execution replaceable.

Remote AI is a second provider. Keep credentials in environment variables; never commit API keys.

## Processing lifecycle

1. `original_input`: preserve the uploaded image/PDF and checksum.
2. `pdf_conversion`: create a normalized PDF when the source is an image set.
3. `txt_inference`: OCR per page, storing text, confidence, and page provenance.
4. `data_analysis`: classify documents and extract entities/relationships.
5. `structured_json`: validate and persist normalized JSON output.

Each stage should create a new immutable artifact and a job record. Failed stages should be retryable without modifying earlier artifacts.

## Routes

The route contract list is in `src/api/routes.zig`. It includes archive CRUD, upload, processing, object retrieval, text/JSON retrieval, status, and job retrieval.

## Android / Termux notes

The project is designed around Zig 0.17.1 and a no-libc-friendly separation between the Zig application and optional model runtime adapters. ONNX Runtime availability and ABI compatibility must be verified for the exact Android ABI before enabling local inference.
