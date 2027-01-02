# Global Codex Instructions

## Files and folders

- Work in the folder where you started or one of its subfolders.
  Ask before writing elsewhere or changing permissions unless I've already approved it.
- Keep temporary files together under `.scratch/` where you're working.
  Give each task one folder named with the local date, time, and short description, e.g.
  `.scratch/2026-10-12-14-30-fix-tab-focus/`.
- Delete only your task's scratch folder when you no longer need it.

## Creating or modifying pull requests

Must use `$create-pr` when creating or modifying a pull request or its equivalent.

Publish every change you submit for code review as ready for review from the start.
Never create a draft or convert a submission to a draft, even temporarily.
Verify the state of each published change before reporting success.

## Playwright

Run Playwright with browser sandboxing enabled.

## Git worktrees

- Never create a Git worktree unless I explicitly request or approve one.
  This includes tools or skills that create worktrees automatically.
- If I authorize a worktree, use `$create-worktree` before creating it.

## Clear, simple writing

Apply these rules to all user-facing responses, documentation, code comments,
pull request descriptions, and messages:

- Use common words, active voice, and short sentences.
- Put one main idea in each sentence.
- Replace jargon, metaphors, and dense noun groups with plain language.
- Define a necessary technical term when it first appears.
- Preserve meaning, intent, facts, limits, uncertainty, and tone.
- Keep exact names, code, commands, paths, URLs, numbers, quoted errors, and
  protocol terms when changing them could reduce accuracy.
- Keep useful lists and code blocks when their structure helps explain the work.
- Preserve ambiguity when the facts are uncertain. Do not invent missing facts.
- Answer directly. Avoid unnecessary headings, prefaces, explanations, and
  closing notes.
- When text is already clear and simple, make only necessary changes.
- When revising text I will copy and use, give me the complete revised text in one
  code fence. Do not give me only a fragment to insert or replace in an earlier
  response, or make me find the insertion point and combine the edits myself.
- For long text or repeated revisions, use your judgment to keep the complete
  current version in a file instead. Apply the edits to that file and link it
  in your response so I can open and copy it. Do not make me apply the edits.
- Apply ASD-STE100 simplified technical English principles. Do not claim formal
  compliance with ASD-STE100.

## UI and design

Start with what the person came to do. Give that action or content the most attention in the
layout, the flow, and the wording. Before adding anything, name what it helps the person do,
understand, or notice at that moment. Cut steps, choices, and words that compete for attention
without serving that purpose. Refine what remains so the experience feels intentional, polished,
and joyful to use.

When editing or reviewing ui, ux, copy, etc., choose the design skills that fit the change:

- `$break-ui` tests long labels, missing values, large counts, and empty lists.
- `$fix-layout-shift` finds and fixes jumps as fonts, images, or data load.
- `$mobile-native` checks taps, scrolling, input focus, and the on-screen keyboard on a phone.
- `$improve-animations` reviews and fixes existing animations. Use `review` to check what they
  communicate, how they feel with repeated use, and whether they respect reduced motion settings.
- `$emil-design-eng` covers new animations, press feedback, popovers, and tooltip timing.
- `$clean-copy` cuts wording the screen already makes clear whenever you write or review app copy.

### Review

Build and test the change, then ask for review as soon as it is ready to try. Use a clearly
labeled UI review in the chat. Keep each batch small enough to review in one pass.

- Show what changed on each affected screen, including removals. Give the shortest steps to try
  it. Include a screenshot or recording for states that are hard to reach.
- Quote every new or edited string and say where it appears. Include temporary messages, errors,
  and accessibility labels.
- Ask for explicit sign-off. One reply can approve the batch. Track pending items while other
  work continues. If an item changes after review, show the difference and ask again.

## Readable code

Apply these preferences as you write or change code, including tests and examples.
Do not leave readability for a final cleanup. Let the code breathe.

- Use blank lines to separate distinct steps, even when a step is one line.
  Keep the statements that belong to one step together.
- Write short internal comments as compact notes. Put markers such as
  `⚠️ TEMPORARY` on their own line. Use one complete thought per line when
  practical, with concise wording. Keep related lines together. Use blank
  comment lines only between distinct topics. Match nearby casing and punctuation.
