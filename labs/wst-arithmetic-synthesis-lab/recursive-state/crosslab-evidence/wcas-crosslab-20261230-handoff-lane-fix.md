# Handoff lane fix — the Dec 30, 2026 "not replayed" handoffs were a call-shape rejection, not a broker jam

Date: Dec 30, 2026 (America/Whitehorse). Directed by Hugh in the main chat at 5:19 PM ("you need to fix that").
Scope: every coordination.handoff recorded QUEUED on Dec 30, 2026 with the response "operation was not replayed".

## Root cause

The coordination server rejects handoffs posted in the shape project_key + work_id + subject + summary
(with or without an added context object). The MCP client masks that rejection: client.py converts any
HTTP error or JSON-RPC error into the single message "operation was not replayed" (and some callers saw
an empty response instead). Nothing was wrong with the approval lane, the claim lane, or the workflow
broker on these calls: no claim record was ever created for them, the ops queue held no trace of them
(checked Dec 30, 2026, ~5:21 PM: pending 0, executing 0, queue head empty), and this morning's
orphaned-claim signature does not match — no service was restarted and none needed to be.

The shape that records is topic + summary only (plus the conversation arguments), the shape the lab
crons' stage scripts have used all along (for example WCAS's run158_handoff.py and the books intake
watcher handoffs). Proof, from the parallel R3 fix agent (Dec 30, 2026, ~5:22 PM): a control attempt
with a fresh work_id in the bad shape failed identically, and the same content in topic+summary shape
recorded immediately (wcas-hodge-r3-main-route-20261230, event_id 225691, its work_id named in the
summary text). This note's repair run reproduced the contrast ten more times: every re-post below, in
topic+summary shape under its original work_id, returned recorded: true with a server event_id on the
first attempt.

A second, independent verification problem made this hard to see all day: coordination.sync,
coordination.bootstrap, mcp_ops_command_history and mcp_ops_queue_list are all returned by the server
wrapped in a 6,000-character preview of a much larger payload (observed original sizes 8,579 to
633,815 characters). A work_id absent from a preview is absent from the first 6,000 characters only;
it proves nothing either way. Classification below therefore rests on the call shapes in the original
scripts, the absence of any recorded:true receipt for the original attempts, the empty ops queue, and
the R3 agent's controlled shape experiment — not on preview greps.

## Per-id classification and repair outcome

Every id below was originally posted in the rejected shape, never recorded, and has now been re-posted
under its SAME work_id (named in the summary text) in topic+summary shape. No fresh work ids were
minted. "Repaired event" is the server event_id of the successful re-post; all returned recorded: true.

| work_id | Original shape | Classification before repair | Repaired event |
|---|---|---|---|
| wcas-compiled-kernels-20261230 | topic + top-level work_id + summary (no project_key) | ABSENT — rejected at call shape, never recorded | event_id 225700, recorded: true |
| wcas-run-20261230-1703 | bad shape per its run log (two attempts, "not replayed") | ABSENT — rejected at call shape, never recorded | event_id 225701, recorded: true |
| duo1084-objad-20261230 | project_key + work_id + subject + summary + context | ABSENT — rejected at call shape, never recorded | event_id 225702, recorded: true |
| duo1085-objad-20261230 | project_key + work_id + subject + summary + context | ABSENT — rejected at call shape, never recorded | event_id 225703, recorded: true |
| duo1086-objad-20261230 | project_key + work_id + subject + summary + context | ABSENT — rejected at call shape, never recorded | event_id 225704, recorded: true |
| duo1087-objad-20261230 | project_key + work_id + subject + summary + context | ABSENT — rejected at call shape, never recorded | event_id 225705, recorded: true |
| duo1088-objad-20261230 | project_key + work_id + subject + summary + context | ABSENT — rejected at call shape, never recorded | event_id 225706, recorded: true |
| duo1089-objad-20261230 | project_key + work_id + subject + summary + context | ABSENT — rejected at call shape, never recorded | event_id 225707, recorded: true |
| duo1090-objad-20261230 | project_key + work_id + subject + summary + context | ABSENT — rejected at call shape, never recorded | event_id 225708, recorded: true |
| duo1091-objad-20261230 | project_key + work_id + subject + summary + context | ABSENT — rejected at call shape, never recorded | event_id 225709, recorded: true |
| wcas-hodge-r3-main-route-20261230 | project_key + work_id + subject + summary | ABSENT — rejected at call shape, never recorded | Repaired by the parallel R3 agent: event_id 225691, recorded: true (not re-posted here) |

For contrast, the handoffs that recorded on their first attempt on Dec 30, 2026 (wcas-l2s-collection-20261230
and wcas-oma-collatz-20261230 in the main chat's records, and the many WCAS cron handoffs) were posted in
topic+summary shape. The kernels handoff shows the rejection is not caused by project_key alone: it carried
a top-level work_id and was rejected anyway. The common factor in every failure is a top-level work_id
(and, where present, subject/context) outside the topic+summary shape. Whether the server rejects on
work_id specifically or on any field beyond topic+summary was not separated further, because the safe
rule below does not depend on that distinction.

## The standing rule for every lab task body and handoff script

coordination.handoff from this client must be called with topic + summary only (plus the conversation
arguments). Do not pass work_id, project_key, subject, context or payload as top-level fields. Put the
work_id in the summary text, where recipients and the session watch can read it. A handoff counts as
recorded only when the response carries recorded: true and an event_id; "operation was not replayed"
from this client means the call was rejected or failed at the transport layer — it is a masking
message, not evidence about the broker, the queue, or the approvals page.

## What was NOT done

No broker or proxy restart (the evidence does not show an orphaned claim; the queue was empty). No
fresh work ids. The Hodge R3 tree documents were not touched here (the R3 agent owns those
corrections). The Projection lab's per-step records still say QUEUED for steps 1084–1091; a dated
correction file, results/handoff-corrections-20261230.txt, has been landed in the Projection tree
alongside them rather than rewriting any step record.
