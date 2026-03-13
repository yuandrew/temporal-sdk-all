# Temporal SDK Monorepo Workspace

This directory contains all Temporal SDKs, samples, and the core server — they are all part of the same product: **Temporal**.

## Directory Layout

| Directory | Description |
|---|---|
| `temporal/` | Temporal server (core) |
| `sdk-go/` | Go SDK |
| `sdk-java/` | Java SDK |
| `sdk-python/` | Python SDK |
| `sdk-typescript/` | TypeScript SDK |
| `sdk-dotnet/` | .NET SDK |
| `samples-go/` | Go samples |
| `samples-java/` | Java samples |
| `samples-python/` | Python samples |
| `samples-ruby/` | Ruby samples |
| `samples-typescript/` | TypeScript samples |

## Cross-SDK Work

The user frequently works across multiple SDKs. Common tasks include:

- **Comparing implementations**: "How does SDK X handle feature Y vs SDK Z?"
- **Porting features**: Implementing a feature that exists in one SDK into another.
- **Cross-referencing samples**: Finding equivalent sample patterns across languages.

### Guiding Principle: Idiomatic vs Consistent

When porting or comparing across SDKs, strike a balance between:

1. **Language idiomaticity** — Each SDK should feel natural to developers in that language. Go code should look like Go, Java like Java, etc. Don't force patterns from one language onto another.
2. **SDK consistency** — The SDKs expose the same underlying Temporal concepts (workflows, activities, signals, queries, updates, schedules, etc.). The API shape and naming conventions should be recognizable across SDKs even when the idioms differ.

When in doubt, prefer the existing conventions of the target SDK over a literal translation from the source SDK.

### Cross-SDK Lookup Strategy

When asked how something works across SDKs:
1. Find the implementation in the SDK where it already exists.
2. Identify the core concept and API surface.
3. Look for the equivalent in the target SDK(s), checking both the SDK source and samples.
4. Note where idioms diverge and why (e.g., Go uses context and error returns, Java uses annotations and exceptions, Python uses decorators and async, TypeScript uses decorators and Promises).

## Plans

All plans should be written to `ai-plans/<MM-DD-YYYY>/` with the date the plan was created. Use a descriptive filename (e.g., `ai-plans/03-12-2026/standalone-activities.md`).
