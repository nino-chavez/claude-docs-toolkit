# Documentation Voice Guides

Each documentation layer requires a distinct voice optimized for its audience and purpose. Using the wrong voice creates friction—architecture docs that read like blog posts, or developer guides that sound like executive briefs.

## The Seven Voices

| Layer | Voice | Audience | Core Question |
|-------|-------|----------|---------------|
| [Architecture](./architecture-voice.md) | Precise, definitive, visual | Senior engineers, architects | How is the system designed? |
| [Developer](./developer-voice.md) | Welcoming, action-oriented | New team members | How do I get started? |
| [Ops](./ops-voice.md) | Operational, checklist-driven | Platform engineers, SREs | How do I keep it running? |
| [Testing](./testing-voice.md) | Analytical, risk-aware | QA engineers, developers | How is quality assured? |
| [Functional](./functional-voice.md) | Business-language, jargon-free | Product managers, stakeholders | What does it do? |
| [Strategic](./strategic-voice.md) | Executive-friendly, prioritized | Leadership, architects | Where is it going? |
| [User](./user-voice.md) | Task-focused, Diátaxis-compliant | End users | How do I use it? |

## Voice Contamination

The most common failure mode is voice contamination—applying patterns from one mode to another.

| Contamination | Example | Problem |
|---------------|---------|---------|
| Blog voice in architecture | "I've been thinking about our caching strategy..." | Undermines authority, not implementable |
| Architecture voice in developer docs | "The system employs a hexagonal architecture pattern with..." | Intimidates newcomers, delays productivity |
| Developer voice in ops docs | "Let's set up our monitoring!" | Too casual for runbooks, unclear in incidents |
| Technical jargon in functional docs | "The microservice orchestrates event-driven workflows..." | Stakeholders can't validate requirements |

## Using These Guides

1. **Before generating**: Read the voice guide for your target layer
2. **During generation**: Reference the patterns and anti-patterns
3. **After generation**: Run the quality checklist
4. **If red flags appear**: Rewrite—don't patch

## Cross-Layer Documents

Some documents span multiple layers. See the [Hybrid Voice Guide](./hybrid-voice.md) for handling transitions.
