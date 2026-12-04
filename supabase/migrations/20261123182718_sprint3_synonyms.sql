-- Records a change made directly on the live project on 23 Nov 2026, 18:27 UTC (Sprint 3), which had no
-- migration file at the time. Re-running it changes nothing.
--   * SK-UX-01 gained "customer journey", "customer journey mapping", "user journey", "usability research";
--     SK-JIRA-01 gained "kanban", "kanban board", "ticket triage" (the two known AI misses in docs/AI_METHOD.md).
--   * The two skills' gte-small vectors in ai_embeddings were re-embedded from the new texts (by script;
--     vectors are not repeated here).
--   * Method record ai-embed-1.1.0 was registered. No results are stored under it yet: the stored AI results
--     are ai-embed-1.0.0, computed with the 16 Nov vocabulary. See docs/AI_METHOD.md.
-- A database rebuilt from supabase/seed still gets the 16 Nov vocabulary, because seeds run after migrations.
update public.skills
   set synonyms = array['user research','usability testing','interviews','personas','customer journey','customer journey mapping','user journey','usability research']
 where skill_id = 'SK-UX-01';
update public.skills
   set synonyms = array['jira','agile board','sprint board','scrum board','tickets','issue tracking','kanban','kanban board','ticket triage']
 where skill_id = 'SK-JIRA-01';
