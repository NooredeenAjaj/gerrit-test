# Review harness design

The harness checks an AI code review after it has run. It reads the agent's
log and answers one question for the human reviewer: where do I need to look
myself?

## Steps

1. **Facts** (`harness/facts.sh`): numbers computed straight from the log.
   No model is involved, so the same log always gives the same facts.
2. **Agents** (`harness/agents/`): small programs that each look at one thing
   (problems, validity, errors, context).
3. **Orchestrator** (`harness/run-harness.sh`): runs the facts step and the
   agents in a fixed order and prints the final report.

## Rules

- The harness is opt-in. Without `REVIEW_HARNESS=1` it does nothing.
- An agent never reads the output of an earlier run.
