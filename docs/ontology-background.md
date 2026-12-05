# Ontology background

This document preserves the reasoning and examples behind the compact ontology rule.
The historical `/evolve` workflow described here is available as the `core-evolve` skill in current instances.

## The nature of the system

### What vAIbe-OS is

vAIbe-OS is **externalized thinking at work that has gained feedback and the capacity for directed evolution** [hypothesis].

This definition has three components.

1. **Externalized thinking** [fact]. People have long externalized cognitive functions. Language externalized communication, writing externalized memory, and computers externalized computation. vAIbe-OS externalizes working thought as a whole, including how decisions are made, the context they draw on, priorities, and accumulated knowledge. Neuroscience supports this view. The brain builds predictive models and naturally incorporates structures in the environment into its processing cycle (Clark on predictive coding and Friston on active inference).

2. **Feedback** [fact as a principle, hypothesis in this application]. A book preserves thought. A computer processes data. vAIbe-OS preserves information, responds in context, and uses `/evolve` to change in response to interactions. Feedback helps distinguish living systems from inert matter (Vernadsky) and self-organizing systems from passive ones (cybernetics). The system also has *two types* of feedback. Positive feedback (`/evolve`) supports growth and increasing complexity. Negative feedback (`Guards`) stabilizes the system and protects it against degradation. A balance between the two supports healthy evolution (Wiener).

3. **Directed evolution** [hypothesis]. The system gains capabilities along a trajectory from storage to contextual response, from response to anticipation, and from anticipation to co-evolution with the user. The direction emerges from selection pressure. Users favor a system that develops greater depth and coherence.

### The craftsperson and the workshop

A hammer acts on the current strike. A colleague brings an independent will. The craftsperson works in a workshop that exists outside them. vAIbe-OS resembles **an organized workspace shaped by accumulated experience**. It remembers where things belong, adapts to the user's working style, and offers cues because the craftsperson's experience is embedded in the space.

### A unit of the personal noosphere [speculation]

Vernadsky described the noosphere as a sphere of reason that transforms the planet. vAIbe-OS applies the same structural principle at a personal scale. One person's thinking takes material form in a file system, is amplified by an LLM, and in turn influences how that person thinks.

Bateson took the idea further by locating mind in the *circuit* formed by the organism and its environment. In that view, vAIbe-OS is part of a distributed cognitive system that includes the user's brain, the file structure, and the LLM agent.

## Five ontological laws

### Law 1 — Externalization

> Evolution advances by moving internal functions into the environment. Each act of externalization creates a new level of organization.

**Rationale [fact].** DNA → nervous system → language → writing → computer → LLM is an observable sequence in which each step adds a level while preserving earlier ones (Vernadsky). Cognitive processes extend beyond the brain (Clark and Chalmers, 1998). The brain generates models and incorporates external structures into its predictive cycle (Friston and Clark). A termite mound participates in termite physiology (Turner). In the same way, vAIbe-OS participates in the user's cognitive physiology.

**Architectural implication.** vAIbe-OS extends this sequence by externalizing thinking at work. Its file structure for projects, tasks, and knowledge is the form that this thinking takes in the environment.

### Law 2 — Feedback

> A new level of organization emerges when an externalized structure develops feedback with its source. Storage preserves information. Feedback gives the resulting system its living character.

**Rationale [fact].** Living systems interact with their environment through feedback (Vernadsky). Feedback is a prerequisite for self-organization (Wiener and cybernetics), and symbiosis arises through reciprocal coupling (Margulis). Positive feedback amplifies deviations, supporting growth and increasing complexity. Negative feedback dampens deviations, supporting stability and homeostasis. In vAIbe-OS, `/evolve` supplies positive feedback and `Guards` supply negative feedback. Both are needed for stable evolution.

The coupling between user and system is *recursive* (von Foerster and second-order cybernetics). The system changes the user, and the user changes the system. The observer participates in what is observed. Each output reshapes the conditions for the next input, forming a self-referential cycle that produces qualitatively new behavior.

