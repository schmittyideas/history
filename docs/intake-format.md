# Intake file format

An **intake file** is how new history gets into the database. Claude writes one when you send information or ask for research; you review a preview; on approval it's applied to Supabase.

- One file per batch, saved as `inbox/YYYY-MM-DD-short-title.yaml`.
- Written in YAML: plain text, readable on a phone, no database IDs.
- Everything is referred to by a **key**: a short, unique, lowercase name like `henry-i-of-england`. Keys never change, so re-sending information **updates** a record instead of creating a duplicate.
- Applying a file only **adds or updates**. It never deletes. Removing something is a separate, deliberate step.

## Sections

Every section is optional; include only what the batch needs.

### `batch` (required)
```yaml
batch:
  title: The White Ship and the succession crisis
  requested: "Add Henry I's children, the White Ship, and King Stephen"
  date: 2026-10-05
```

### `sources`
Where the facts came from. Every person, event, place and link should cite at least one.
```yaml
sources:
  - key: wp-white-ship
    title: White Ship (Wikipedia)
    url: https://en.wikipedia.org/wiki/White_Ship
```

### `people`
| Field | Meaning |
|---|---|
| `key` | Unique key (required) |
| `name` | Display name (required for new people) |
| `type` | Main type, used for colour: Royalty, Nobility, Clergy, Government (mayors, governors, presidents: elected or appointed offices), Artist, Writer, Composer, Scholar, Patron (benefactors and founders who gave a city a park, museum or district), Military (soldiers, sailors and airmen known mainly for their service: Patton, Zhukov, Yamamoto; a soldier who later led a country, such as Eisenhower, keeps Government and gets his commands as `kind: military` titles), Notable (real people known for one story rather than an office or a body of work, often the subject of a film: Oskar Schindler, Desmond Doss, Al Capone). Film people are Artists with a film role (`film director`, `actor`, `animator`) |
| `roles` | Extra roles: e.g. `[patron]`, `[pope]`, `[painter, architect]` |
| `born`, `died` | Year, or full date `1120-11-25`. BC years are negative: `-384` = 384 BC (see below) |
| `born_estimated`, `died_estimated` | `true` when the date is approximate (shown as "c.") |
| `house`, `realm` | Optional: dynasty and realm, used for lanes later |
| `sex` | `male` or `female`, as the source states. Person panels list a parent's children as Sons and Daughters with it; children without it show as Children |
| `prominence` | 1–5 stars: how important (5 = always shown). For events, the timeline labels 5s always, then 4, 3, 2, 1 while labels fit; the rest get a small marker with the name on hover. Left out, it counts as 3 |
| `image_url`, `image_thumb` | Links to the person's picture and a ~400px thumbnail (Wikimedia Commons). Links only; nothing is copied. Use only images the Commons page marks public domain or freely licensed |
| `image_page` | The Commons file page (author, licence, credit) |
| `sitelinks`, `sitelinks_on` | Popularity signal: the number of Wikipedia language editions that have an article on the person (from Wikidata), and the date it was read (`2026-10-10`). Used to rank people and derive display tiers |
| `coverage` | How far this person's record has been built out: `not-read` (named, article not read), `partly` (read; only what the batch needed was captured), `complete` (article and list of works worked through). Left out = not yet assessed |
| `coverage_note` | For `partly`: what was captured and what is missing ("dates, patrons and a few dated works; portfolio not built out") |
| `portrait` | Key of an `artworks` entry that shows this person, so the picture's maker, date and licence travel with it |
| `image_license` | Short licence name, e.g. "Public domain", "CC BY-SA 4.0" |
| `obsidian_link` | Exact Obsidian note name |
| `note` | One-line summary |
| `sources` | List of source keys |

An entry whose `key` already exists is an **update**: only the fields given change.

