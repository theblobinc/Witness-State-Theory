"""T45.14 (Rev 55): the witness-memory stack-level run.

F54.15 / S54.2: Sec. 11.6.165 ran the witness-memory experiments at
protocol level only and expressly did NOT claim a run against the
prod4 wst-memory-stack copy; the stack-level run was its remainder.
That run was in fact executed during the Rev 54 cycle (campaign STATE,
run 2026-12-20 09:41 MST): after the copy and its DUO/witness suites
were located read-only, the copy's own pinned requirements were
installed into .pylibs-t4514 inside the copy and the named pytest set
passed in full.  T45.14 therefore closes by receipt verification --
the same branch T45.13 took -- not by re-execution: re-running a
completed, receipted run would duplicate evidence, not add any.

Verified here, live on the chapter source, FRONTIER_PASS54.md, and
the campaign STATE.md receipt record:
- Sec. 11.6.165 states the protocol-level scope and the not-claimed
  fence for the stack-level run (the stale status this item closes).
- F54.15 names the remainder exactly: the stack-level run against
  the prod4 wst-memory-stack copy.
- The STATE receipt record carries the prep (copy present, suites
  located, PIN dedicated to the campaign), the environment (the
  stack's own, NOT the WST declared environment), the three failed
  collection attempts with their missing modules, and the successful
  job 20261220T165252Z-41689f549b: 172 passed in 9.82s, PYTEST_RC=0.
- Sec. 11.6.176 records the closure at exactly that strength: stack-
  level corroboration of S54.2, not a WST gate receipt.

Code layer: plain 0 under the declared code-layer exemption.
"""
# WST-BINDING: Proposition 11.6fz
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
# Location-independent STATE resolution (Rev 55 gate repair, 2026-12-24,
# following the Rev 53 gate-repair pattern): the shard runner executes
# suites from an isolated copy of the work tree, where the
# rev-campaign/ sibling path does not exist (the Rev 55 gate run on
# prod3 failed this suite with FileNotFoundError: '/rev-campaign/
# STATE.md'). Prefer the bundled snapshot in verification/ itself;
# fall back to the campaign-tree layouts used by local runs.
import os
_CANDIDATES = [
    Path(os.environ["WST_CAMPAIGN_STATE"])
    if os.environ.get("WST_CAMPAIGN_STATE") else None,
    HERE / "CAMPAIGN_STATE_SNAPSHOT55.md",
    ROOT.parent.parent / "rev-campaign" / "STATE.md",
    ROOT / "rev-campaign" / "STATE.md",
]
STATE = next((p for p in _CANDIDATES if p is not None and p.exists()),
             _CANDIDATES[2])
CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


def section(text, prefix):
    m = re.search(r"^## " + re.escape(prefix) + r"\b.*$", text, re.M)
    if not m:
        return None
    rest = text[m.end():]
    nxt = re.search(r"^## ", rest, re.M)
    return rest[:nxt.start()] if nxt else rest


CH = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
FP = (ROOT / "FRONTIER_PASS54.md").read_text()
ST = STATE.read_text()

s165 = section(CH, "11.6.165")
check(s165 is not None, "Sec. 11.6.165 present")
check("Proposition 11.6fp" in s165, "11.6.165 carries Prop. 11.6fp")
check("is NOT claimed here" in s165, "11.6.165 fences the stack-level run as not claimed")
check("at protocol level" in s165, "11.6.165 scope is protocol level")

f5415 = [ln for ln in FP.splitlines() if ln.startswith("- F54.15")]
check(len(f5415) == 1, "exactly one F54.15 line")
check("stack-level run against the prod4 wst-memory-stack copy" in f5415[0],
      "F54.15 remainder is the stack-level run")
check("queued with the Rev 54 gate" in f5415[0], "F54.15 remainder was queued with the Rev 54 gate")

check("STACK-LEVEL RUN DONE (172 passed" in ST, "STATE records the stack-level run as done")
check("20261220T165252Z-41689f549b" in ST, "STATE carries the successful job id")
check("172 passed in 9.82s, PYTEST_RC=0" in ST, "STATE carries 172 passed / PYTEST_RC=0")
check("20261220T163314Z-0ce2ab8cb3" in ST, "STATE carries the copy-location prep job")
check("wst-memory-stack copy PRESENT" in ST, "STATE prep: stack copy present on prod4")
check("test_duo_" in ST and "test_witness_chain_bridge.py" in ST,
      "STATE prep: DUO/witness suites located")
check(".pylibs-t4514" in ST, "STATE records the in-copy environment directory")
check("the STACK's own environment, not the WST declared environment" in ST,
      "STATE fences the run's environment as the stack's own")
check("ModuleNotFoundError: xavi_memory" in ST, "STATE attempt 1: xavi_memory missing")
check("ModuleNotFoundError: httpx" in ST, "STATE attempt 2: httpx missing")
check("psycopg" in ST, "STATE attempt 3: psycopg missing")

s176 = section(CH, "11.6.176")
check(s176 is not None, "Sec. 11.6.176 present")
check("Proposition 11.6fz" in s176, "11.6.176 carries Prop. 11.6fz")
check("172 passed" in s176, "11.6.176 records the passed count")
check("41689f549b" in s176, "11.6.176 cites the job identifier suffix")
check("not a WST gate receipt" in s176, "11.6.176 fences the evidence as not a gate receipt")
check("closes by receipt" in s176, "11.6.176 closes T45.14 by receipt")


def accepts(rec):
    if set(rec) != {"format", "stack_run_executed", "pytest_passed",
                    "job_id_suffix", "stack_own_environment",
                    "wst_gate_receipt", "rerun_in_rev55",
                    "t45_14_closed_by_receipt"}:
        return False
    return (rec["format"] == "wst-witness-memory-stack-rev55-v1"
            and rec["stack_run_executed"] is True
            and rec["pytest_passed"] == 172
            and rec["job_id_suffix"] == "41689f549b"
            and rec["stack_own_environment"] is True
            and rec["wst_gate_receipt"] is False
            and rec["rerun_in_rev55"] is False
            and rec["t45_14_closed_by_receipt"] is True)


HONEST = {"format": "wst-witness-memory-stack-rev55-v1",
          "stack_run_executed": True,
          "pytest_passed": 172,
          "job_id_suffix": "41689f549b",
          "stack_own_environment": True,
          "wst_gate_receipt": False,
          "rerun_in_rev55": False,
          "t45_14_closed_by_receipt": True}
check(accepts(HONEST), "honest record accepted")
FORGED = []
for k, v in [("stack_run_executed", False), ("pytest_passed", 173),
             ("job_id_suffix", "41689f549c"), ("stack_own_environment", False),
             ("wst_gate_receipt", True), ("rerun_in_rev55", True),
             ("t45_14_closed_by_receipt", False)]:
    r = dict(HONEST); r[k] = v; FORGED.append(r)
r = dict(HONEST); r["extra"] = 1; FORGED.append(r)
r = dict(HONEST); del r["pytest_passed"]; FORGED.append(r)
r = dict(HONEST); r["format"] = "wst-witness-memory-stack-rev55-v2"; FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged rejected: %s" % (set(r.items()) ^ set(HONEST.items())))

print(f"CHECKS={CHECKS} FORGED_REJECTED={len(FORGED)}")
print("WITNESS_MEMORY_STACK_REV55_OK run_executed=True passed=172 gate_receipt=False closed_by_receipt=True")
