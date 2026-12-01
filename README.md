# Pauhu Spec-Driven Development

Spec-driven development method: numbered specs, checkable criteria, tests that name them. Free developer key via GitHub.

This repository is a base pack: the open method in [METHOD.md](METHOD.md), plus everything an AI coding assistant needs to connect to the Pauhu demo backend over MCP. Fork it and build your own expansion pack.

## Quickstart

1. Get a free Pauhu developer key by signing in with GitHub at https://api.pauhu.dev/v1/dev/github/start (terms: https://pauhu.dev/developer-terms/). Free, 90 days, 50 requests a day (reset 00:00 UTC), at most 5 a minute.
2. Set it in your own environment: `export PAUHU_DEV_KEY=...`
3. Run one example: `bash examples/quickstart.sh`, `node examples/quickstart.mjs` or `python3 examples/quickstart.py`. Without a key, each stops and says where to get one.
4. To connect an AI assistant, use `examples/mcp-config.json` or `server.json`. Instructions for agents are in [AGENTS.md](AGENTS.md).

## The Method

[METHOD.md](METHOD.md) is a step-by-step method you can run with your own tools, with checkable acceptance criteria and what each check does and does not prove.

## Utensils

Empty templates and checks for the files the method names. Each check prints PASS, FAIL or SKIP and exits 1 only on FAIL. SKIP means the record has no entries yet, so nothing was verified; on an empty template a PASS means there was no record to fail, not that the work was done. A check proves record format and links, not that the method is complete, and it never runs a test or reads a served copy. The checks prove the links are present and consistent; they do not prove the tests are good tests or the specification complete.

- `requests.md`: one line per request id with its intent, requester and date (header only).
- `spec.md`: numbered sections, each with a version, its requirement ids and acceptance criteria (section template).
- `tests/TEMPLATE.md`: one test record naming its criterion, section and request.
- `trace/TEMPLATE.md`: the trace report per commit, with gaps listed.
- `reviews/TEMPLATE.md`: one review per commit with the sections checked and a SHIP or REVISE verdict.
- `changes.log`: one line per specification or code change, with its section version (header only).
- `checks/check-requests.sh`: fails a request with a bad id, a repeat, a blank requester or a bad date.
- `checks/check-spec.sh`: fails a section with no whole-number version, no requirement ids, no criteria, or an unknown request id.
- `checks/check-trace.sh`: fails a criterion with no test, or a test naming a criterion that spec.md does not list.
- `checks/check-reviews.sh`: fails a review with no SHIP or REVISE verdict, no sections checked, or a producer reviewing itself.
- `checks/check-changes-log.sh`: fails a change line with no section, a version that is not whole, or a bad date.
- `checks/check-trace-report.sh`: fails a trace report with no commit id or a blank count line.
- `.github/workflows/checks.yml`: runs every script in `checks/` on push.

## The Pauhu Menu

This repository is one item on [the Pauhu Menu](https://github.com/pauhu), which lists every Pauhu repository and the developer key terms in one place.

## Build Your Own Expansion Pack

Fork this base pack and add your own tools; see [EXTENDING.md](EXTENDING.md). Keep the LICENSE and NOTICE files.

## Licence

METHOD.md is licensed under CC BY 4.0, with credit to Pauhu Ltd. Every other file in this repository, including code, configuration, README.md, AGENTS.md and llms.txt, is licensed under the Apache License 2.0 ([LICENSE](LICENSE), [NOTICE](NOTICE)).

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd.