**BC dates.** Write BC years as negative numbers: `born: -384` means 384 BC. Count the same way as BC itself, so 384 BC is `-384`, not astronomers' `-383`. There is no year 0, so a lifespan crossing from BC to AD is one year shorter than plain subtraction suggests; the site corrects for this when it shows age. Full dates (`-0044-03-15`) aren't supported for BC: use the year alone (the preview flags a BC full date, and year `0`, as errors). The same applies to event `year`/`end_year`, link years and moment years.

### `places`
| Field | Meaning |
|---|---|
| `key`, `name` | Required for new places |
| `historical_name` | What it was called then |
| `kind` | castle, abbey, church, battlefield, city, museum, harbour, … |
| `city` | The city or town it is in today ("London"); leave out when the place is itself the city |
| `region`, `country` | County or state, and modern country, by present-day standards ("Greater London", "England") |
| `lat`, `lng` | Coordinates (decimal degrees) |
| `visitable` | `true` if you can visit it today |
| `visit_site` | What to visit (e.g. "Battle Abbey and Battlefield (English Heritage)") |
| `founded` | Year it was founded or built (BC negative). A full date is kept as its year |
| `founded_estimated` | `true` when the year is approximate (shown as "c.") |
| `ended` | Year it was destroyed or demolished. Leave out if it still stands |
| `built_by` | Who founded or (re)built it, as plain text: "Edward the Confessor; rebuilt by Henry III from 1245". Names that match a person in the database become links on the site |
| `architect` | Architect or master mason, as plain text |
| `obsidian_link`, `sources` | As above |

### `events`
| Field | Meaning |
|---|---|
| `key`, `name`, `type` | Required for new events (type: Battle, Coronation, Shipwreck, Treaty, Crusade, …) |
| `date` or `year` | Start; add `end_year` for long events |
| `month` | 1–12, with `year`, when the source gives the month but not the day ("early December 1066" = `year: 1066, month: 12`). It puts events of the same year in order (the journey map steps through them); say "early", "late" and the like in the note. Needs `sql/019` |
| `estimated` | `true` if the date is approximate |
| `place` | Place key: the main place |
| `places` | Every other place it happened at: list of `{place: key, role: …, note: …}`. Roles: `venue`, `ceremony`, `village`, `start`, `finish`, … The note says what happened there ("Swimming; Paralympic swimming"). The map shows them all when the event is selected |
| `people` | List of `{person: key, role: …}` (victor, defeated, crowned, died, …) |
| `part_of` | Key of the larger event this one belongs to: a battle's war, or a campaign that is itself part of the war. One only, the closest; name any other in the note. The war then lists it and maps its place. The preview refuses a loop and warns when the years don't fit. Needs `sql/023` |
| `prominence`, `obsidian_link`, `note`, `sources` | As above |

### `museums`
Museums and galleries, so an artwork can say where it is and link back to the museum's own page for it.
| Field | Meaning |
|---|---|
| `key`, `name` | Required for new museums ("louvre", "Louvre") |
| `kind` | art museum, gallery, library, palace, church, … |
| `address`, `city`, `region`, `country` | Where it is today |
| `lat`, `lng` | Coordinates (decimal degrees) |
| `website` | The museum's home page |
| `founded` | Year it opened or was founded (BC negative) |
| `collection_url` | The online collection or search page |
| `collection_url_pattern` | How to build a link to one object, with `{id}` for the object's number |
| `data_access` | What we may do with its collection data: `open-api`, `open-data-download`, `website-only`, `no-access` or `unknown` |
| `data_api_url`, `data_licence` | The API or download page, and the licence of its data and images |
| `data_notes`, `data_checked_on` | What was checked (robots.txt, terms of use) and when. Never read a site that forbids it; prefer an official open-data route |
| `place` | Place key, if the museum is also a place on the map |
| `obsidian_link`, `note`, `sources` | As above |

An artwork points at a museum with `museum: <key>`, plus `accession` (the museum's own number) and `museum_url` (the object's page on its site).

