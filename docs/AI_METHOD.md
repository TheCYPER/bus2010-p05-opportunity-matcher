# P05 AI method record (Sprint 2)

Team 5 · method `ai-embed-1.0.0` · recorded 16 November 2026 · synthetic data only

## What changed from Sprint 1

| | Sprint 1 `ai-assist-0.1.0` | Sprint 2 `ai-embed-1.0.0` |
| --- | --- | --- |
| What it is | Word overlap and a synonym list | Sentence embeddings from the pretrained model `Supabase/gte-small` (384 numbers per text) compared by cosine similarity |
| Real AI? | No, simulated | Yes. Pretrained model, **not trained by us**. Runs in `scripts/generate_seed.mjs` (transformers.js) for stored texts and in the Supabase Edge Function `ai-suggest` for new phrases. Both give the same scores (checked: "agile board hygiene" → Jira 0.8583 in both). |
| Baseline kept | `rules-1.0.0`, editable weights | unchanged, still the default students see |

## Goal and success criteria

Goal: help a student see which open jobs suit what they wrote about themselves, and help the coordinator map free-text skills to the shared vocabulary, without changing who can apply.

1. The AI never changes eligibility (test A1: 0 differences across 36 pairs; live comparison: 0 of 30 labelled pairs).
2. Every AI number is labelled with its model and method version, and every skill suggestion waits for a person (tests A2, A3; coordinator Confirm / Reject in the prototype).

## How it works (bounded)

- **Goal ↔ job meaning.** Cosine of the student's goal text and the job text (title, sector, description, tasks). Converted to a 0–1 fit with the calibration `floor 0.82, ceil 0.90` (set from 67,284 goal × open-listing pairs: median 0.809, 90th percentile 0.844), multiplied by weight 3 interest points. It only reorders jobs within the same eligibility group.
- **Free-text skills.** Cosine of the phrase and each vocabulary term (label plus synonyms). The top 2 terms with cosine ≥ 0.84 are shown as "suggested, unconfirmed" and add at most 0.5 interest points. They never satisfy a requirement. The coordinator confirms or rejects; confirming only sends a note to P01, which owns the profile.
- **Fallback.** If no AI score reaches the page, the method falls back to word overlap and says "simulated fallback". Those results get a different record ID, so they never overwrite a real one.

## CRISP-DM / PMI-CPMAI mapping

| Phase | What we did |
| --- | --- |
| Business understanding | Students write goals and skills in their own words; rules cannot read meaning. Success = criteria above. |
| Data understanding | Shared database: 390 usable student profiles, 178 open listings, 44 skill terms, 23 different free-text skill phrases written by 37 students. Gaps: missing dates, self-declared skills, drafts. |
| Data preparation | One text per object (goal; job title + sector + description + tasks; skill label + synonyms). 1,135 embeddings stored in `ai_embeddings`. |
| Modelling | Pretrained gte-small, cosine similarity, calibrated thresholds; no training. |
| Evaluation | 21 automatic checks; comparison with 30 labelled pairs (below); live checks against the database. |
| Deployment | Prototype reads live scores (`rpc/ai_signals`), new phrases via `functions/v1/ai-suggest`; human confirmation; method version stored with every result. |

## Results

Three synthetic students, top 3 open jobs on the live data:

| Student | Rules baseline | With AI similarity | What changed |
| --- | --- | --- | --- |
| Layla `COOP-B001` (aviation analytics) | OP-208 Airport Operations Analyst · OP-218 Logistics Operations Analyst · OP-027 Logistics Network Analytics | OP-208 · OP-218 · **OP-183 Aviation Data Analyst** | A third aviation job replaces a freight one |
| Arjun `COOP-B004` (ML for city services) | OP-029 Open Data Fellow · OP-019 Software Data Scientist · OP-022 Banking Data Analyst | OP-029 · OP-019 · **OP-194 Civic Data Business Analyst** | A civic-data job replaces a banking one |
| Noura `COOP-B005` (hospital and airport BI) | OP-031 Hospital Operations BI · OP-042 Aviation Data Analyst · OP-103 Airport BI Developer | OP-031 · OP-103 · **OP-175 Clinical Operations BI Developer** | A hospital BI job replaces a general data job |

Comparison with 30 labelled pairs (6 demo students × 5 open demo jobs, 42 comparable pairs). **The labels are provisional: Team 5 wrote them as a stand-in for a coordinator, and they judge interest fit, not hiring.**

| Measure | Rules | AI |
| --- | --- | --- |
| Top suggestion labelled good fit | 33.3% | 33.3% |
| Pairs in label order, full ranking | 71.4% | 71.4% |
| Pairs in label order, interest points only | 89.3% | 92.9% |
| Eligibility changed | – | 0 of 30 |

Reading: the full ranking is the same because "can apply now" always comes first, and the AI only reorders within a group. The interest-only gap is about 1.5 pairs out of 42, too small to claim the AI is better. The simulated word-overlap fallback scored 95.2% on the same pairs, which shows how little six students can tell us.

## Failure, correction and human review

- **Failure:** "customer journey mapping" is suggested as Healthcare operations (0.856) and Supply-chain analytics (0.850), both wrong; it means UX research. "kanban ticket triage" is right (Jira) but scores only 0.806, below the threshold.
- **Correction:** suggestions never change a profile on their own; the coordinator rejects the wrong one. Next step (data preparation): add "customer journey" to the synonyms of `SK-UX-01` and "kanban" to `SK-JIRA-01`, re-embed, and re-run the comparison.
- **Correction applied (23 Nov, Sprint 3):** the live vocabulary was extended. `SK-UX-01` gained "customer journey", "customer journey mapping", "user journey" and "usability research"; `SK-JIRA-01` gained "kanban", "kanban board" and "ticket triage". The two skill vectors were re-embedded, and method record `ai-embed-1.1.0` was registered. The change had no migration file until 4 Dec (`supabase/migrations/20261123182718_sprint3_synonyms.sql`).
  - Effect, re-checked on 4 Dec: "kanban ticket triage" now reaches Jira at 0.859, so it is suggested. "customer journey mapping" now reaches UX research first, at 0.883, although Healthcare still follows at 0.856. None of the other 21 free-text phrases changes its suggestions.
  - **Open issue:** the pages still label live AI scores `ai-embed-1.0.0`, and every stored AI result is `ai-embed-1.0.0`, computed with the 16 Nov vocabulary. For four students (COOP-B004, B173, B284, B357), a recomputed AI ranking differs slightly from the stored one. Results are meant to be immutable, with an ID that depends on the method version. So the right fix is to label the AI method `ai-embed-1.1.0` in the engine and store its results as new rows, not to edit 1.0.0. This is planned after the 8 Dec demo.
- **Human review step:** the coordinator confirms or rejects every skill suggestion; P01 decides whether the profile changes; P06 verifies the skill; a person at the co-op office confirms every placement.

## Limits

Six labelled students is far too few; labels are ours, not a coordinator's; gte-small is an English model and has not been checked on Arabic text; scores sit in a narrow band (most between 0.78 and 0.86), so the thresholds matter and should be revisited with real labels.