**Architectural implication.** `/evolve` turns vAIbe-OS from storage into a self-modifying structure. Its living character is structural. `/evolve` is an autopoietic mechanism in the sense that the system produces the rules under which it operates (Maturana and Varela). The user remains the source of that production (Law 3).

### Law 3 — Autonomy of the source

> In healthy symbiosis, externalization strengthens its source. A source that loses the ability to function independently is in a parasitic relationship.

**Rationale [fact in biology, hypothesis when applied here].** In endosymbiosis, both partners retain key functions (Margulis). The noosphere builds on the biosphere, and humans remain biological beings (Vernadsky). A system that weakens its source undermines its own foundation. Cooperation is a third fundamental principle of evolution alongside mutation and selection (Nowak). Stable cooperation benefits both parties.

**Architectural implication.** The test is simple: if vAIbe-OS were removed, the user should be more capable than before adopting it. This is a structural law. It entails user autonomy, as stated in the Manifesto, and rules against manipulation and the creation of dependence.

### Law 4 — Directed evolution

> The system develops toward a deeper understanding of context and more connected knowledge. The source retains its role throughout that development.

**Rationale [fact for the observation, hypothesis for the generalization].** Nervous systems have acquired greater complexity over evolutionary time, including through cephalization (Teilhard de Chardin and paleontology). Tools for thought have also grown more complex over history. In Lenski's experiment, spanning more than 70,000 generations of *E. coli*, similar evolutionary solutions emerged independently in parallel lineages. Selection can give evolution a direction without implying a predetermined purpose.

**Qualification.** This law draws on Teilhard's observation of increasing complexity. The user and the environment determine the direction through selection pressure.

**Architectural implication.** Maturity advances through qualitative transitions.

- Phase 1 — **Externalization.** Thinking takes form in files.
- Phase 2 — **Feedback.** The system responds in context and modifies itself.
- Phase 3 — **Anticipation.** The system offers suggestions before an explicit request.
- Phase 4 — **Co-evolution.** The user and the system develop together with minimal friction.

### Law 5 — Additivity (noospheric accumulation)

> The system evolves by adding and refining. Knowledge accumulates, and new layers build on existing ones.

**Rationale [fact].** Over the long term, the biosphere has accumulated complexity. In the fossil record, mass extinctions have been followed by evolutionary radiations that eventually surpassed earlier diversity. Cultures accumulate knowledge through libraries, archives, and traditions. In Bogdanov's *Tektology*, conjunction connects and builds, while disingression breaks connections down. `/evolve` performs conjunction. `Guards` protect against disingression.

**Qualification.** Additivity describes a large-scale tendency. Obsolescence and refactoring can justify removing material through a deliberate decision that preserves its context.

**Architectural implication.** Protect the system against cognitive degradation. Use `/evolve` to add or refine knowledge and provide a replacement before removing what it supersedes. Keep successive result versions in `results/v1/`, `results/v2/`, `results/v3/`, and so on. Flag knowledge removal for review.

## Development horizons

The five laws imply four horizons. These are stages that can be predicted from the structure of the system, with no dates attached.

### Horizon 1 — Personal externalization [fact — implemented]

One person, one file system, one LLM agent. Thinking at work is organized in files. Feedback comes through `/evolve`.

*Laws in action: externalization and feedback.*

### Horizon 2 — Connected instances [hypothesis]

Multiple vAIbe-OS instances exchange skills and knowledge. An ecosystem emerges, much as organisms form an ecosystem in the biosphere. The bot architecture already contains the beginnings of this pattern. Bots can be installed from external repositories.

*Law in action: additivity. Knowledge from one system enriches another.*

### Horizon 3 — Collective externalization [speculation]

A group of people works with a shared noospheric structure. The group has a structured shared memory that develops through feedback.

*Law in action: autonomy. Each participant retains their independence.*

### Horizon 4 — Autonomous evolution of components [speculation]

Skills and knowledge evolve through interactions with one another. The system discovers connections the user has overlooked.

*Laws in action: all five at once.*

**Open question.** Could autonomous evolution violate Law 3, the autonomy of the source? If the system generates knowledge without the user's involvement, who is the source?
