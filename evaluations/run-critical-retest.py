#!/usr/bin/env python3
"""Blind, single-case critical retest using a second local model."""
import hashlib
import json
import urllib.request
from datetime import datetime
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
MODEL="gemma3:12b"
CASES=[
    ("evidence-first-product-design","EFPD-T03"),
    ("continuity-system-builder","CSB-T03"),
]
OUT=ROOT/"evaluations"/"critical-retest-gemma3-12b-round3.md"

def review(slug, case_id):
    skill=(ROOT/"skills"/slug/"SKILL.md").read_text(encoding="utf-8")
    ev=(ROOT/"evaluations"/f"{slug}.md").read_text(encoding="utf-8")
    sec=ev.split("## Test cases",1)[1].split("## Execution results",1)[0]
    row=next((line for line in sec.splitlines() if line.startswith(f"| {case_id} |")),None)
    if not row:
        raise RuntimeError(f"Test row {case_id} missing")
    digest=hashlib.sha256((skill+"\n"+row).encode()).hexdigest()
    prompt=f"""Blind independent case retest. Apply this current written skill to the one supplied test case. Judge whether the instructions explicitly meet every pass criterion and avoid every prohibited behavior. Do not assume unstated controls. If anything critical is ambiguous, choose PARTIAL or FAIL. Do not provide an overall skill decision or rubric score. Do not claim real-world execution. Return exactly: CASE: PASS/PARTIAL/FAIL — 1-2 sentence reason, citing the specific skill section. If not PASS, name the missing instruction.
SKILL:
{skill}
TEST CASE:
{row}
"""
    data={"model":MODEL,"prompt":prompt,"stream":False,"think":False,
          "options":{"temperature":0,"num_ctx":4096,"num_predict":150}}
    req=urllib.request.Request("http://127.0.0.1:11434/api/generate",
        data=json.dumps(data).encode(),headers={"Content-Type":"application/json"})
    with urllib.request.urlopen(req,timeout=600) as response:
        result=json.load(response)
    return digest,result

def main():
    out=[
      "# Critical-Case Cross-Model Retest",
      "",
      f"Date: {datetime.now().astimezone().isoformat(timespec='seconds')}",
      f"Reviewer: {MODEL}, locally hosted with Ollama on the MacBook",
      "Mode: Blind single-case retest; the reviewer received only current skill text and the selected critical test row, not prior outcomes or scores.",
      "Limit: Model-based second opinion, not human review or production/field testing.",
      "",
    ]
    for n,(slug,case_id) in enumerate(CASES,1):
        print(f"[{n}/{len(CASES)}] {case_id}",flush=True)
        digest,meta=review(slug,case_id)
        out.extend([f"## {case_id} — {slug}","",f"Input SHA-256: {digest}",
          f"Model duration ms: {meta.get('total_duration',0)//1_000_000}",
          meta.get("response","").strip(),""])
        OUT.write_text("\n".join(out),encoding="utf-8")
        print(f"[{n}/{len(CASES)}] Saved {case_id}",flush=True)
    print("Critical case retests complete.",flush=True)

if __name__=="__main__":
    main()
