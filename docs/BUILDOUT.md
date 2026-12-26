# History build-out plan (cloud session credits)

> **Status, 2026-12-26: finished.** All six items in the queue are done, and the cloud credits this plan was sized against expired on 4 November 2026. Any large run now draws on Ty's weekly plan allowance, so don't start one unless Ty asks for it, and give a rough size first. The budget, stop rule and queue below are kept as the record of how the run was planned. Still in use: What to capture for each ruler, the lessons, the calibration figures (for estimating a new run) and How to run it.

Decided with Ty on 2026-10-07. A large, verified expansion of the database, run in Claude Code cloud sessions on Ty's **cloud session credits** (they expired at 11:59 PM PST on 4 November 2026). Read `CLAUDE.md` first: every rule there applies here.

## The one hard rule: don't touch Ty's weekly allowance

Ty has more important work that needs his weekly Claude usage. The cloud credits are spent first; **once they run out, cloud sessions start drawing on Ty's weekly plan, and that must not happen.**

- **Credit balance:** $248 at the start of the 2026-10-08 session (Ty reads it from his billing page; Claude cannot see it). Size the work to about **70% of the credit**, leaving room in case cloud credit isn't charged exactly at API rates.
- **Cost guide** (API rates, Claude Opus 5.5): about $1.50–3.50 per million tokens for this kind of work, most of it re-read context at the cached rate. A verified ruler costs about 8,000–10,000 tokens all in (research, checking, intake, preview, PR). So 100 rulers ≈ 1M tokens ≈ $2–4.
- **Stop rule:** if you can read plan usage (a usage tool showing weekly %), note the weekly figure before starting. If it rises by more than 2 points, the credit has run out: finish or close any open PR cleanly, write the summary, and stop all work. If you can't read usage at all, stay within the work caps below and stop when they're done.
- No extra usage: it's off on Ty's account, and it stays off.

## The queue, in order

Do them in this order. Each is a GitHub issue on Project 1. Within each, go in order of importance (oldest and most central first), so stopping early still leaves something useful. Up to about 150 preview rows per batch (raised from 60–80 on 2026-10-11) (one intake file and one PR per batch).

| # | Build-out | Issue | Rough size | Notes |
|---|---|---|---|---|
| 1 | **English monarchs, 1066 to today** | #15 | ~40 people, ~0.4M tokens | Every King and Queen of England, then Great Britain and the United Kingdom, with reigns (`realm: England` until 1707, then `Great Britain`, then `United Kingdom` from 1801; add the realms), consorts where notable, coronations, plus their places and events (see What to capture). Edward the Confessor to Henry III and Stephen are already in: reuse their keys. Ty's Obsidian has a "Royalty timelines" note for most of them; cloud sessions can't read it, so use Wikipedia (List of English monarchs, List of British monarchs, each article). Run this first to measure cost (see Calibrate). |
| 2 | **Europe's big thrones, 1000–1500** | #31 | ~200 people, ~2M | France, the Holy Roman Empire, the Papacy (~90 popes: do it last, possibly in its own batches), Castile and León, Scotland, Byzantium. Many 1000-era holders are already in from the world-in-1000 batch: reuse their keys. |
| 3 | **Indian rulers, 1000–1600** | #32 | ~100 people, ~1M | Ty asked for India before East Asia. Cholas, Western Chalukyas and Hoysalas, Palas and Senas, the Delhi Sultanate (all dynasties), Vijayanagara, the Bahmanis, Rajput kingdoms (Chauhans, Mewar), the Mughals to Akbar. Key battles: Tarain 1191, Panipat 1526, Talikota 1565. Region: South Asia. |
| 4 | **East Asian dynasties, 1000–1600** | #33 | ~150 people, ~1.5M | Song, Liao, Jin, Yuan, Ming; Japan's emperors plus the Kamakura and Ashikaga shoguns and the Hōjō regents; Goryeo and Joseon; Đại Việt. Region: East Asia, Southeast Asia for Vietnam. |
| 5 | **Ottoman sultans and the Seljuks of Rum, 1077–1600** | #133 | ~20 people, ~0.3M | Added 2026-10-11. Seljuk Sultanate of Rum (Suleiman ibn Qutulmish to Kaykhusraw II), the Ottoman sultans from Osman I to Murad III, and their key battles (Kosovo 1389, Nicopolis 1396, Ankara 1402, Varna 1444, the fall of Constantinople 1453 with Mehmed II added, Mohács 1526, Lepanto 1571). Realms "Ottoman Empire" and "Sultanate of Rum", region Middle East and North Africa. Runs before item 6, which needs these rulers. |
| 6 | **The world, century by century (1100–1500), with maps** | #34 | ~200 people, ~2M | Repeat the world-in-1000 build for 1100, 1200, 1300, 1400 and 1500, reusing everyone the earlier build-outs added. Add the border snapshots to `data/maps/` (see CLAUDE.md, Maps) with `index.json` names and capital `points`. This is the only item with a site-side change; keep it to the data files and `index.json`. |

