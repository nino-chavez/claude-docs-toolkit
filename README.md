# Claude Docs Toolkit

Autonomous documentation generation for any existing codebase using Claude Code.

Based on the research paper: [Autonomous Knowledge Synthesis: A Strategic Framework for Comprehensive Codebase Documentation](./docs/research/autonomous-knowledge-synthesis.md)

## Quick Start

### Option 1: Copy to Your Project

```bash
# From your project root
cp -r /path/to/claude-docs-toolkit/.claude .
```

Then run:
```bash
claude /init-docs
```

### Option 2: Run Directly

```bash
# Navigate to your project
cd /path/to/your/project

# Run init with path argument
claude /init-docs target=/path/to/your/project
```

## What It Does

The `/init-docs` command:

1. **Detects** your project type and tech stack
2. **Generates** a project-specific `CLAUDE.md` configuration
3. **Creates** a complete `docs/` directory structure
4. **Installs** 8 documentation skills for ongoing use
5. **Audits** your codebase and recommends priorities

## Available Skills

After initialization, these commands are available:

| Command | Purpose | Output |
|---------|---------|--------|
| `/doc-architecture` | System architecture, patterns, diagrams | `docs/architecture/` |
| `/doc-developer` | Onboarding, setup, contribution guides | `docs/developer/` |
| `/doc-ops` | Infrastructure, CI/CD, deployment | `docs/ops/` |
| `/doc-testing` | Test strategy, coverage, patterns | `docs/testing/` |
| `/doc-functional` | Business rules, workflows | `docs/functional/` |
| `/doc-strategic` | Tech debt, roadmap, health assessment | `docs/strategic/` |
| `/doc-user` | End-user guides (Diátaxis) | `docs/user/` |
| `/doc-audit` | Coverage analysis, gap detection | `docs/audit-report.md` |
| `/doc-build` | Transform docs for static site generators | `site/` |
| `/doc-publish` | Deploy docs to hosting providers | Live URL |

## Documentation Structure

```
your-project/
├── CLAUDE.md                    # Project config (generated)
├── .claude/
│   └── commands/                # Documentation skills
│       ├── init-docs.md
│       ├── doc-architecture.md
│       ├── doc-developer.md
│       ├── doc-ops.md
│       ├── doc-testing.md
│       ├── doc-functional.md
│       ├── doc-strategic.md
│       ├── doc-user.md
│       └── doc-audit.md
└── docs/
    ├── architecture/            # System design
    │   ├── README.md
    │   ├── decisions/           # ADRs
    │   └── diagrams/
    ├── developer/               # Dev guides
    │   ├── README.md
    │   ├── setup.md
    │   └── contributing.md
    ├── ops/                     # Operations
    │   ├── README.md
    │   ├── infrastructure.md
    │   ├── deployment.md
    │   └── runbooks/
    ├── testing/                 # QA
    │   ├── README.md
    │   └── coverage.md
    ├── functional/              # Business logic
    │   ├── README.md
    │   └── business-rules/
    ├── strategic/               # Planning
    │   ├── README.md
    │   ├── tech-debt.md
    │   └── roadmap.md
    └── user/                    # End-user (Diátaxis)
        ├── tutorials/
        ├── guides/
        ├── reference/
        └── explanation/
```

## Recommended Workflow

### Initial Setup

```bash
# 1. Initialize
claude /init-docs

# 2. Review generated CLAUDE.md, adjust if needed

# 3. Generate architecture first (provides foundation)
claude /doc-architecture

# 4. Generate developer docs (enables onboarding)
claude /doc-developer

# 5. Run audit to see what else needs attention
claude /doc-audit
```

### Ongoing Maintenance

```bash
# After major changes
claude /doc-audit

# Document specific features
claude /doc-user type=guide feature=export

# Update strategic assessment quarterly
claude /doc-strategic
```

### Hosting Documentation

Deploy your documentation as a static website:

```bash
# 1. Generate your documentation
claude /doc-user type=tutorial feature=getting-started

# 2. Build for your chosen platform
claude /doc-build platform=jekyll layers=user

# 3. Preview locally (optional)
cd site && bundle install && bundle exec jekyll serve

# 4. Deploy to hosting provider
claude /doc-publish target=github-pages
```