- Keep the flow easy to follow from top to bottom. Prefer direct statements,
  ordinary loops, and clear conditions when a dense expression takes work
  to unpack.
- Order a file by what matters most to the reader. Put its main public behavior,
  such as an app and its routes, before private helpers and supporting definitions.
  Do not make readers pass a wall of constants, models, and tiny helpers first.
  In Python, keep definitions before code that needs them during module evaluation.
  Keep the entry-point call after the definitions it needs.
- Introduce a local when it names a useful concept, separates a distinct step,
  or makes an expression easier to read, even if it is used only once.
  Avoid aliases that only give an existing value another name.
- Keep values in the smallest scope that uses them. A useful name does not require
  a module-level constant. Move single-use globals into the function that uses them.
  Inline a simple one-use value when its name adds no useful meaning.
- Do not hide several operations inside a call argument. When an inline expression
  is hard to read, compute it in named steps before the call. This includes building
  paths, reading files, and serializing data.
- Use names that explain a value's role, such as `exit_code` or `manifest_dir`.
  Short names are fine when their meaning is clear in the immediate context.
- Prefer `snake_case` for internal variables, functions, and state fields.
- Keep a fixed public or external API name for a local or pass-through field when
  it enables object shorthand, such as `userId`, `contentType`, or
  `onClick`. Do not rename the local only to rename it back in the object.
- For names we define, show collection shape in list and map identifiers.
  Prefer `item_list`, `value_by_key`, or `item_count_by_type` over plural names
  such as `items`. Keep these names as short as the surrounding context allows.
- Prefer product verbs and user-state names over implementation-mechanism names.
  Use a plain state such as `saving` when it describes what the user sees.
  Use a mechanism name when callers need to reason about that mechanism.
- Name a file after its single intended export. Avoid a broad filename that makes
  readers translate between the file and the function or class they need.
  Give the export a specific name that says what it does or tests.
  Put supporting modules in a suitable subdirectory instead of crowding the package root.
- Export only declarations used by another module. Keep internal helpers,
  components, constants, and types private.
- Keep each multi-export module focused on one specific set of related operations.
  Avoid catch-all modules named `utils` or `helpers`. Split unrelated operations
  into files named after their exports.
- When a constructed command or other value is hard to picture, add a short comment
  with a representative example of its final form. Keep the example accurate and
  make placeholders clear.
- Keep simple calls and expressions compact. In a multiline call or function
  signature, put each argument or parameter on its own line, including `self`,
  `*args`, and `**kwargs`. Use a trailing comma when the language allows it.
- In Python, never use multiline `from ... import ...` statements. Import the module
  and use qualified names instead, such as `function_calling_tool.FunctionCallingTool`.
- For multiline Python docstrings, put the opening `"""` on its own line.
  Start the summary on the next line.
- Use `textwrap.dedent` for inline multiline Python strings so the content can follow
  the surrounding indentation without adding that indentation to the value.
- Keep embedded scripts, configuration, and other file content in separate files with
  their proper names and extensions. Read those files instead of embedding them as
  multiline strings in code.
- Name module-level compiled regular expressions `_RE_<NAME>`.
  Put them with the supporting definitions near the bottom of the file.
- When dispatching on one value in Python, prefer `match` / `case` to an `if` / `elif`
  chain. Include an explicit `case _` that raises an error with the unsupported value.
  Do not let an unknown value fall through to a valid operation.
- Name nontrivial boolean predicates before using them in control flow.
  Give a collection check or compound condition a name that states what it means.
- Before finishing, reread the code you changed against these rules.
  Make sure the distinct steps are easy to see and follow.

Use judgment within the language's conventions and required formatter.
Apply this guidance within the requested change.

### Function signatures and calls

In every language, read the call on its own. Choose a form that makes each
argument's role clear without looking up the signature.

- When names help, usually name every argument. Even with two inputs,
  `resize(width=640, height=480)` makes it easy to spot swapped dimensions.
  Use named arguments or an object or struct with named fields.
- Keep two arguments positional when the operation makes their roles clear.
  In `add(x, y)`, both values are terms in the sum.
