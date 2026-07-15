# Kiro Spec - Spec-Driven Development

Drive a spec-driven development workflow inspired by Kiro (https://kiro.dev/docs/specs/). This creates structured specs that formalize the development process for features and bug fixes.

## Arguments

$ARGUMENTS - Description of the feature or bug to spec out. Include as much context as possible: what the feature should do, constraints, reproduction steps for bugs, etc.

## Workflow

### Step 1: Classify Intent

Ask the user whether this is a **Feature** or a **Bugfix**. If it's obvious from the description, confirm your assumption.

### Step 2: Choose Workflow (Feature only)

For features, ask the user which workflow to use:
- **Requirements-First** — You know the desired behavior but architecture is flexible. Start with requirements, then design, then tasks.
- **Design-First** — You have technical constraints or existing architecture. Start with design, then derive requirements, then tasks.
- **Quick Plan** — Well-understood feature, generate all three artifacts without approval gates.

### Step 3: Create Directory Structure

Create the spec directory at `.claude/specs/<feature-name>/` where `<feature-name>` is a kebab-case slug derived from the description. Use the project root (current working directory).

```
.claude/specs/<feature-name>/
├── requirements.md   (or bugfix.md for bugs)
├── design.md
└── tasks.md
```

### Step 4: Generate Artifacts

Generate each artifact **one at a time**, showing the user and asking for approval before proceeding to the next. For Quick Plan, generate all three but still show them for review.

---

## File Formats

### requirements.md (Feature Specs)

Use EARS (Easy Approach to Requirements Syntax) notation for unambiguous, testable requirements.

```markdown
# Feature: <Feature Name>

## Overview
<1-2 sentence summary of the feature>

## User Stories

### <Story Group 1>

#### Story 1.1: <Short title>
WHEN <condition/event>
THE SYSTEM SHALL <expected behavior>

**Acceptance Criteria:**
- [ ] <Testable criterion>
- [ ] <Testable criterion>

#### Story 1.2: <Short title>
WHEN <condition/event>
THE SYSTEM SHALL <expected behavior>

**Acceptance Criteria:**
- [ ] <Testable criterion>

### <Story Group 2>
...

## Edge Cases & Error Handling

WHEN <error condition>
THE SYSTEM SHALL <error handling behavior>

## Non-Functional Requirements
- <Performance, security, scalability constraints if applicable>
```

### bugfix.md (Bugfix Specs)

```markdown
# Bugfix: <Short Bug Title>

## Overview
<1-2 sentence summary of the bug>

## Current Behavior (Defect)

WHEN <condition that triggers the bug>
THEN the system <incorrect behavior observed>

## Expected Behavior (Correct)

WHEN <same condition>
THEN the system SHALL <correct behavior expected>

## Unchanged Behavior (Regression Prevention)

WHEN <related condition>
THEN the system SHALL CONTINUE TO <existing correct behavior that must not break>

WHEN <another related condition>
THEN the system SHALL CONTINUE TO <another existing behavior to preserve>

## Reproduction Steps
1. <Step 1>
2. <Step 2>
3. <Observe incorrect behavior>

## Constraints
- <Code or behavior that must not change>
- <Performance bounds>
```

### design.md

```markdown
# Design: <Feature/Bugfix Name>

## Overview
<Brief technical summary>

## Architecture

### Components
- **<Component 1>** — <responsibility>
- **<Component 2>** — <responsibility>

### Sequence Diagram
```mermaid
sequenceDiagram
    participant A as <Actor>
    participant B as <Component>
    A->>B: <action>
    B-->>A: <response>
```

## Data Model
<New or modified data structures, tables, schemas>

## Implementation Approach
<Key technical decisions and rationale>

## Error Handling
<How errors are handled, propagated, and surfaced>

## Testing Strategy
- **Unit Tests:** <what to unit test>
- **Integration Tests:** <what to integration test>
- **Edge Cases:** <specific scenarios to cover>

## Security Considerations
<If applicable>

## Dependencies
- <External services, libraries, or teams>
```

### tasks.md

Use numbered tasks with clear outcomes. Group by phase/component. Track status with checkboxes.

**Execution pattern:** For each file, follow this strict order:
1. Create/modify the production file
2. Create/update its corresponding test file (immediately after, not at the end of the phase)
3. Compile and run tests automatically after each test is written

Simple files that don't need dedicated tests (enums, DI wiring, config additions) can be grouped or left without a test task.

```markdown
# Tasks: <Feature/Bugfix Name>

## Execution Pattern

For each file: create/modify production code → create/update test → compile & run tests (automatic).

---

## Phase 1: <Phase Name>

- [ ] **Task 1.1:** Create `<ClassName>` <brief description>
  - File: `<path/to/production/file>`
  - <Key details: fields, methods, patterns to follow>

- [ ] **Task 1.2:** Create `<ClassName>Test`
  - File: `<path/to/test/file>`
  - Tests: <list of test scenarios>

- [ ] **Task 1.3:** Create `<AnotherClass>` <brief description>
  - File: `<path/to/production/file>`

- [ ] **Task 1.4:** Create `<AnotherClass>Test`
  - File: `<path/to/test/file>`
  - Tests: <list of test scenarios>

- [ ] **Task 1.5:** Modify `<ExistingClass>` to <description of change>
  - File: `<path/to/existing/file>`

- [ ] **Task 1.6:** Update `<ExistingClass>Test`
  - File: `<path/to/existing/test/file>`
  - Tests: <new test scenarios for the change>

---

## Phase 2: <Phase Name>

- [ ] **Task 2.1:** Create `<ClassName>` <brief description>
  - File: `<path/to/production/file>`

- [ ] **Task 2.2:** Create `<ClassName>Test`
  - File: `<path/to/test/file>`
  - Tests: <list of test scenarios>

---

## Phase N: Final Verification

- [ ] **Task N.1:** Full build — fix any remaining compilation or checkstyle errors
- [ ] **Task N.2:** Verify test coverage meets project minimum for new code
```

---

## Guidelines

- **Read the codebase** before generating design and tasks. Understand existing patterns, architecture, and conventions.
- **Be specific** in tasks — reference actual file paths, class names, and method signatures from the project.
- **Respect project conventions** — check CLAUDE.md, existing code patterns, and project structure.
- **Keep specs focused** — one feature/bug per spec. If a feature is large, suggest splitting into multiple specs.
- **Tasks should be atomic** — each task should result in a working (or at least compiling) state.
- **Test immediately after implementation** — never batch tests at the end of a phase. Each production file's test task must immediately follow it in the task list.
- **Compile & run after each test** — after writing/updating a test, automatically compile and run tests to catch issues early. This is not a separate task; it happens implicitly.
- After all artifacts are approved, ask the user if they want to start implementing (run tasks).