## What to capture for each ruler

Added by Ty on 2026-10-08. For every ruler, not just the reign:

- **The person and their title:** life dates, reign, notable consorts, coronation (as an event).
- **Places:** look for references to significant locations (places) and buildings that they built, or in which significant events took place. Add each as a `places` record with its `kind` (castle, abbey, cathedral, palace, battlefield, city, …), coordinates, `founded` / `ended`, `built_by` and `visitable`. Include where they were born, crowned, died and buried, as `moments` linked to those places.
- **Events:** the significant events of their life and reign (battles, treaties, rebellions, coronations), each with a place where the source gives one, the people involved, and a prominence rating.

The same rules apply as everywhere else: cite a source for every new place and event, check each fact against the article, and leave out anything that can't be confirmed. Only keep places and events that matter to the ruler's story, not every place the article mentions. The extra work makes each ruler more expensive (estimated 30–50% more tokens), so measure it in the first build-out (see Calibrate).

Ty said "do it all". The whole queue is roughly 700 people and ~7M tokens (likely $10–25 at API rates, but anywhere from $5 to $50), so it only all fits if the credit is large enough. If it isn't, stop where the credit cap says and leave the rest Ready on the board.

## Calibrate after the first build-out

When #15 is merged: note the tokens used and, if readable, how much the weekly % or credit moved. Work out the cost per person, then check that the next item fits the remaining budget before starting it. Record the figures in the summary.

## Calibration: item 1 (English monarchs), 2026-10-08

- Cost: **about $9** ($248 to $239, read by Ty) for about 64 new people plus their places, events, reigns and discrepancies, in 4 batches and a city back-fill. That is about **$0.14 per person**, all in, roughly five times the original reigns-only estimate, because places and events are now captured too, and because of the setup problems below.
- Budget after item 1: about $165 of the 70% cap remains. The rest of the queue (~650 people) should cost roughly $90–130 at this rate. Re-check the rate after item 2.

## Calibration: item 2 (Europe's big thrones), 2026-10-08

