# Research Foundation

This directory contains the research and theoretical framework that informed the design of the Claude Docs Toolkit.

## Papers

### [Autonomous Knowledge Synthesis](./autonomous-knowledge-synthesis.md)

*A Strategic Framework for Comprehensive Codebase Documentation Using Claude Code*

The foundational research paper that establishes:

- **The Documentation Crisis** — Why traditional documentation fails at scale
- **Agentic Documentation Model** — How Claude Code's OODA loop enables autonomous knowledge synthesis
- **Seven Documentation Layers** — Architecture, Developer, DevOps, Testing, Functional, Strategic, User
- **Context Engineering** — Managing token windows and persistent memory via CLAUDE.md
- **Diátaxis Framework** — Structuring user documentation into Tutorials, Guides, Reference, and Explanation
- **Custom Skills Architecture** — Encapsulating prompts into reusable slash commands
- **CI/CD Integration** — Continuous documentation as a pre-merge requirement

## Key Concepts

### The OODA Loop for Documentation

```
Observe  →  Orient   →  Decide      →  Act
(ls/find)   (read)      (explore?)     (write docs)
```

### The Seven Layers

| Layer | Audience | Question |
|-------|----------|----------|
| Architecture | Senior Engineers | How is it designed? |
| Developer | New Team Members | How do I get started? |
| DevOps | Platform Engineers | How is it deployed? |
| Testing | QA / Developers | How is quality assured? |
| Functional | Product / Business | What does it do? |
| Strategic | Leadership | Where is it going? |
| User | End Users | How do I use it? |

### Diátaxis Quadrants

```
        PRACTICAL                    THEORETICAL
      ┌─────────────────────────────────────────┐
      │                                         │
STUDY │   Tutorials        Explanation          │
      │   (Learning)       (Understanding)      │
      │                                         │
      ├─────────────────────────────────────────┤
      │                                         │
WORK  │   How-To Guides    Reference            │
      │   (Goals)          (Information)        │
      │                                         │
      └─────────────────────────────────────────┘
```

## Implementation

The toolkit implements this research through 9 custom skills:

| Skill | Research Section |
|-------|------------------|
| `/init-docs` | Part I (CLAUDE.md Architecture) |
| `/doc-architecture` | Part II Section 2.1 |
| `/doc-developer` | Part II Section 2.2 |
| `/doc-ops` | Part III Sections 3.1-3.2 |
| `/doc-testing` | Part III Section 3.3 |
| `/doc-functional` | Part IV Section 4.1 |
| `/doc-strategic` | Part IV Section 4.2 |
| `/doc-user` | Part V (Diátaxis) |
| `/doc-audit` | Part VI Section 6.2 |
