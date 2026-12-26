-- 023: an event can be part of a larger one (a battle of its war, or of a campaign that is itself part of the war),
-- so a war can list its battles and map their places, and a battle can link back to its war.
-- One parent each: when a source names two (Neville's Cross: the Second War of Scottish Independence and the
-- Hundred Years' War), the closer one goes here and the other in the note. tools/intake.py refuses loops.
alter table events
  add column part_of_id bigint references events(id) on delete set null,
  add constraint events_part_of_not_self check (part_of_id <> id);
create index events_part_of_id_idx on events (part_of_id);
