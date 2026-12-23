# The host invokes this policy once per envelope. No payload is read during a dry scan.
def main(command, input):
    m = input["header"]
    kind = m.get("message_type")
    address = m.get("team_address") or {}
    if (m.get("status") not in ["delivered", "reviewing"] or m.get("reply_to") != None or
        m.get("recipient") != input["instance"] or not input["allowed_sender"] or
        address.get("visibility") != "assigned" or not address.get("member_id")):
        return {"status": "skipped"}

    # Only route known versions. Never choose an executable from a message.
    if kind not in [{"package": "project-management", "type": "task.proposal", "type_version": v} for v in [1, 2]]:
        return {"status": "skipped"}
    if input["duplicate"]:
        fail("duplicate delivery")
    if m["status"] == "reviewing" and not (command == "scan" and input["publish"]):
        return {"status": "skipped"}
    if command == "scan" and not input["publish"]:
        return {"status": "eligible"}

    phase = host("receipt")
    if command == "scan" and phase == "done":
        if input.get("follow"):
            host("run", input["provider"], "mr", "discuss")
        return {"status": "reused"}
    if m["status"] == "reviewing":
        return {"status": "skipped"}
    host("read")
    provider = input["provider"]
    if input["publish"]:
        prior = host("run", provider, "mr", "lookup")
        if prior:
            return {"status": "reused", "result": prior}
        if phase not in ["", "model_started"]:
            fail("publication requires reconciliation")

    # Validate before authorizing a model call. An interrupted call is never repeated.
    host("run", "project-management", "proposal", "render")
    if input["recommend"] and not phase:
        host("run", "project-management", "proposal", "recommend")
    draft = host("run", provider, "mr", "preview")
    if not input["publish"]:
        return {"status": "preview", "result": draft}
    result = host("run", provider, "mr", "create")
    return {"status": "reused" if result["reused"] else "created", "result": result}