**Supported Platforms:**

| Platform | Best For | Command |
|----------|----------|---------|
| Jekyll (Just the Docs) | GitHub Pages native, simple setup | `platform=jekyll` |
| Docusaurus | Larger projects, versioning, React ecosystem | `platform=docusaurus` |
| MkDocs (Material) | Python projects, beautiful defaults | `platform=mkdocs` |

**Supported Hosting:**

| Provider | Features | Command |
|----------|----------|---------|
| GitHub Pages | Free, GitHub-native, auto-deploy | `target=github-pages` |
| Vercel | Fast CDN, preview deployments | `target=vercel` |
| Netlify | Form handling, serverless functions | `target=netlify` |

### Skill Arguments

Most skills accept arguments for focused generation:

```bash
# Document specific subsystem
claude /doc-architecture scope=src/auth

# Generate specific doc type
claude /doc-user type=tutorial feature=getting-started

# Quick vs deep analysis
claude /doc-strategic depth=quick

# Focus areas
claude /doc-ops focus=cicd

# Build for different platforms
claude /doc-build platform=docusaurus layers=user,developer

# Deploy with custom domain
claude /doc-publish target=github-pages domain=docs.example.com
```

## The Seven Documentation Layers

| Layer | Audience | Question Answered |
|-------|----------|-------------------|
| **Architecture** | Senior engineers | How is the system designed? |
| **Developer** | New team members | How do I get started? |
| **DevOps** | Platform engineers | How is it deployed? |
| **Testing** | QA, developers | How is quality assured? |
| **Functional** | Product, stakeholders | What does it do? |
| **Strategic** | Leadership, architects | Where is it going? |
| **User** | End users | How do I use it? |

## Diátaxis Framework (User Docs)

The `/doc-user` skill generates documentation in four quadrants:

| Type | Purpose | Example |
|------|---------|---------|
| **Tutorial** | Learning (newcomer) | "Getting Started with Reports" |
| **Guide** | Doing (practitioner) | "How to Export Data" |
| **Reference** | Information (lookup) | "Search Filter Reference" |
| **Explanation** | Understanding (context) | "Understanding Permissions" |

## Customization

### Modify CLAUDE.md

After generation, edit `CLAUDE.md` to:
- Adjust tech stack details
- Add project-specific terminology
- Define custom documentation standards
- Exclude additional directories

### Extend Skills

Add new skills to `.claude/commands/`:

```markdown
# My Custom Skill

Description: What it does

Arguments:
- arg1: Description

---

[Skill instructions here]
```

## Best Practices

1. **Run `/doc-architecture` first** — it establishes the foundation
2. **Keep CLAUDE.md current** — update when stack changes
3. **Use `/doc-audit` regularly** — catches documentation drift
4. **Document incrementally** — use focused scope arguments
5. **Review before committing** — generated docs may need refinement

## Troubleshooting

### "Skill not found"

Ensure `.claude/commands/` exists in your project root:
```bash
ls -la .claude/commands/
```

### Large Codebase Timeout

Use scope arguments to focus generation:
```bash
claude /doc-architecture scope=src/core
```

### Inaccurate Detection

Manually update `CLAUDE.md` after initial generation.

## Theory & Research

This toolkit implements the framework described in [Autonomous Knowledge Synthesis](./docs/research/autonomous-knowledge-synthesis.md), which establishes:

- **The Documentation Crisis** — Why documentation inevitably drifts from code
- **Agentic OODA Loop** — How Claude Code's observe-orient-decide-act cycle enables autonomous analysis
- **Context Engineering** — Managing token windows via incremental ingestion and `/compact`
- **CLAUDE.md as Memory** — Persistent project configuration that anchors agent behavior
- **Seven Documentation Layers** — Comprehensive coverage from architecture to end-user
- **Diátaxis Framework** — Structuring user docs into tutorials, guides, reference, and explanation
- **Custom Skills** — Encapsulating prompts into reproducible slash commands
- **Continuous Documentation** — CI/CD integration for drift detection

See [docs/research/](./docs/research/) for the full theoretical foundation.

## License

MIT
