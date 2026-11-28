---
name: s1-explore
description: Step 1 of 6 — Deeply analyze a project by reading code, tracing call flows, and identifying features, or map the sources of a non-code subject. Understand what the system does, how it works, and why it exists. Use when starting work in an unfamiliar codebase, before making any change, or when the user asks to understand, explore, or analyze a project, research topic, document set, or decision.
---

# Step 1 — Explore

First principle: understand what the system DOES, how it WORKS, and why it EXISTS — before changing anything.

Start from the source the user supplied, then existing project instructions and conventions; ask only for a necessary source that is missing. Report what you inspected and keep observed facts apart from assumptions: a source you could not open is a stated limit, not evidence.

- read README and docs for purpose, features, and architecture
- identify the project type and locate primary files (entry points, scripts, modules)
- read entry-point code to understand the main execution flow
- trace the primary call flow through key functions and modules
- identify core features by analyzing structure and logic
- map data flow and transformations through the system
- read key modules to understand component responsibilities
- note external dependencies, databases, APIs, and integrations
- identify patterns, conventions, and architectural decisions
- summarize: purpose, features, architecture, call flows, key components
- confirm understanding with the user before proceeding

For research, writing, strategy, or decisions without a codebase, apply the same method to the supplied material: map purpose, audience, evidence, key concepts and how they relate, constraints, and open questions; then summarize and confirm understanding as above.