### `artworks`
Paintings, prints, miniatures, sculptures and other works as records of their own. An artwork links to who made it, who it shows, where it was made or hangs, which event it depicts, and which artwork it copies, so each can be found from any of them. Links only for images; nothing is copied.
| Field | Meaning |
|---|---|
| `key`, `name` | Required for new artworks ("portrait-of-inigo-jones-after-van-dyck") |
| `kind`, `medium` | painting, print, miniature, sculpture, drawing, film, …; a `film` with a year shows on the timeline beside the events and on each place it was `filmed` at, with its `creator` as director; "oil on canvas". Leave out what the source does not say |
| `made`, `made_end` | Year (or span) it was made; years only (BC negative). `estimated: true` for "c." |
| `after` | Key of the artwork this one copies or is based on (an engraving after a painting) |
| `collection` | Where it is now, as text ("Chatsworth House"). Use `museum` below when the museum is a record |
| `museum`, `accession`, `museum_url` | Museum key; the museum's own number for the object; the object's page on the museum's site |
| `image_url`, `image_thumb`, `image_page`, `image_license`, `image_credit` | Links to the picture and a thumbnail; the Commons (or museum) page where author and licence can be checked; short licence name; credit line as the source gives it |
| `people` | List of `{person: key, role: …}`. Roles: `creator`, `subject` (portrayed; for a film, a real person it portrays), `patron` (commissioned it), `after` (the artist of the original it copies), `engraver`, `owner` |
| `places` | List of `{place: key, role: …}`. Roles: `made`, `depicts`, `held`, `made-for`, `displayed`, `filmed` (a film shot scenes there) |
| `events` | List of `{event: key, role: …}`. Roles: `depicts`, `commemorates`, `made-during` |
| `prominence`, `obsidian_link`, `note`, `sources` | As above |

```yaml
artworks:
  - key: portrait-of-inigo-jones-after-van-dyck
    name: Portrait of Inigo Jones
    made: 1757
    image_url: https://upload.wikimedia.org/wikipedia/commons/3/31/PortraitInigoJones.jpg
    image_page: https://commons.wikimedia.org/wiki/File:PortraitInigoJones.jpg
    image_license: Public domain
    people:
      - {person: william-hogarth, role: creator}
      - {person: inigo-jones, role: subject}
    sources: [commons-portrait-inigo-jones]
```
The preview warns about a new artwork with no `creator` (and no `after`), and about an image without a licence and page. Discrepancies can be about an artwork: `{artwork: key}` (attribution disputes are common).

### `links`
Relationships between people. One line each:
```yaml
links:
  - {parent: henry-i-of-england, child: william-adelin}
  - {spouse: william-adelin, to: matilda-of-anjou, year: 1119}   # first = family member, second = married in
  - {patron: lorenzo-de-medici, artist: michelangelo, from: 1489, to: 1492}
  - {teacher: verrocchio, student: leonardo-da-vinci}
  - {parent: robert-russel-of-berwick, child: odo-russel, uncertain: true, note: "Only in family-tree sites; Stirnet makes Hugh the father", sources: [stirnet-russell]}
```
`uncertain: true` marks a link that tradition or family-tree sites claim but no record proves; the site shows it as "traditional, unproven", with the `note` (why it is doubted, who claims it) on hover. Give it a `note`, and record a `discrepancies` entry when sources name someone else. Needs `sql/021`.

### `moments`
Life moments that aren't events: born, died, buried, trained, worked, lived.
```yaml
moments:
  - {person: henry-i-of-england, role: died, place: lyons-la-foret, year: 1135}
```

