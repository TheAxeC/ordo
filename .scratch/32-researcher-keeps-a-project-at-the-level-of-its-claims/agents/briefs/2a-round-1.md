# Repair round 1 of step 2a

The rules file and the brief `2a.md` hold as before. Work in the clone, on the same three files. The findings are those of `agents/reviews/2a-refuter.md`, copied beside this file in the worktree. Each is ruled right.

1. **Spec 1, "It submits nothing."** Say what the unattended run never submits: a paper, a dataset or a form (`references/unattended.md`, "What no unattended run does"). The sentence leaves no reader thinking that the run starts no jobs or uses no compute.
2. **Spec 2, "makes an early check against it".** The sentence names the venue level as what the check is made against.
3. **Spec 3, the list of waits.**
   - The paragraph on the early check says what follows when the check finds the claims too small for the venue, and that this comes before anything is built. Read `references/targets.md`, SKILL.md "targets" item 3 and `references/unattended.md` for what each setting does then.
   - The paragraph on Compare says what follows for a gap that no experiment can supply, and for one left after the second comparison (SKILL.md "research" item 15).
   - The paragraph on the setting no longer reads as the whole list of waits. It says that some stops hold under every setting, and names those of this finding, a supporting claim shown false among them.
   - The figure's frame of the setting says the same in one short box: the stops that hold whatever the setting. When a box that stands already covers part of it, the two do not repeat each other.
4. **Spec 4, terms.** Each is explained where it first stands, in a few words: the lead (over the baseline, on the metric), the guarantee (for a claim that is proved), the limits (storage, compute, time and access), and the jobs (the runs on the cluster, or on this computer when there is none).
5. **Standards 1, the two long sentences.** Each becomes sentences that hold one fact each. "By itself" can be read only of the pivot's start.
6. Read the paragraphs again as a newcomer after these changes, and split a paragraph that has grown past about four sentences.

The six old sentences stay word for word. Run the checks of the brief's "Verify before you report" again, render the figure and look at it. Add to your report, under "Repair round 1", what each point changed with its sentence before and after, and the lines of the checks.