- Added **182 people** (France 22, Holy Roman Empire 24, Castile and León 21, Scotland 24, Byzantium 31, Papacy 60), 221 title rows and 66 discrepancies, in 7 data PRs (#57, #58, #59, #60, #66, #68, #70) plus a coverage backfill (#71). The 6 realms took one agent each (Papacy two).
- Tokens: the 7 research agents used **about 2.45M** (measured). The main session's share is not measured; roughly 0.4-0.5M. So about **2.9M tokens, or about 16,000 per person** (item 1 was nearer 10,000), because every ruler also has places, moments and events. Credit used: not readable from here; Ty to read the billing page.
- Batches ran 160-200 preview rows (the guide then said 60-80; it is now about 150). They were still clean, so one PR per realm was kept; splitting would have made the second half depend on places from the first.
- Pace: about 1 article per 15-60 seconds is what Wikipedia allowed; downloads, not research, set the pace.

## Lessons from item 2

- **`tools/wiki.py`** (PR #56) replaces the shell loop for downloads: serial, a proper User-Agent, waits for `Retry-After`, records the revision ID. Run it detached (`setsid nohup ... &`): a background job started the plain way died when the tool shell restarted. Quote or avoid titles with brackets in shell lists; use a file of titles with `xargs -a`.
- Check each downloaded file's first lines: some titles land on a disambiguation page (Adolf of Nassau).
- Agents write the file; the main session runs the preview, fixes warnings (a discrepancy needs two claims), decides judgement calls (here, `disputed` was dropped from the Western Schism popes because the rival line was not entered) and merges one PR at a time, waiting for `Intake apply` each time.
- New rule mid-run: `coverage` on every person. Backfill with a small update-only intake rather than reopening merged files.

## Calibration: item 3 (Indian rulers), 2026-10-09

- Added **68 people** (South 36, North 32), 68 title rows, 32 places, 52 events, 44 discrepancies and 17 realms, in 2 data PRs (#78, #79), one agent each.
- Tokens: the two research agents used **about 0.85M** (measured, plus a short resumed run). The main session's share is not measured; roughly 0.2-0.3M. So about **1.1M tokens, or about 16,000 per person**, the same as item 2. Credit used: not readable from here.
- Batches ran 180-230 preview rows. Still clean.

## Lessons from item 3

- Wikipedia titles for Indian rulers are irregular (Kulothunga_Chola_II, Vishnuvardhana, Vijaya_Sena, Jayasimha_Siddharaja, "Kumarapala_(Chaulukya_dynasty)"). `tools/wiki.py` reports a missing page as FAILED; check the log for failures and wrong articles (a satrap, a disambiguation page) before launching agents, and tell the agent which files to skip.
- When two batches run in parallel, split places by region in the brief and check for overlapping keys before the previews (there were none).
- Dates the article does not give (a reign length only) are not turned into years: the person is kept, the title row is left out.

## Calibration: item 4 (East Asian dynasties), 2026-10-11

- Added **120 people** (Song/Liao/Jin 27, Mongols/Yuan/Ming 21, Japan 29, Korea 22, Vietnam/Khmer/Pagan 21), 122 title rows, 52 places, 113 events, 103 discrepancies and 13 realms, in 5 data PRs (#141/#142, #144, #148, #149, #150), one agent each.
- Tokens: the five research agents used **about 1.41M** (measured). The main session's share is not measured; roughly 0.4M. So about **1.8M tokens, or about 15,000 per person**, close to items 2 and 3. Credit used: not readable from here.
- Batches ran 130-195 preview rows. One apply failed (see below); the rest were clean.

## Lessons from item 4

- **A life moment's `year` is an integer.** Batch A's first send put full dates in four "died" moments; the preview accepted them and the apply failed partway (the apply is not transactional). Fixed forward in #142 by re-sending the file with years; the preview now rejects it (#146). The brief for later agents now says it up front.
- Re-sending a partly applied file is safe (records are keyed) and the preview then shows what is left to add and what is already there.
- **Do not turn a derived age or general knowledge into a title start.** Agents proposed start years the articles did not state (Hōjō Tokiyori and Takatoki); those title rows were left out and listed as gaps. A discrepancy needs two different claims; an explanation of a lunar-year crossing is not one.
- **Assign shared places per batch in the brief** (Kaifeng, Hangzhou and Beijing to the Song batch; the Mongol invasions of Japan to the Japan batch; those of Korea to the Korea batch) and merge in that order, so later previews can reference earlier keys. There were no collisions.
- Wikipedia titles for Chinese, Japanese and Vietnamese rulers are irregular (a redirect to "Emperor Yingzong of Ming", "Zhao Bing" for Emperor Bing); check the first line of every downloaded file. Do not `pkill -f` a pattern that appears in your own command line: it kills the shell.

## Calibration: item 5 (Ottoman sultans and the Seljuks of Rum), 2026-10-11

- Added **22 people**, 23 title rows, 12 places, 17 new events (plus 4 link-only updates), 25 discrepancies and 3 realms, in 1 data PR (#163), one agent.
- Tokens: the research agent used **about 0.32M** (measured). The main session's share is not measured; roughly 0.1M. So about **0.4M tokens, or about 19,000 per person**: a little higher per person than items 2-4, because the Ottoman articles are long and the batch is one small agent run.
- The preview was clean first time (the moment-year check from #146 and the rules in the brief held).

## Lessons from item 5

- A realm that other batches already touch (Timur, Manzikert, Ankara, 1453) is mostly **link-only updates**: add the people to the existing event key rather than defining a new event.
- Tell the agent to check existing keys in the sibling batch files before using one (the Byzantine emperors, Pius V, Philip II, Sigismund all resolved).

## Calibration: item 6 (the world century by century, with maps), 2026-10-11

- Added **133 people**, 159 title rows, 74 places, 49 events (38 new, 11 link-only), 51 discrepancies and 42 realms, in 5 data PRs (#169, #170, #175, #176, #177), one agent each, plus the maps PR (#168): four border snapshots and the realm-to-map-name mapping. No site code changed.
- Tokens: the five research agents used **about 1.38M** (measured). The main session's share is not measured; roughly 0.4-0.5M. So about **1.8M tokens, or about 13,500 per person**, lower than items 2-4 because each ruler needed only their reign, a few events and few places. Credit used: not readable from here.
- Batches ran 110-170 preview rows. The maps PR was checked in the real Year view at 375px in both themes.
- To list realms with rulers near a snapshot year but none at it (the gaps), run this against the History database:
  `with y(year) as (values (1100),(1200),(1300),(1400),(1500)), r as (select distinct realm from titles where start_year<1600) select y.year, string_agg(r.realm, ', ' order by r.realm) from y cross join r where not exists (select 1 from titles t where t.realm=r.realm and t.start_year<=y.year and coalesce(t.end_year,2100)>=y.year) and exists (select 1 from titles t where t.realm=r.realm and t.start_year<=y.year+60 and coalesce(t.end_year,2100)>=y.year-60) group by y.year order by y.year;`

## Lessons from item 6

- **Plan the rulers first.** Item 6 had no list of people: each snapshot year got a ruler plan (Wikipedia title, realm, title wording) written from what the maps draw and what the database lacked, and the agents verified every reign against the article. Check the plan's titles against the downloads before launching: about one in ten needed an alternate title (Kulothunga-style spellings, "Aimery of Cyprus", "Hans, King of Denmark").
- **Maps:** process new snapshots with the same recipe (round to 3 decimals, drop repeats, keep four properties; drop shapes left with fewer than four points) and check every mapped name exists on some snapshot. The source's labels are not ours (its 1200 Egypt is "Fatimid Caliphate"): map the realm that really ruled to the label the map uses.
- **Title wording follows the person's real rank** (Count of Sicily, Voivode of Wallachia, Prince of Moscow), not the plan; a realm may carry several wordings (Poland, Moscow).
- **A life moment needs a place.** Two batches (1400, 1500) each had one "born" moment with a year and no place; the preview caught both. Tell agents: no place in the article, no moment.
- **`xargs` treats an apostrophe as a quote** (Al-Musta'li, Na'od): feed titles with `xargs -d '\n'`. A download list that dies silently leaves the next agent waiting.
- **The apply queue is shared.** The 1200 apply took 44 minutes because other sessions' large painting batches were ahead of it; preview dependent batches only after the previous apply is `completed`, and check the run list before assuming a hang.
- Agents tend to propose estimated starts for rulers whose articles give none (Narasimha Raya II, Huayna Capac, Vitale Michiel I, Henry of Portugal): the rule held, the person is kept and the title left out, and the gap is listed.

## The queue is finished

Items 1 to 6 are done (English monarchs, Europe's big thrones, Indian rulers, East Asian dynasties, the Ottoman sultans and the Seljuks of Rum, the world century by century). What remains is the gaps items on the board (#72, #80, #151, #164, #178).

## Lessons from item 1

- **Wikipedia:** research agents' WebFetch could not reach `en.wikipedia.org`, even with network access set to Full (curl could). Download the articles first with `curl` from the main session, saved as plain text, then have the agents read the local copies. Use the MediaWiki API (`action=query&prop=extracts&explaintext=1`) with a descriptive `User-Agent`; it rate-limits (HTTP 429), so fetch one article at a time with pauses and retries. Redirected titles can land on a disambiguation page ("Victoria" is one; "Queen Victoria" is the article). Check the file isn't an error before launching agents.
- **Network access:** the environment must be set to Full (or allow `en.wikipedia.org`) before the session starts, or it needs a new session.
- **Agents:** each agent reads the brief and its local articles, writes one YAML file, and does not touch the repo. The main session then runs `tools/intake.py plan`, fixes unknown place keys, adds cities, and opens the PR. Define every shared place in exactly one batch and reference it by key elsewhere.
- **Merging:** the apply workflow queue keeps only one waiting run, so merging a second PR while one is applying and another is waiting cancels the waiting one (its data never lands). Merge one PR at a time and wait for `Intake apply` to finish. If a run is cancelled, re-send the file in a new PR.
- **Gaps to expect:** facts the articles do not give (a day, a place of death) are left out and noted, not guessed. Coordinates are mostly from general knowledge and approximate.

## Lessons from the English artists batch (1600-1700)

- **Cost:** 48 people, 68 places, 39 events and 174 moments from four Sonnet research agents (about 640k tokens in total) plus the main session. Ran on Ty's weekly allowance by his choice, outside the queue.
- **Downloading:** one script in the scratchpad fetched each article's plain text, lead image and Commons licence (MediaWiki API, `User-Agent`, 2 second pauses, about 5 seconds per person), so it took about 5 minutes for 48. Check the redirect: "Roger Pratt" is a disambiguation page, the article is "Roger Pratt (architect)". Run it with the shell's normal foreground or `run_in_background`; a `&` inside a command was killed when the call ended.
- **Agents:** group by kind (painters, architects, writers, composers and scholars), one YAML fragment each, and tell each which shared places the architects agent defines. Expect duplicate place keys across fragments; merge and dedupe, then trim: keep events rated 3 and up, and only places that a kept moment or event uses.
- **Merging fragments:** YAML dates load as dates, so convert them back to `YYYY-MM-DD` strings when re-dumping. Comments are lost on re-dump; put the agents' doubts into a reviewer note at the top of the file.
- **Images:** Wikipedia lead images are public domain for most 17th-century people; some files are local to en.wikipedia (no Commons record, so no licence): skip those. The Commons "Artist" field carries who made the image (it names the engraver of a portrait "after" a painter), so capture it as an artwork record's creator, not just the person's picture.
- **Gaps:** the `image_credit` for the 44 existing person images is in the downloaded Commons data but was not stored (issue #62).

## Lessons from the 500 painters (12 batches, 2026-10-10)

- **Cost:** 500 painters used about 3 weekly points (57% to 60%) and about 30 session points; roughly 7M tokens in 48 research agents and 1M in the main session. Each batch of 42 cost about 0.25 weekly point.
- **Pipeline:** rank candidates with Wikidata (SPARQL, sitelinks) and check each Wikipedia lead says "painter"; download articles with `fetch2`-style script (cap 32,000 characters; set `PYTHONIOENCODING=utf-8` or accented titles crash it); four Sonnet agents of about 10 people each write fragments; a merge script dedupes keys, drops places already in the database (so re-sends never overwrite them) and a ship script plans, opens the PR, waits for the preview and merges only if it passed. Launch the next batch's agents while the previous batch merges.
- **Mistakes to avoid:** a ship script that merges on a failed preview (batch 4 teacher link to an unknown person; nothing was written, a fix PR re-sent it); never `git add -A` (it staged other sessions' `.claude/worktrees`); a teacher/patron link needs a person already in the database or the batch.
- **Gaps:** most patrons are not people in the database yet, so patron links are few. Run the ruler build-outs first, then re-run patron links for the painters.

## Lessons from the museum collection runs (2026-10-11)

- **Routes that worked:** official APIs (Met v1.1 search, Art Institute, Cleveland), open-data CSVs on GitHub (National Gallery of Art with open-access images; MoMA and Tate metadata only, no images), Linked Art (Rijksmuseum), and **Wikidata + Commons** for museums whose own terms forbid reading (Louvre, National Gallery London, and 100+ others). The Wikidata route gave 14,484 candidate paintings by our painters in one pass; 1,589 best-documented ones were imported.
- **Gotchas:** the Met retired its v1 search on 2026-10-01 and the Rijksmuseum's key API is gone, so record each museum's `data_notes` with the date. The Art Institute's IIIF images did not load in the desktop app's built-in browser. Single-word painter names (Rembrandt) need an exact-name rule or they match Rembrandt Peale. Wikidata labels can come through as an id (Q...): check museum names. A big SPARQL `VALUES` query must be POSTed and chunked.
- **Cost:** the scripted collection costs almost no tokens; the research agents (100 museums' terms) cost about 0.5M tokens and gave thin results for roughly a third.

## How to run it

- **One build-out at a time** is the simplest. If the session can start parallel cloud sessions, at most two at once, each on its own issue, own branches and own intake files (see CLAUDE.md, Running in parallel).
- **Research:** check each ruler against their English Wikipedia article (WebFetch). Agents per region or per dynasty work well: the world-in-1000 batch used four parallel research agents, each returning YAML-shaped data with `doubt:` lines. Then normalise everything to `docs/intake-format.md` (one realm spelling, one title wording per realm, `disputed` only for contested claims, discrepancies for real disagreements) and run the local preview before every PR.
- **Merge** each PR yourself once the preview passes, watch the apply run, and spot-check the Year view on the live site for one year per batch.
- **Backlog:** move each build-out's issue to Done in `docs/BACKLOG.md` and on the Project when it's finished. If it stopped partway, say how far it got in the issue.

## When finished (or stopped)

Comment on the last PR or on issue #15 with a summary for Ty:
- what was added, per build-out (people, titles, events)
- what was skipped and why
- discrepancies recorded
- cost figures (tokens and, if readable, the weekly % before and after)
- what's left in the queue
