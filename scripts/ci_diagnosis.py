"""Summarize the jobs JSON from GitHub Actions without printing logs or credentials."""
import json
import sys


def diagnose(jobs):
    if not jobs:
        return ["aucun-job"]
    messages = []
    for job in jobs:
        status = job["status"]
        if status == "queued" and not job.get("runner_name"):
            result = "attente-machine"
        elif status == "completed":
            result = job.get("conclusion") or "inconnu"
        else:
            result = status
        messages.append(result)
    return messages


if __name__ == "__main__":
    payload = json.load(sys.stdin)
    jobs = payload["jobs"]
    if payload.get("total_count", len(jobs)) > len(jobs):
        sys.exit("Réponse paginée incomplète")
    for number, result in enumerate(diagnose(jobs), 1):
        print(f"Job {number} — {result}")
