# P05: AI Matching and the Shared Database (S1-Team 5)

**Team:** Alghala Almansoori (Scrum Master), Che Liu (Product Owner), Maha Abdulla (data), Leonard Jiang Mingming (interface), Yonghan Yang (testing, Scrum of Scrums liaison)

**Objective:** AI-assisted internship recommendations that can be explained. Every student gets one of three answers for every open internship (Can apply, One thing to do, Not now), each with a reason. Rules decide who can apply, the AI only orders the list, and a person approves every placement.

**Hand-off:** P05 hosts the shared BUS2010 database (392 students, 209 published jobs) and the read client the app's pages use. P01, P03 and P06 read from it.

## Key user stories

**US1.** As a co-op student, I want to see which internships I can apply to now, why, and the one thing to do for the rest, so that I spend my time on applications that can succeed.  
Acceptance criteria:
- Only three answers (Can apply, One thing to do, Not now), each with an icon and a word.
- Every reason names the data it used.
- A closed internship never shows as open.
- Check: Layla (COOP-B001) can apply to 30 jobs and 15 need one thing, read live from the shared database.

Status: done, live.

**US2.** As a student whose profile Team 1 (P01) created, I want AI-ranked internships with reasons straight away, so that I do not wait for P05 to prepare my data.  
Acceptance criteria:
- The AI uses the real model (gte-small), not a fallback.
- New goal text is scored live.
- The AI only changes the order, never who can apply.
- Check: Mira (COOP-P001, created by Team 1) can apply to 16 jobs and 29 need one thing; her goal was scored live against 351 job versions.

Status: done, live.

**US3.** As the co-op coordinator, I want to check any result and answer a student's question about it, so that every match can be explained.  
Acceptance criteria:
- Match checks shows each requirement, its evidence, and the profile and job versions the result used.
- Outdated stored results are flagged.
- A reply is saved to the shared database (for the practice student COOP-Z001 until there is real sign-in).
- Check: 25 student questions, each linked to the result it is about.

Status: done, live (replies switched on at the host on 6 Dec).

## Impediment and mitigation

| Field | Detail |
|---|---|
| ID | IMP-P05-01: P05 could not read other teams' student data (Sprint 2, resolved in Sprint 3). Team 1 logged the same issue as IMP-P01-01. |
| Description | Team 1's app kept its own records: other field names, 14 skill IDs against the shared 44, and the same internship ID (OP-026) meant a different job. |
| Impact | No recommendations for students created in another module; P01 and P05 could not start integration tests. |
| Owner | P01 and P05 integrators. |
| Resolution | The shared database as the data contract: one owner per table, a written field mapping, a guide whose examples were run, and one read client for every page of the app. |
| Escalation | Detected 16 Nov at the first cross-team handover. The Scrum of Scrums merge plan scheduled the read client for 28 Nov to 4 Dec; P05 delivered it on 23 Nov. |
| Retrospective | Every database change is now a numbered migration with a reason, and every open question has one owner and a date. Next time: agree the app and its look on day one, and give every dependency an owner and a date. |

## Links

- Live app (P05): https://ipp-coop-preview.noel-clara.workers.dev/matches (Student) and /p05/coordinator (Admin, Match checks)
- Code: github.com/ipp-coop-2026/ipp-coop (P05 module: pull requests #4, #6, #7, #21 and #22). Database, engine and prototype: github.com/TheCYPER/bus2010-p05-opportunity-matcher