### `titles`
Titles and reigns: who held what, from when to when. A title is separate from the person's life, as in the Obsidian notes (William I lived 1028–1087; he was Duke of Normandy 1035–1087 and King of England 1066–1087). The Year view reads these to show who ruled where.
| Field | Meaning |
|---|---|
| `person` | Person key (required) |
| `title` | The title as written: "King of England", "Duke of Normandy", "Pope" (required for new titles) |
| `realm` | What it rules, used to group the Year view: "England", "Normandy", "Papal States" (required for new titles). Use the same spelling every time |
| `from`, `to` | Start and end: year or full date (BC negative). Leave out `to` while it's still held |
| `from_estimated`, `to_estimated` | `true` when approximate |
| `disputed` | `true` for a contested claim (Empress Matilda, 1141) |
| `kind` | Blank for a reign or an office. `military` for a command or rank held for a time (Eisenhower: "Supreme Commander, Allied Expeditionary Force", 1943–1945). Military titles are drawn in iron instead of gold, put their holder in the Military group whatever their `type`, and stay out of the Year view's rulers. Their realm is the country whose forces they served |
| `key` | Optional. Without it the key is `person--title--start year`, so a second reign of the same title gets its own row |
| `note`, `obsidian_link`, `sources` | As above; `obsidian_link` is the reign note, e.g. "King William I of England" |

```yaml
titles:
  - {person: william-i-of-england, title: King of England, realm: England, from: 1066-12-25, to: 1087-09-09, obsidian_link: King William I of England}
  - {person: william-i-of-england, title: Duke of Normandy, realm: Normandy, from: 1035, to: 1087}
```
The preview warns when a title starts before its holder was born or ends after they died, and when its realm has no region yet.

### `realms`
What titles rule, and which part of the world each is in. The Year view groups realms under these regions. Add a realm the first time a title names it.
| Field | Meaning |
|---|---|
| `name` | Exactly as titles write it: "England", "Song dynasty" (required) |
| `region` | One of: Western Europe, Northern Europe, Eastern Europe, Middle East and North Africa, Sub-Saharan Africa, Central Asia, South Asia, East Asia, Southeast Asia, Americas, Oceania (required for new realms) |
| `country` | Its main country today: "France", "China" |
| `from`, `to` | Years the realm existed (BC negative). `from_estimated` / `to_estimated`: `true` when approximate |
| `countries` | Every country it covered, by today's borders: list of `{country, from, to, note}`. `from` / `to` only when it held land there for part of its life (Italy in the Holy Roman Empire); `note` says which part ("northern Italy"). Include the main country. Needs `sql/017` |
| `sources` | Where the years and countries come from, usually the realm's Wikipedia article (its infobox "Today part of" line). Required once a realm has years or countries |
| `key`, `note` | Optional. The key defaults to the name in lowercase with hyphens |

```yaml
realms:
  - {name: England, region: Western Europe, country: United Kingdom}
  - {name: Song dynasty, region: East Asia, country: China}
  - name: Holy Roman Empire
    country: Germany
    from: 962
    to: 1806
    countries:
      - {country: Germany}
      - {country: Austria}
      - {country: Czech Republic}
      - {country: Italy, to: 1648, note: northern Italy}
    sources: [wp-holy-roman-empire]
```

A year and a place then name the realm it was in: the site's Place card says "In 1453, part of: Byzantine Empire · Ottoman Empire", and a country picked on the Explore page gathers every realm that covered it. Re-sending a realm's country updates its years and note; it never duplicates or removes a country.

