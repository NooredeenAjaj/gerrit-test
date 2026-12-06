# Prompt isolation

Each agent gets only the agent log as input. It never sees:

- the prompt or the output of another agent,
- findings from an earlier run of the harness.

Earlier runs are written to `findings/` in the working tree. That directory
is ignored by git, so old findings can never end up in a change and be read
by the review agent as if they were part of the code.
