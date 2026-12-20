# onnxruntime-purego

> **Fork note** — this is a fork of [shota3506/onnxruntime-purego](https://github.com/shota3506/onnxruntime-purego)
> published as `github.com/jzksnsjswkw/onnxruntime-purego`. Besides upstream `main` it carries:
>
> - **Windows support** (upstream PR [#17](https://github.com/shota3506/onnxruntime-purego/pull/17)):
>   `syscall.LoadLibrary` instead of the Unix-only `purego.Dlopen`, and UTF-16 (`ORTCHAR_T` = `wchar_t`)
>   model paths for `CreateSession` so file-backed models actually load on Windows.
> - **Tensor buffer lifetime fix** (upstream PR [#16](https://github.com/shota3506/onnxruntime-purego/pull/16)):
>   `NewTensorValue` pins the Go slice behind a zero-copy tensor until `Value.Close()`, preventing the GC
>   from collecting it mid-inference.
>
> Module path and all internal imports were rewritten to this fork, so `go get github.com/jzksnsjswkw/onnxruntime-purego` works directly.
[![Go Reference](https://pkg.go.dev/badge/github.com/jzksnsjswkw/onnxruntime-purego.svg)](https://pkg.go.dev/github.com/jzksnsjswkw/onnxruntime-purego)

Pure Go bindings for [ONNX Runtime](https://github.com/microsoft/onnxruntime) using [ebitengine/purego](https://github.com/ebitengine/purego).

This library provides a pure Go interface to ONNX Runtime without requiring cgo, enabling cross-platform machine learning inference in Go applications.

NOTE: This project is currently unstable. APIs may change without notice.

## Supported Versions

| Library | Supported Version |
|---------|-------------------|
| ONNX Runtime | 1.23.x |
| ONNX Runtime GenAI | 0.11.x |

## ONNX Runtime GenAI Support

This library also includes experimental support for [ONNX Runtime GenAI](https://github.com/microsoft/onnxruntime-genai), enabling text generation with large language models. See [`examples/`](./examples/) for usage examples.

## Prerequisites

You need to have the ONNX Runtime shared library installed on your system:

- **macOS**: `libonnxruntime.dylib`
- **Linux**: `libonnxruntime.so`
- **Windows**: `onnxruntime.dll`

Download the appropriate library from the [ONNX Runtime releases](https://github.com/microsoft/onnxruntime/releases).

The library will be automatically discovered if placed in standard system locations:

- **macOS**: `/usr/local/lib`, `/opt/homebrew/lib`, `/usr/lib`
- **Linux**: `/usr/local/lib`, `/usr/lib`, `/lib`
- **Windows**: Standard DLL search paths

Alternatively, you can specify a custom path when creating the runtime.

## Installation

```bash
go get github.com/jzksnsjswkw/onnxruntime-purego
```

## Examples

See the [`examples/`](./examples/) directory for complete usage examples.