### `discrepancies`
Where sources disagree: a date, a place, an attribution, or a whole story (how someone died, who built something). Record every version rather than silently picking one, so a later source can settle it. The site shows them under "Conflicting stories" on the page of each record in `about`, so write `question`, `value` and `note` for a visitor to read.
| Field | Meaning |
|---|---|
| `key`, `question` | Required. The question is what's disputed |
| `about` | Records it concerns: list of `{person: …}`, `{place: …}`, `{event: …}`, `{artwork: …}`, `{realm: …}` (a realm's key) |
| `field` | Which field, if one: `born`, `died`, `date`, `place`, … |
| `claims` | What each side says: list of `{value, sources, note}`, one per version. `note` says who tells it |
| `note` | Context while it's open, e.g. which value the record uses for now |
| `status` | `open` (default) or `resolved` |
| `resolution` | What the database uses and why. Expected when resolved |

```yaml
discrepancies:
  - key: coover-1942-employer
    question: Where did Coover work when he found cyanoacrylate in 1942?
    about: [{person: harry-coover}, {event: cyanoacrylate-discovered}]
    field: place
    claims:
      - {value: Eastman Kodak, sources: [wp-harry-coover]}
      - {value: B.F. Goodrich, sources: [wp-cyanoacrylate]}
```
The record itself holds whichever value is best supported (or leaves it out, as here). Re-send the same `key` with `status: resolved` and a `resolution` once a source settles it; add a claim if a new source takes a side.

**Checked on every intake.** When a batch adds to, updates, or links to a record that has an open discrepancy, the preview lists it under "Open discrepancies on records in this batch", with each side's claim and sources. Claude also checks for them before writing an intake.

### `log` (private)
Where you learned it: one entry per thing you came across. Linked to every record it touched. Stored privately: the public website can't read it.
| Field | Meaning |
|---|---|
| `key`, `title` | Required. Title is what caught your attention |
| `learned_on` | Date you came across it |
| `medium` | podcast, book, article, video, museum, site visit, conversation, … |
| `source_title`, `source_detail` | e.g. "The Rest Is History", "Episode 412" |
| `url` | Link to the episode, article or page |
| `where` | Where you were, if relevant |
| `notes` | Your own thoughts |
| `links` | Extra links for later: list of `{title, url}` |
| `details` | Anything else worth keeping: follow-up questions, things to visit |
| `about` | Records it touched: `{person: …}`, `{place: …}`, `{event: …}` |

```yaml
log:
  - key: 2026-10-05-white-ship-podcast
    title: The White Ship disaster
    learned_on: 2026-10-05
    medium: podcast
    source_title: The Rest Is History
    source_detail: Episode on the White Ship
    notes: One shipwreck caused a 19-year civil war.
    links:
      - {title: "White Ship (Wikipedia)", url: "https://en.wikipedia.org/wiki/White_Ship"}
    details:
      follow_up: ["Who survived the wreck?", "Visit Barfleur on a Normandy trip"]
    about:
      - {event: white-ship-1120}
      - {person: william-adelin}
      - {place: barfleur}
```

### `external` (on any person, place, event, artwork or museum)
Links from one of our records to its entry in another database, so its data stays there and we only point at it: a film's entry in the entertainment database, later the restaurants and bars near a place. One link per record and system; re-sending it updates the link.

| Field | Meaning |
|---|---|
| `system` | Which database: `entertainment`, `imdb`, `tmdb`, `restaurants`, `wikidata`, … (required) |
| `id` | That database's own id for the entry (`tt0095016`) |
| `url` | A link to the entry's page. An `id` or a `url` is required |
| `label`, `note` | How the link reads on the site; anything worth knowing |

```yaml
artworks:
  - key: die-hard-1988
    external:
      - {system: entertainment, id: tt0095016, url: "https://…/tt0095016"}
```

## What the preview checks

Before anything is applied, the preview lists every addition and update, and flags:
- a key that doesn't exist in the database or in the file (likely a typo)
- a new record without a source
- a date that isn't a year or a valid `YYYY-MM-DD` (e.g. `1066-13-40`, `c. 1100`, a BC full date), in any section
- impossible dates (died before born; a child born after a parent died, beyond a pregnancy's length)
- a place without coordinates (it can't appear on the map)
- a possible duplicate: a new person whose name and dates closely match someone already in the database
- an open discrepancy on any record the batch touches (see `discrepancies`)
- a note that says accounts or sources differ, on a record no discrepancy is about
- a section name it doesn't recognise (a typo would otherwise be silently ignored)

Nothing is written until you approve.
