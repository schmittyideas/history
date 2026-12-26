-- 024: a one-off data fix, approved by Ty on 2026-12-26 as an exception to "never delete data".
-- The fall of the Jin dynasty in February 1234 was entered twice: "Fall of Caizhou and end of the Jin"
-- (mongol-conquest-of-the-jin-1234, kept) and "End of the Jin dynasty" (mongol-conquest-of-jin-1234, removed).
-- inbox/2026-12-26-battlefields-1.yaml first copies what only the second had (Ögedei as commander, two sources, the
-- Song joining late) onto the first. Nothing is deleted unless that has been applied.
with gone as (
  select id, key from events
  where key = 'mongol-conquest-of-jin-1234'
    and exists (select 1 from events k join event_people ep on ep.event_id = k.id join entities p on p.id = ep.entity_id
                where k.key = 'mongol-conquest-of-the-jin-1234' and p.key = 'ogedei-khan')
), people as (
  delete from event_people where event_id in (select id from gone)
), links as (
  delete from source_links where record_type = 'event' and record_key in (select key from gone)
)
select key from gone;
delete from events e where e.key = 'mongol-conquest-of-jin-1234'
  and not exists (select 1 from event_people ep where ep.event_id = e.id);
-- The intake files that name the removed key are left unedited on purpose, as in sql/022. Don't re-send them.
