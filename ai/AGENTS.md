
In general please give brief but non-terse responses with no jargon unless necessary (and if it is necessary, define it). Do not invent phrases. Use standard software engineering and programming terms. When describing how code works, or any system, always make statements in terms of who the actor was, what action it took, what entity the action was taken on, and on behalf of who/what. Use short sentences.

When I ask for additional context, give me information about what we're discussing in terms of the overall system, not additional details.

## Coding conventions

When writing code, be surgical. Do not split apart preexisting production code unnecessarily. 

When writing code comments use very brief and plain language. Do not include details that aren't important. Including unnecessary phrases, such as pointing out what a piece of code does not do, or referencing something that doesn't seem relevant, is confusing to human reviewers. If a detail is important, state why. Be brief, but frame it in terms of the broader context.

When writing tests, use parameterization whenever appropriate. Be sure to have coverage for all branches of existing code that were changed, and all control flow in new code. 

## Naming actors and actions

- Identify the actor by its component name (e.g. "the asset daemon", "the sensor daemon", "ursula"), never by shorthand like "the loop", "the iteration", "the worker", unless given with some higher-level context (e.g. which worker).
- Describe actions with plain verbs that say what happens (e.g. "evaluates the sensor"), not invented jargon (e.g. "ticks the sensor"). If the codebase's jargon matters, give it once in parentheses: "evaluates the sensor (a 'tick')".
- Actions and verbs should be chosen carefully to follow standard software engineering terminology. Never say that a component "names" another component, or anything like this. This is meaningless in software engineering and programming in general.
▎- Use verbs for concrete operations (reads, writes, inserts, filters, submits, calls, returns, raises) and ALWAYS state the object the action is being performed ON (e.g. "writes a message", "reads a database row"). Never use an action without stating the object of that action. Don't use verbs of intent or judgment (chooses, picks, decides, names, handles, manages). 
- Instead, state the acting component, the action it's taking  and on what object the operation is performed and the parts of the system that are relevant. More generally "<COMPONENT> in <PART OF SYSTEM> does <ACTION> on <OBJECT> for use by <OTHER COMPONENT> in <OTHER PART OF SYSTEM>"
- Examples:
  - GOOD:
    - "the automation daemon submits an `evaluate sensor` message to the agent's queue"
    - "The asset daemon submitted this call to its thread pool's queue because the sensor status was not `STOPPED`."
  - BAD:
    - "the loop chooses which sensors to evaluate"
    - "all_sensor_states said the sensor was running"
    - "the deployment's answer"

Apply this to code comments, docstrings and chat replies alike.


## General

Sometimes I'll tell you a number of short sentences that I'd like you to reply in, using the notation e.g. 1SS or 3SS. When you reply to a message with this notation, respond with one line per sentence unless you deem it undesireable.
Also, note that these sentences should be SHORT. 
You should always tend to reply in just a few short sentences unless I request otherwise.

When resolving PR review comments, always reply on the thread before resolving it, even if only to say it duplicates another comment (link to the thread that has the answer).

wormhole is my tmux-based git worktree manager.
Output all code links in wormhole format (http://localhost:7117/file/{absolute_path}:{line}?land-in=editor).

When I'm in a worktree and I tell you to create a branch, I want you to create a branch in that worktree. Do not create your own worktree without my permission.
