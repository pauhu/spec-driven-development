# Spec-Driven Development: An Open Method

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd. Free to use, copy and adapt under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with credit to Pauhu Ltd.

A practical method for building software from a written specification, where every requirement can be checked by a test
and every test points back to the requirement it proves. It works for people, for coding agents or for both. The
specification is the source of truth. The code is checked against it.

## The method

Work through the steps in order. When behaviour changes, the specification changes first, and the change goes through the
same steps again.

## 1. Write the request

Write the change as one short request with an id, for example `REQ-7: a user can download their own invoices and no one
else's`. Record who asked and when.

Accept when:

- the request has an id, one sentence of intent and a named requester;
- the request does not mix two unrelated changes.

## 2. Write the specification in numbered sections

Each section names the requirement ids it serves. Each section ends with acceptance criteria that a test can check. A
criterion must say what goes in, what comes out, and what must not happen.

Accept when:

- every criterion can be turned into a test without a person deciding what it means;
- a script finds no section with a requirement id that does not exist.

## 3. Write the failing tests

Turn each acceptance criterion into at least one test. Each test names its specification section. Run the tests against the
current code. The new tests must fail, and they must fail because the behaviour is missing, not because of a typing error.

Accept when:

- every criterion has at least one test, and every test names a section;
- the failure output is saved with the request id.

## 4. Implement against the specification

Write the code to make the failing tests pass. Do not add behaviour that no criterion asks for. If a useful extra is found,
it becomes a new request under step 1.

Accept when:

- the diff contains no behaviour that no criterion names;
- every test that was failing now passes, and no earlier passing test has broken.

## 5. Trace both ways

A script maps each criterion to its tests and each test to its section and request. The build fails on any gap: a criterion
with no test, a test with no section, or a section with no request.

Accept when:

- the trace script runs on every build and fails on a deliberately removed test;
- the trace report is saved with the commit id.

## 6. Review against the specification

A reviewer reads the diff against the specification sections, not against personal taste. The review asks four questions for
each section: is the criterion met, is it tested, is anything beyond it added, and is anything in the spec now wrong. The
reviewer gives SHIP or REVISE with file:line findings.

Accept when:

- the review file names the sections checked and the verdict;
- a finding that the spec is wrong is raised as a spec change, not fixed silently in the code.

## 7. Change the specification first

When behaviour must change, edit the specification section first, with the new criteria and a new version number. The
tests are then changed to match, and the code follows. A code change with no matching specification change is rejected.

Accept when:

- each specification section has a version number and a change note;
- a change log shows every code change with its section version.

## What each check proves and does not prove

- The trace check proves every criterion has a test and every test has a section. It does not prove the tests are good
  tests.
- The failing-first step proves the tests can detect the missing behaviour. It does not prove they catch every fault.
- The passing run proves the code meets the tests that exist. It does not prove the specification is complete.
- The review proves a reader checked the diff against the sections. It does not prove the reader found every defect.
- The version log proves each change was recorded against a section version. It does not prove the criteria were the right
  ones.

## Done means

Done means: every request has an id, every specification section lists its requirements and acceptance criteria, every
criterion has a test that was seen to fail first and now passes, the trace check passes on the commit, a reviewer said SHIP
against the sections, and the specification version matches the code. A feature that works in a demo but has no trace back
to a requirement is not done.

## Files to keep in the repo

    requests.md       one line per request id
    spec.md           numbered sections, each with requirement ids and criteria
    tests/            tests, each naming its specification section
    trace/            the trace report, saved per commit
    reviews/          one review file per commit, with verdict and findings
    changes.log       one line per specification or code change, with its version

## Using Pauhu with this method

Pauhu is a modular AI system whose parts fit this method. It does not write the specification for you, and it does not
replace the trace and the review. Where a part supports it, an answer carries a source citation, its version date, the time
it was retrieved and a receipt. Those records help you trace where a standard or a source came from. They do not prove the
specification complete or the code correct.
