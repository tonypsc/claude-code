# Create Taskei Task

Create a task in the Helios Alchemist Dev Room Taskei board with a standardized template.

> **CRITICAL RULE:** NEVER call `TaskeiCreateTask` without first showing a full preview and receiving explicit user approval. This applies whether this skill is invoked directly OR when creating tasks ad-hoc during conversation. No exceptions.

## Arguments

$ARGUMENTS - Description of the task to create. Can be a brief summary, a bug description, or left empty to derive from conversation context.

## Configuration

- **Default Room:** `ff96d659-3d26-4a75-b801-6bbbd26d1503` (Helios Alchemist - Dev Room)
- **Default Kanban Board:** `75bd9f49-4b60-4e91-9278-93eb243a0d2c` (Helios Alchemist - MVP Backlog)
- **Default Assignee:** `currentUser`

### Available Labels (room: Helios Alchemist - Dev Room)
- `cebddd43-0878-4621-979d-8e4c56dc21a3` — FE
- `59568f22-9981-4928-b3c8-56c760d9bb78` — Cloud
- `db6a873a-ea68-43fa-bfd6-c3d71f1c5b99` — Sprocket
- `269e2687-d7a5-4f81-82e9-733ec8d74768` — Groom
- `23889a97-2403-4cff-917d-612187c43464` — Improvement
- `be389b57-6e63-456e-ae33-e650c0452961` — Issue
- `debe2385-024e-4213-a872-1713317bef56` — Catalyst
- `a9c39ae3-6f1e-4645-a5dc-ddad9024bcf4` — Doc

### Available Workflow Steps
- New feature
- Issues / Bugs
- To be groomed
- Backlog
- Implementation
- Pending External
- Review
- Release

## Workflow

### Step 1: Gather Context

If $ARGUMENTS is provided, use it as the task description. Otherwise, analyze the current conversation context to derive:
- What problem was identified or discussed
- What solution was proposed
- What actions are needed

If neither provides enough information, ask the user to describe the task.

### Step 2: Fill Template (MANDATORY FORMAT)

You MUST use the exact template below for the task description. Do NOT use free-form markdown, custom headings, or any other format. Every section must be present even if brief.

```
**Brief Description:**
<1-2 sentences summarizing the task>

**Problem:**
<What's wrong or what's needed>

**Solution:**
<Proposed approach>

**Task actions summary:**
- [ ] <action 1>
- [ ] <action 2>
- [ ] <action 3>
- [ ] <action 4>

**Acceptance Criteria**
- [ ] <criterion 1>
- [ ] <criterion 2>
```

IMPORTANT: This template is the only accepted format. Do not invent alternative structures like "## Problem / ## Proposal" or bullet-point lists. The description passed to the creation tool must match this template exactly.

### Step 3: Auto-assign Metadata

Based on the task content, infer:
- **Labels:** Cloud (backend), FE (frontend), Sprocket (IoT), Issue (bug), Improvement (enhancement), etc.
- **Workflow Step:** "Issues / Bugs" for bugs, "Backlog" for new features/improvements, "To be groomed" if scope is unclear
- **Priority:** High/Medium/Low based on severity
- **Assignee:** currentUser (default)

### Step 4: Present for Approval (MANDATORY GATE)

You MUST show the user a full preview of the task and get explicit approval before creating it. Do NOT proceed to Step 5 without user confirmation.

Display the preview in this format:

```
📋 Task Preview
─────────────────────────────────
Title:          <task title>
Priority:       <High/Medium/Low>
Labels:         <label names>
Workflow Step:   <step name>
Kanban Board:   <board name>
Assignee:       <username>
─────────────────────────────────

Description:
<full filled template content>
```

Then use AskUserQuestion with these options:
- **Create task** — proceed with creation as shown
- **Edit fields** — let the user specify which fields to change before creation

If the user selects "Edit fields", ask what they want to change, apply the changes, and show the updated preview again. Repeat until the user approves.

IMPORTANT: Never skip this step. Always wait for explicit approval before calling the creation tool.

### Step 5: Create Task

Use `mcp__builder-mcp__TaskeiCreateTask` with:
- `name`: the task title
- `description`: the filled template
- `roomId`: `ff96d659-3d26-4a75-b801-6bbbd26d1503`
- `kanbanBoards`: `["75bd9f49-4b60-4e91-9278-93eb243a0d2c"]` (or user-selected)
- `labels`: inferred label UUIDs
- `workflowStep`: inferred step
- `priority`: inferred priority
- `assignee`: `currentUser` (or user-specified)

After creation, display the task URL to the user.

### Step 6: Attachments (Optional)

If the user mentioned attachments or there are relevant documents (design docs, plans in .idea/docs/, etc.), inform the user that Taskei attachments must be added manually through the UI, and provide the file paths they should attach.

## Guidelines

- **Template is mandatory** — never use free-form descriptions. Always use the exact template from Step 2
- **Approval is mandatory** — never call the creation tool without showing the preview and getting user confirmation first
- Be concise — avoid verbose descriptions, keep sentences short and direct
- Keep task titles under 80 characters
- Task actions should be concrete and actionable (not vague like "investigate")
- Acceptance criteria should be testable/verifiable
- When creating multiple related tasks, suggest linking them via parent/child relationship
- If the conversation produced a plan document (in .idea/docs/), reference it in the description