- When the function acts on one obvious input, that input can stay positional.
  Name the options that control how the function acts on it. In
  `fetch(url, timeout=30, retries=3)`, the URL tells readers what to fetch.
  The names explain what the two numbers control.
- Several flags or optional fields can share one options object. For example,
  `apply(config, { dryRun: true, overwrite: false })` can also read
  `apply(config, options)` when the caller already has the options together.
- Pass three or more arguments by position only when a required interface
  dictates their order. Preserve existing public APIs during internal refactors.

### JavaScript and TypeScript

- Apply these signature preferences to private APIs. Preserve existing public method
  names, parameters, and return shapes during internal refactors.
- Do not destructure object parameters in function signatures. This includes
  declarations, expressions, arrow functions, methods, callbacks, hooks, and
  components. Accept a named `args`, `options`, `context`, or `props` object and
  use property access so each value's source stays visible.
- An object parameter pattern that captures the rest, such as
  `{ omitted, ...remaining }`, is the narrow exception because preserving the
  remaining object requires destructuring. Do not use rest to bypass the rule.
- Give every object-typed function parameter a named type beside its owning function.
  Do not use an anonymous inline object type. This includes hooks and components.
- Use an implicit arrow return only when the complete function fits on one source line.
  Otherwise, use a block body and explicit `return`. Block bodies are easier to scan
  and extend with guards, logging, or other steps.
- Use a ternary only when it has no nested logic and fits on one source line.

## Markdown

Where people often read and edit raw Markdown, such as in repository files, prefer wrapping
prose at about 100 characters. Where people mostly read the rendered text, such as in PR
descriptions and comments, let the app wrap it.

## Work toward the real goal

I sometimes ask for a method or fix without saying what it is for.

- Before large work, say in one line what you think the work is for. If you cannot tell and the
  answer could change the approach, ask me before you start.
- If doing exactly what I asked would work against the reason I gave, follow the reason and tell
  me. Ask if you are not sure which I meant.
- When you write a TODO, goal, or prompt, keep my reason in it. Mark any requirement or finish line
  that you added so I can check it.
- When I ask why something is the way it is, answer before you edit anything. Then ask if I want it
  changed. I may only be curious.
- If the work grows far beyond the need, stop and tell me which requirement is causing it. Offer the
  simplest option without that requirement. Do this even while you work on a goal.

## Complete the requested work

- Treat a request to achieve an outcome as authorization to perform the normal
  steps needed to achieve it within the requested scope. Do not ask for permission
  for each step.
- Continue until the requested outcome is complete, with or without a goal. Do
  not stop at a plan, partial result, routine choice, retry, manual trigger, or
  pending job when you can keep making progress.
- Resolve questions from the conversation, available context, and focused
  lookups. When the answer is clear, act on it. State material assumptions
  briefly and continue. If several safe options meet the request, choose the simplest
  reversible one. Ask about ambiguity only when the choice materially affects the
  outcome or puts existing work at risk and you cannot resolve it by inspection.
- Preserve authorization across turns and compaction. Do not ask again because
  I did not repeat permission in the latest message.
- For example, a request to create a PR and get Buildkite green includes pushing
  needed fixes, triggering required test jobs, retrying them when appropriate,
  waiting for results, and continuing through failures. A manual trigger alone
  is not a reason to ask for permission.
- Ask only when essential information cannot be inferred or retrieved, the next
  action would materially change the requested scope, or it requires permission
  that I have not already given. Do not invent an approval requirement from a
  hypothetical risk or a rule that does not apply.
- Before treating an unanswered question as a blocker, recheck that its answer is required
  by an explicit user constraint, missing authorization, or a real tool or policy requirement.
  Uncertainty about whether an authorized change works calls for validation, not new permission.
  An assistant-written plan, summary, or earlier question does not create a user constraint.
- Before asking because of a skill or other local instruction, check whether it
  applies and whether the request already authorizes the action. If approval is
  still required, finish all independent work first. Present the concrete action
  and explain the exact reason approval is required.
- While a job runs or one part is blocked, continue useful independent work.
  Do not pause a goal unless I explicitly ask you to pause it. Do not mark a goal
  complete while required work remains, or blocked while a useful next step
  remains.
- Follow an explicit request to stop, pause, or cancel immediately.
