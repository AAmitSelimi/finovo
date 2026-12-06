# SIRAJ – Functionality Expansion

This document covers functional capabilities only. It assesses the 90 requested features against what SIRAJ already does, and proposes 30 additional features.

**Legend – "Runs on"**
- **Local** – works on the device with data SIRAJ already ships or can compute (astronomy, the verified Quran text, the five bundled translations, bundled hadith).
- **Data** – needs an additional source text that is licensed and verified (tafsir, word-by-word, morphology, timing data). It runs locally once bundled.
- **AI** – needs a speech, vision or language model, either on the device or as a service.
- **API** – needs a live external service (maps, product databases, events, prices).

**Legend – "Verification"**
- **Q** – the Quran text must come verbatim from the verified Tanzil asset. It is never generated or edited.
- **H** – the hadith must carry its source and grading from the bundled collections.
- **S** – it is an editorial or legal (fiqh) text: a scholar must review it before release, and differences between the madhahib are shown, not hidden.
- **—** – no religious content.

**Already in SIRAJ** (marked ✅ when a feature builds on it):
- Verified Quran text with five translations and per-ayah audio from five reciters.
- Quran search, bookmarks and favourites.
- Prayer times for eight methods plus the Asr school, Qibla and Adhan notifications.
- Islamic calendar with an offset.
- 46 duas, 43 bundled hadiths, the 40 hadiths of an-Nawawi, and the prophets named in the Quran.
- 10 lessons in six languages.
- Tasbih counter.
- Ramadan centre with qada tracking and goals.
- Zakat calculator with both gold and silver nisab.
- Kids mode with a PIN and a quiz.
- Offline SIRAJ AI that cites its sources and says when it cannot answer.
- Cloud sync, data export and account deletion.

---

## Part A – The 90 requested features

### Quran

| # | Feature | What SIRAJ will do | Runs on | Verif. |
|---|---|---|---|---|
| 1 | Hifz assistant | The user picks a range. SIRAJ hides the ayah (or every second word), loops the per-ayah audio N times with gaps, and records new lessons (sabaq), recent revision (sabqi) and older revision (manzil). | Local ✅ audio | Q |
| 2 | Intelligent revision scheduling | Spaced repetition per ayah, weighted by self-rated strength and test errors. A weak passage comes back sooner, and a daily revision load is capped. | Local | Q |
| 3 | Recitation recording & analysis | Records the user, then shows the recorded length and the pauses against the reference ayah. Analysis beyond that needs #4. | Local (recording) / AI | Q |
| 4 | Tajweed mistake detection | A Quran-specific speech model aligns the recitation with the reference text and flags missing, added or substituted words. Phoneme-level rules (madd, ghunnah, qalqalah) only where the model is reliable, and every flag is shown as a hint, never a verdict. | AI | Q + teacher review of model accuracy |
| 5 | Word-by-word learning | Each word with its meaning, root and grammatical form. | Data (word-by-word translation and morphology; licence check needed, e.g. Quranic Arabic Corpus is GPL) | Q + S for the meanings |
| 6 | Quran vocabulary memorisation | The most frequent Quranic words, roots first; one word covers many occurrences. Uses #48 flashcards. | Data (#5) | Q |
| 7 | Thematic search | Topic index (e.g. patience, parents, mercy) mapped to ayah references. | Data (curated index) | Q + S for the curation |
| 8 | Quran page scanner | Photo of a mushaf page → recognised page/surah/ayah → opens it in SIRAJ. Never replaces the text with the OCR result. | AI (OCR) | Q |
| 9 | Ayah recognition from audio | Listens to a recitation and identifies surah and ayah by matching it against the verified text. | AI (ASR) | Q |
| 10 | Reflection & personal notes | Private notes per ayah, tags, searchable, included in the export, never public. | Local | — |
| 11 | Compare tafsir sources | Two or more tafsirs side by side for one ayah, each labelled with author, school and edition. | Data (e.g. Ibn Kathir Arabic, as-Sa'di; translated tafsirs need licences) | S |
| 12 | Synchronised highlighting | Highlights the ayah currently playing. Feasible now, because the audio is already per ayah. Word-level highlighting needs timing data. | Local ✅ / Data (word timings) | Q |
| 13 | Personal learning plans | Goal (khatm by a date, a juz in hifz, understanding a surah) turned into daily portions that re-plan after missed days. | Local | — |
| 14 | Memorisation tests | "Continue from here", "Which surah?", "What comes before/after?" and "Fill the missing word" tests, drawn from the user's own hifz range. | Local | Q |
| 15 | Reading comprehension exercises | Questions on the meaning of an ayah, answered from the user's chosen translation, with the translation cited. | Local (with #7 / #11 for depth) | Q + S for the question text |

### Islamic knowledge

| # | Feature | What SIRAJ will do | Runs on | Verif. |
|---|---|---|---|---|
| 16 | Verified AI question answering | ✅ exists offline. Extend the library it retrieves from. An online model, if added, may only phrase answers drawn from retrieved verified passages, and must say "no source found" otherwise. | Local ✅ / AI | Q H S |
| 17 | Hadith authenticity & source explorer | For each hadith: collection, number, book, grading by the named muhaddith, and other narrations of it. | Data (graded collections) | H |
| 18 | Compare scholarly opinions | Per question, the position of each madhab with its evidence and source. Extends the madhab notes already in the lessons. | Data | S (mandatory) |
| 19 | Terminology encyclopedia | Islamic terms in six languages, each with Arabic, transliteration, definition and source. | Local (curated) | S |
| 20 | Interactive Islamic history | Timeline of events, each with a date (Hijri and Gregorian), place and source. | Local (curated) | S |
| 21 | Prophets' stories | ✅ the list of 25 prophets with Quran references exists. Add a story built only from the cited ayahs plus the sahih hadith about each prophet. | Local | Q H S |
| 22 | Knowledge quizzes | ✅ kids quiz exists. Add quizzes for adults, generated only from lessons, duas and hadith metadata. | Local | S |
| 23 | Research assistant | Collects ayahs, hadith and lesson passages on a question into a dossier with full citations. Exportable. | Local / AI (#83) | Q H |
| 24 | Quran–hadith cross-reference | An ayah shows the hadith that cite it, and a hadith shows the ayahs it explains. | Data | Q H |
| 25 | Knowledge relationship explorer | Links between prophets, places, events, ayahs and hadith ("everything about Musa"). | Local (graph of curated links) | S |

### Worship & daily life

| # | Feature | What SIRAJ will do | Runs on | Verif. |
|---|---|---|---|---|
| 26 | Personal worship planner | Daily plan: fard, sunnah prayers, Quran portion, adhkar, fasts, each with an optional reminder. | Local | S (which sunnahs) |
| 27 | Prayer consistency tracking | The user ticks each prayer: on time, late or prayed in congregation. Private trends; never shared, never ranked. | Local | — |
| 28 | Missed prayer (qada) tracking | Count by prayer, a repayment plan of "+N per day", and a counter of progress. | Local ✅ (fasting qada exists) | S |
| 29 | Personal dhikr goals | Daily targets per dhikr, linked to the Tasbih counter, with streak-free (no pressure) statistics. | Local ✅ tasbih | H |
| 30 | Morning/evening adhkar automation | A reminder after Fajr and Asr (or Maghrib, depending on the view followed) opens the adhkar set and tracks completion. | Local ✅ duas, notifications | H S (timing) |
| 31 | Dua organiser | ✅ favourites exist. Add personal collections, the user's own private duas, and occasions. | Local | H for the bundled duas |
| 32 | Ramadan planning assistant | ✅ exists. Add a khatm split, i'tikaf planning for the last ten nights, and a zakat al-fitr reminder before Eid. | Local | S |
| 33 | Fasting history | A log of every fast: Ramadan, qada, sunnah, nadhr or kaffarah. | Local ✅ partial | — |
| 34 | Voluntary fasting recommendations | Mondays, Thursdays, the 13th–15th of each Hijri month, ʿArafah, ʿAshura and six days of Shawwal, each with its hadith. Never suggests a forbidden day (Eid). | Local ✅ calendar | H S |
| 35 | Zakat approaches | ✅ gold or silver nisab exists. Add debts deductible or not, jewellery by madhab, shares, crypto and business stock, each labelled with its school. | Local + API (live gold/silver prices) | S (mandatory) |
| 36 | Sadaqah tracking | Private log of giving, recurring pledges and receipts (for German tax returns). | Local | — |
| 37 | Calendar personalisation | ✅ offset exists. Add personal dates (family, anniversaries) in Hijri or Gregorian, and a choice between the Umm al-Qura calendar and a local moon-sighting authority. | Local | S |
| 38 | Travel prayer assistant | Detects the distance from home and shows qasr/jamʿ rules per madhab (distance and duration thresholds differ), with a prayer plan for the trip. | Local (GPS) | S |
| 39 | Hajj & Umrah assistant | Step-by-step rites with the day, place and duas; a tawaf/saʿi counter; and the conditions for each type (tamattuʿ, qiran, ifrad). | Local | Q H S |
| 40 | Daily reflection journal | Private journal with optional prompts from the ayah of the day. Exportable and deletable. | Local | — |

### Learning & education

| # | Feature | What SIRAJ will do | Runs on | Verif. |
|---|---|---|---|---|
| 41 | Arabic speaking practice | Dialogue drills in Modern Standard Arabic. The user speaks and gets a transcript back. | AI (ASR) | — |
| 42 | Pronunciation analysis | Letter-level feedback for difficult letters (ع ح ق ض ص ط ظ). | AI | — (for the Quran see #4) |
| 43 | Arabic writing recognition | The user writes letters or words with a finger, and SIRAJ checks the letter shape and its connected forms. | AI (on-device handwriting model) | — |
| 44 | Quranic grammar training | Iʿrab exercises on real ayahs: identify the verb, subject and object. | Data (#5 morphology) | Q S |
| 45 | Personalised vocabulary exercises | Draws from the user's hifz range and weak words. | Local (#5, #48) | Q |
| 46 | Adaptive courses | Course paths through the lessons that skip content the user already knows, based on placement questions. | Local ✅ lessons | S |
| 47 | Retention testing | Re-tests a lesson after 1, 7 and 30 days and reports what is fading. | Local | — |
| 48 | Smart flashcards | Spaced-repetition cards (SM-2) for words, duas, terms and hadith texts. | Local | Per card source |
| 49 | Daily personalised exercises | A 5-minute mix: one due card, one test question, one ayah. | Local | — |
| 50 | Study plan generator | From the user's goal and minutes per day, an ordered plan over the lessons, Quran and hadith. | Local | — |

### Family & community

| # | Feature | What SIRAJ will do | Runs on | Verif. |
|---|---|---|---|---|
| 51 | Children's learning | ✅ kids mode exists. Add levels, short surahs with audio loops, and duas for children. | Local | Q H |
| 52 | Parent-managed goals | The parent sets goals inside the child's PIN-protected profile; progress stays on the device. | Local ✅ PIN | — |
| 53 | Family activities | Weekly family tasks (learn a dua together, read a story) with a shared checklist. | Local / sync | S |
| 54 | New Muslim journey | Shahada, wudu, the first prayer with transliteration, then a gradual 30-day path. | Local ✅ lessons | S |
| 55 | Mosque event discovery | Events published by the mosques themselves. | API (mosques publish via the admin panel) | Mosque moderation |
| 56 | Community educational events | Classes and halaqas with a topic, teacher and language. | API | Moderation |
| 57 | Marriage education | Course on rights and duties, the contract (ʿaqd) and mahr, with madhab differences. | Local | S (mandatory) |
| 58 | Family quizzes | A quiz played on one device by several family members in turn. | Local | S |
| 59 | Funeral education | Ghusl, kafan and janazah prayer steps, ʿiddah, condolence duas. | Local | Q H S |
| 60 | Hajj group tools | A shared itinerary, an emergency card, a meeting point and a group checklist. | API (sync) | — |

### Intelligent & innovative

| # | Feature | What SIRAJ will do | Runs on | Verif. |
|---|---|---|---|---|
| 61 | AI Quran study assistant | Explains an ayah using only the bundled translations and licensed tafsir, quoting them. It never paraphrases the Quran text itself. | Local / AI | Q S |
| 62 | AI quizzes from verified sources | Builds questions only from passages that carry an ID and a source; each question shows the source it came from. | AI (optional) | Q H S |
| 63 | Learning recommendations | Suggests the next lesson, card or surah from the user's own progress, on the device. | Local | — |
| 64 | Recitation improvement coach | Turns #4 results over time into a plan ("practise madd in Al-Mulk"). | AI | Teacher review |
| 65 | Voice assistant | "When is Asr?", "Play Al-Kahf", "Where is the Qibla?". Spoken commands for existing functions. | AI (on-device speech) | — |
| 66 | Natural-language Quran search | "Verses about patience in hardship" → ranked ayahs by meaning across the bundled translations. | Local (embeddings) / AI | Q |
| 67 | Quran image recognition | Identifies an ayah from a photo of calligraphy, a poster or a screen. | AI | Q |
| 68 | Personal knowledge library | Saved ayahs, hadith, notes and research dossiers in one searchable, exportable collection. | Local | — |
| 69 | Smart revision reminders | Reminds the user only when cards or hifz portions are due, at times they usually read. | Local | — |
| 70 | Mistake-adaptive learning | Wrong answers raise the frequency of related cards and lessons. | Local | — |

### Everyday tools

| # | Feature | What SIRAJ will do | Runs on | Verif. |
|---|---|---|---|---|
| 71 | Halal ingredient scanner | Barcode or ingredient photo → flags E-numbers and ingredients that are haram, doubtful or halal per school. Always shows "check the certificate"; never a guarantee. | API (Open Food Facts) + AI (OCR) | S (mandatory) |
| 72 | Ingredient & certification info | Who certified a product, the standard used, and the certifier's own listing. | API (certifier data, needs agreements) | Certifier |
| 73 | Muslim travel assistance | At the destination: prayer times, Qibla, nearby mosques, halal food, and the local calendar authority. | API (maps) | — |
| 74 | Mosque & prayer-room finder | Nearby mosques and prayer rooms (airports, universities). | API (OpenStreetMap) | — |
| 75 | Calendar synchronisation | Exports Islamic dates and personal Hijri dates to the device calendar (ICS). | Local | — |
| 76 | Travel time adjustment | Recalculates prayer times on arrival and warns when the time zone changes. | Local ✅ calculator | — |
| 77 | Habit tracking | Private habits (siwak, sadaqah, adhkar) without public streaks or rankings. | Local | — |
| 78 | Offline content | ✅ Quran, translations, lessons and hadith are offline; audio is streamed. Add downloading recitations per surah. | Local + download | Q |
| 79 | Religious goal tracking | Long-term goals ("memorise Juz ʿAmma by Ramadan") with milestones. | Local | — |
| 80 | Educational audio playlists | Queues of surahs, duas and lessons; audio needs licensed lecture content. | Local / Data | Q S |

### Advanced (premium)

| # | Feature | What SIRAJ will do | Runs on | Verif. |
|---|---|---|---|---|
| 81 | Learning analytics | Charts of minutes, ayahs revised, accuracy and retention, kept on the device. | Local | — |
| 82 | Personalised hifz coaching | Combines #1, #2, #4 and #14 into a weekly coached plan. | Local / AI | Q + teacher |
| 83 | AI research with references | An online model may summarise only retrieved, cited passages; every sentence is linked to its source. | AI | Q H S |
| 84 | Advanced tafsir comparison | #11 plus a summary of the points where the tafsirs agree and differ, each quoted. | Data / AI | S |
| 85 | Pronunciation training | #42 extended with makharij (points of articulation) lessons and minimal-pair drills. | AI | Teacher review |
| 86 | Expanded offline library | Downloadable packs (tafsir, more hadith collections, audio). | Data | Per source |
| 87 | Educational recommendations | #63 across all content types. | Local | — |
| 88 | Advanced Quran search | By root, lemma, morphological pattern, juz/page range, sajdah ayahs and Meccan/Medinan surahs. | Data (#5) | Q |
| 89 | Long-term progress analysis | Year-over-year trends for hifz retention and reading volume. | Local | — |
| 90 | Multi-user family features | Several profiles on one device or in a family group; each profile stays private unless shared. | Local / sync | — |

---

## Part B – 30 additional features

**1. Prayer Window Guard**
- **What it does:** Warns before the time of the current prayer ends (Fajr before sunrise, Asr before sunset). Also shows the three times when prayer is disliked: sunrise, the zenith and sunset.
- **Benefit:** Prevents missing a prayer that is still due. Most apps only announce the start.
- **Runs on:** Local (astronomy SIRAJ already computes).
- **Verification:** S – the makruh windows and the end of Asr/ʿIsha differ by madhab.

**2. Jumuʿah Companion**
- **What it does:** A Friday checklist: ghusl, early arrival, reading Al-Kahf (with progress), salawat and the dua hour after Asr. Each item has its hadith and a reminder on Thursday evening.
- **Benefit:** Turns the Friday sunnahs into a weekly routine.
- **Runs on:** Local.
- **Verification:** H S.

**3. Celestial Qibla Check**
- **What it does:** Computes the moments when the sun (or moon) stands exactly in the Qibla direction, or exactly opposite it, at the user's location. A shadow then points to the Qibla, with no compass needed.
- **Benefit:** A reliable Qibla where phone compasses fail (steel buildings, cars, magnetic interference).
- **Runs on:** Local.
- **Verification:** — (pure astronomy). The method is documented by scholars as valid.

**4. High-Latitude Advisor**
- **What it does:** For places in the far north (Scandinavia, North Germany in summer), shows when Fajr or ʿIsha cannot be calculated normally. It compares the rules (middle of the night, one-seventh, angle-based, nearest day) with their times side by side.
- **Benefit:** An informed choice instead of an opaque default.
- **Runs on:** Local.
- **Verification:** S.

**5. Mosque Timetable Matcher**
- **What it does:** The user imports their mosque's timetable (CSV, PDF, or a photo read by OCR). SIRAJ finds the calculation method, angles and offsets that reproduce it, and applies them.
- **Benefit:** The app's times finally match the local mosque, a frequent complaint.
- **Runs on:** Local (OCR via AI optional).
- **Verification:** — (fits the mosque's own published times).

**6. Hilal Visibility Forecast**
- **What it does:** For the evening of the 29th of a Hijri month, computes moon age, elongation and altitude. It predicts the crescent's visibility by recognised criteria (Odeh, Yallop): naked eye, optical aid only, or not visible.
- **Benefit:** Understand why communities start Ramadan or Eid on different days.
- **Runs on:** Local.
- **Verification:** S – it explains that sighting versus calculation is a juristic question and makes no ruling.

**7. Sighting Announcement Follow**
- **What it does:** The user follows their mosque or council. Its official announcement ("Ramadan begins tomorrow") adjusts SIRAJ's calendar and notifications.
- **Benefit:** The app follows the user's community, not a foreign calendar.
- **Runs on:** API (announcements published through the admin panel).
- **Verification:** Only verified mosque accounts may publish.

**8. Waqf Sign Trainer**
- **What it does:** Teaches the pause marks that are already in the verified Uthmani text (ۖ ۗ ۚ ۛ ۘ ۙ). Exercises: where must one stop, may one stop, must one not stop.
- **Benefit:** Correct pausing changes meaning; this is rarely taught in apps.
- **Runs on:** Local (the marks are in the asset).
- **Verification:** Q S.

**9. Sajdat at-Tilawah Companion**
- **What it does:** When reading or listening reaches one of the sajdah ayahs, SIRAJ shows a notice with the sujud dua and the madhab note on whether the prostration is obligatory or sunnah. Audio can pause automatically.
- **Benefit:** The user does not miss the prostration of recitation.
- **Runs on:** Local (sajdah positions are in the metadata).
- **Verification:** H S.

**10. Mutashabihat Trainer**
- **What it does:** Finds near-identical ayahs across the Quran by comparing the verified text. It shows them side by side with the differing words highlighted, then tests "which surah has which wording".
- **Benefit:** The biggest source of mix-ups for huffaz, handled systematically.
- **Runs on:** Local.
- **Verification:** Q (computed from the verified text only).

**11. Group Khatm**
- **What it does:** A private invitation link lets family or friends split the 30 juz (or 604 pages) for a shared completion, for example for Ramadan or for a deceased person. Each person ticks their part.
- **Benefit:** A common practice in many communities, coordinated without WhatsApp lists.
- **Runs on:** API (SIRAJ sync).
- **Verification:** — (only members see the group).

**12. Mirath (Inheritance) Calculator**
- **What it does:** The user enters the heirs. SIRAJ computes the fixed shares (Quran 4:11, 4:12, 4:176), residuaries and exclusions, plus ʿawl and radd, with the steps shown and the differences between the madhahib.
- **Benefit:** A complex, frequently needed calculation, made transparent.
- **Runs on:** Local.
- **Verification:** Q S (mandatory). It is not legal advice; the user is pointed to a scholar or court.

**13. Kaffarah & Fidyah Calculator**
- **What it does:** Computes the fidyah for fasts that cannot be made up, the kaffarah for a broken fast or a broken oath, and the fitrah amounts. Amounts come from the user's local authority or the scholar's figure.
- **Benefit:** Clear answers to a confusing set of obligations.
- **Runs on:** Local.
- **Verification:** S (mandatory). Regional amounts are entered, not invented.

**14. Wasiyyah Planner**
- **What it does:** A checklist and a draft for an Islamic will: bequests to non-heirs at most one third, debts first, burial wishes and a guardian for children. Exported as a document for a lawyer.
- **Benefit:** Prepares one of the most neglected obligations.
- **Runs on:** Local.
- **Verification:** S plus a local legal note (German inheritance law applies alongside).

**15. Halal Stock Screener**
- **What it does:** Screens shares and ETFs against recognised standards (AAOIFI: debt ratio, interest income, haram revenue) and shows the purification amount for dividends.
- **Benefit:** Ethical investing without guesswork.
- **Runs on:** API (financial data).
- **Verification:** S – the standard used is named.

**16. Dayn Ledger (Quran 2:282)**
- **What it does:** A private record of debts owed and owing, with date, witness, due date and reminders, and an option to forgive (sadaqah).
- **Benefit:** Follows the Quranic instruction to write debts down and prevents disputes.
- **Runs on:** Local.
- **Verification:** Q (the cited ayah).

**17. Haid & Nifas Helper**
- **What it does:** A private log of menstrual and post-natal bleeding. Derives which prayers are excused and which fasts must be made up, per madhab, including the minimum and maximum durations of each school.
- **Benefit:** A sensitive, frequently asked area with no reliable app support.
- **Runs on:** Local only. It is never synced unless the user explicitly chooses to.
- **Verification:** S (mandatory). Privacy is critical.

**18. Miqat & In-Flight Prayer**
- **What it does:** On a flight to Makkah, warns before the plane crosses the miqat for ihram. On any flight, computes prayer times along the route from the aircraft's position and time.
- **Benefit:** Solves two real travel problems: ihram at the right place, and prayer in the air.
- **Runs on:** Local (GPS or the entered route).
- **Verification:** S (miqat boundaries, rulings on praying on a plane).

**19. Newborn Sunnah Guide & Names**
- **What it does:**
  - A checklist for a newborn: adhan in the ear (with its grading discussed), tahnik, ʿaqiqah on day 7 and the head shaving.
  - A names list from the Quran and the companions, with meanings and sources.
- **Benefit:** Parents get the sunnah with sources, not folklore.
- **Runs on:** Local.
- **Verification:** H S.

**20. Iqamah Sync**
- **What it does:** The user follows a mosque, and SIRAJ shows that mosque's iqamah (congregation) times, published by the mosque. Reminders are set relative to the iqamah, not the adhan.
- **Benefit:** The user knows when to leave home for prayer in congregation.
- **Runs on:** API (mosque admin panel).
- **Verification:** Only verified mosques may publish.

**21. Salah Focus Mode**
- **What it does:** Turns on Do Not Disturb automatically for a chosen time from the adhan (or iqamah), or when the user is at a saved mosque location. It turns off afterwards.
- **Benefit:** Fewer phone interruptions during prayer.
- **Runs on:** Local (Android DND permission).
- **Verification:** —

**22. Quran Braille Export**
- **What it does:** Converts an ayah or a surah from the verified text into Arabic Braille (Unicode Braille, by the published Arabic Braille code). It can be sent to refreshable Braille displays.
- **Benefit:** Access to the Quran for blind users.
- **Runs on:** Local (deterministic mapping).
- **Verification:** Q – the output is checked by a Braille Quran reader before release.

**23. Prayer-Aware Calendar Blocks**
- **What it does:** Exports the prayer times at work or school as "busy" blocks to the user's work calendar. Optional; only the time is shared, not the reason.
- **Benefit:** Colleagues stop booking meetings over prayer time.
- **Runs on:** Local (ICS export or calendar API).
- **Verification:** —

**24. Prayer Accommodation Letter**
- **What it does:** Generates a polite, factual letter to an employer or school explaining the prayer needs. It includes the actual time windows for the season and the short duration needed.
- **Benefit:** Makes a common, awkward conversation easier.
- **Runs on:** Local (templates in six languages).
- **Verification:** —

**25. Asbab an-Nuzul**
- **What it does:** The occasions of revelation for an ayah, from a classical source (al-Wahidi), with the grading of each report.
- **Benefit:** Context that prevents misreading an ayah.
- **Runs on:** Data (licensed or public-domain edition).
- **Verification:** Q H S.

**26. Rakʿah Counter & Sahw Guide**
- **What it does:** The phone lies at the prayer place and counts the sujud using the proximity sensor. If the user is unsure of the count, it shows how many rakʿahs they prayed. A decision guide then gives the sujud as-sahw rule for the situation, per madhab.
- **Benefit:** Helps the elderly, the forgetful and new Muslims.
- **Runs on:** Local (sensors).
- **Verification:** S (sahw rulings). The count is an aid; doubt rules still apply.

**27. Live Khutbah Translation**
- **What it does:** Live transcription and translation of an Arabic or Turkish khutbah into the user's language. Quran quotations are recognised and replaced by the verified text and translation instead of the machine translation.
- **Benefit:** The user understands the Friday sermon.
- **Runs on:** AI (speech and translation).
- **Verification:** Q (quotations swapped for verified text). The rest is labelled "machine translation".

**28. Halaqa & Ijazah Tracker**
- **What it does:**
  - A teacher assigns a portion; the student recites.
  - The teacher marks mistakes at their exact positions in the text and signs off completed ranges (by QR code or an account).
  - Builds a verified record towards an ijazah.
- **Benefit:** Connects self-study with a real teacher, which no automatic tajweed tool replaces.
- **Runs on:** API (sync between teacher and student).
- **Verification:** The teacher is the verifier.

**29. Rukhsah Guide**
- **What it does:** Situational rulings with sources:
  - praying while ill (sitting, lying);
  - tayammum when there is no water or using it would harm;
  - wiping over socks or a bandage;
  - praying on a moving vehicle;
  - fasting during illness or pregnancy.
- **Benefit:** The easements Islam grants, found when they are needed.
- **Runs on:** Local.
- **Verification:** Q H S (mandatory).

**30. Translation Comparator**
- **What it does:** Shows one ayah in all bundled translations (German, English, Albanian, Italian, Turkish) at once, with each translator named. Optionally highlights words where the translations diverge.
- **Benefit:** Shows the range of meaning of the Arabic, helps multilingual families and teachers, and works offline today.
- **Runs on:** Local (all data is already bundled).
- **Verification:** Q (the translations are verified as bundled).

---

## Part C – What can be built when

**Wave 1 – local only, no new sources needed (can start immediately)**
- Quran: #1, #2, #10, #12 (ayah level), #13, #14
- Worship: #26–#30, #33, #34, #36, #38, #40
- Learning: #46–#50, #63, #68–#70, #75–#77, #79, #81, #89
- New features: B1–B5, B8–B10, B16, B21, B23, B24, B30

**Wave 2 – needs licensed and verified source data**
- Word-by-word and morphology: #5, #6, #44, #45, #88
- Tafsir: #11, #84; asbab an-nuzul: B25
- Graded hadith collections: #17, #24
- Curated topic index: #7

**Wave 3 – needs scholar sign-off before release**
- Fiqh-heavy tools: #18, #35, #57, #59, B6, B12–B14, B17, B19, B26, B29
- These can be built in Wave 1 or 2, but stay marked "review pending" until a scholar signs off.

**Wave 4 – needs AI models or external services**
- Recitation and speech: #3, #4, #8, #9, #41–#43, #64, #65, #67, #85, B27
- External data: #55, #56, #60, #71–#74, B7, B11, B15, B18 (route data), B20, B28

**Rules that apply to every wave**
- Quran text is shown only verbatim from the verified asset. AI never writes, completes or "corrects" an ayah.
- Every religious statement carries its source. Without a source, the answer is "no reliable source found".
- Personal worship data (prayers, fasts, journal, haid log, debts) stays on the device by default. It is never ranked or compared, and is shared only when the user explicitly chooses to.
- Detection features (tajweed, halal scanner, rakʿah counter) present results as aids with their uncertainty, never as rulings.

---

## Part D – Status after Wave 1 (built vs. deliberately not built)

Rule applied: build only what works reliably on the device with the verified data SIRAJ already ships, and whose religious content is either verbatim Quran or needs no ruling. Everything else is left out on purpose rather than shipped half-working or unverified.

### Built and tested

| # | Feature | What exactly | How it stays trustworthy | Tests |
|---|---|---|---|---|
| 1 + 2 | Hifz assistant with spaced revision | User picks surah ranges. Each ayah gets a revision card (SM-2 style: again / hard / good / easy). Review shows the previous ayah and the first word as a hint, then reveals the verse. "Listen" loops the range with 3× repetition per ayah using the existing reciter audio. | Verses are shown verbatim from the Tanzil asset; the first-word hint is the original word, not generated. | `wave1_test.dart` (intervals, JSON, range add/remove), widget test add → review → saved schedule |
| 14 | Memorisation tests | "Which ayah comes next?", "Which surah?", "Which word is missing?" – built only from the user's own ranges. Similar verses are used as distractors. | Every option is a verbatim verse or word; the test checks that the correct answer equals the source text. | `wave1_test.dart`, widget test |
| 10 | Private ayah notes | A note per ayah from the reader, listed under "Gespeichert". Stored only on the device and included in the data export. | Personal text, never published, never mixed with Quran text. | unit + widget test |
| B30 | Translation comparator | All five bundled translations of one ayah side by side, each labelled with its translator from `SOURCES.json`. | Only the already verified, licensed translations. | widget test |
| B10 | Mutashabihat (similar verses) | 338 pairs of near-identical verses, precomputed from the verified text (`tool/build_similar_ayahs.py`); the differing words are highlighted in both verses. | Computed from the verbatim text only; the words are never altered, only coloured. Exact repeats are excluded. | symmetry / validity / "diff joins back to the original" tests; 2:48 ↔ 2:123 found |
| 27 | Prayer diary | Per fard prayer: in congregation / on time / later / missed; only once the prayer time has begun. 7- and 30-day summaries. | Device only, no streaks, no ranking, no sharing. | unit + widget test |
| 28 | Qada counter | Open = earlier missed (entered by the user) + "missed" in the diary − made up. | Only counts what the user enters; it makes no ruling and says to ask a scholar for one's own case. | unit + widget test |
| B1 (part) | End-of-time warning | Optional warning 15–45 min before Fajr ends (sunrise) and Asr ends (sunset). | Only these two ends are used because they are the same in every madhab. | `planNotifications` test |
| B3 | Qibla by the sun | Times today/tomorrow when the sun stands exactly in the Qibla direction or exactly opposite (shadow points to the Qibla). NOAA solar algorithm. | Validated against the two yearly "sun over the Kaaba" dates (28 May 09:18 UTC, 16 Jul 09:27 UTC) for Berlin, Tirana, Istanbul; says honestly when the sun is too low (e.g. December in Germany). | `sun_qibla_test.dart` |

### Deliberately not built (and why)

| Area | Features | Reason |
|---|---|---|
| Recitation checking / speech AI | #3, #4, #8, #9, #41–#43, #64, #65, #67, #85, B27 | Needs a speech model that judges recitation. Without a validated model and teacher review it would give false "correct/incorrect" verdicts about the Quran. |
| Text recognition / scanners | Halal scanner, OCR features, B21 detection parts, B26 rakʿah counter | Image/sensor detection is unreliable; a wrong "halal" or rakʿah result is a religious error. |
| Tafsir, word-by-word, morphology, asbab an-nuzul | #5, #6, #11, #44, #45, #84, #88, B25 | Needs licensed, verified source texts. Generating them with AI is not acceptable. *Update Wave 4:* morphology and five tafsir editions are now bundled (Part G); word-by-word meanings and asbab an-nuzul are still missing. |
| More hadith collections, topic index | #7, #17, #24 | Needs complete graded collections with licence; SIRAJ only shows hadith with source and grading. |
| Fiqh-heavy tools | #18, #35, #57, #59, B6, B12 inheritance, B13 kaffarah, B14 wasiyyah, B17 haid, B19, B29, makruh time windows of B1 | Rulings differ by madhab and must be reviewed by a scholar before release. |
| External services | #55, #56, #60, #71–#74, B7, B11, B15, B18, B20, B28 | Need live APIs (maps, mosque data, stock data, sighting announcements). Not built without a reliable, contracted source. |
| Hifz extras | – | "Hide every second word" (Wave 2) and the sabaq/sabqi/manzil split (Wave 3) are built. |

## Part E – Wave 2 (built and tested)

Same rule as Wave 1: only local features whose religious content is verbatim Quran or needs no ruling.

| # | Feature | What exactly | How it stays trustworthy | Tests |
|---|---|---|---|---|
| 13 | Khatm plan | Read the whole Quran (604 pages, Madani mushaf) by a chosen date. Today's portion = remaining pages ÷ remaining days, so a missed day is spread over the rest automatically. "Read" opens the reader at the first ayah of the next page; "Done", "read up to page …" or "use last reader position" record progress; undo for today. Can continue an earlier khatm. | Page boundaries come from the verified Tanzil metadata. No religious ruling involved. | `wave2_test.dart` (portions, re-planning, overdue, persistence), widget test start → done |
| 1 (extra) | Hifz: hide every second word | Practice mode in the revision: every second word is shown as a gap; then the whole verse is revealed. | The visible words are the original words; nothing is generated or changed. | unit + widget test (visible words equal the source) |
| 40 | Reflection journal | Private entries, optionally linked to the ayah of the day (Arabic + translation shown as a prompt). | Device only, part of the GDPR export, deletable. | unit + widget test |
| B16 | Debt ledger (2:282) | Owed to me / I owe, person, amount and currency, date, due date, witness, note; partial repayments, "overdue", forgive (owed-to-me only) with the note from 2:280; link to read 2:282 in the reader. | The verse is opened in the verified reader, not paraphrased; the forgive note only quotes what 2:280 says. Device only. | unit + widget test |
| 36 | Sadaqah log | Donations with recipient, note and "receipt available"; totals per year (all / with receipt); CSV export per year (UTF-8 with BOM, `;` separated for German spreadsheet apps). | No religious content; device only. | unit + widget test |
| 75 / B23 | Prayer times to calendar | .ics file with the fard prayers for 7–365 days, 10–30 minutes each, selected prayers only, optional neutral title "Busy"; shared via the system share sheet. | Times are the same calculation the app shows (location + method). | unit test (events, times, escaping, unique UIDs) + widget test |

Fixed along the way (found by the new tests): input dialogs disposed their text field during the closing animation (qada count, khatm page, repayment) – replaced by one dialog that owns its controller; the debt row overflowed on narrow screens – actions now wrap; saving right after typing could read a stale amount – the amount is now read when "Save" is tapped.

## Part F – Wave 3 (built and tested)

| # | Feature | What exactly | How it stays trustworthy | Tests |
|---|---|---|---|---|
| 1 (extra) | Hifz: sabaq / sabqi / manzil | Every memorised ayah falls in one group: sabaq (never recalled yet), sabqi (recent), manzil (held for three weeks). Due / total per group; tapping a group revises only that group. | Only a view on the user's own schedule; the verse text is unchanged. | unit test (grouping, filtered due list), widget test (group review) |
| 69 | Hifz reminder | Optional daily notification at a chosen time, only on days with due verses ("N verses due today"). Re-planned whenever the schedule changes. | Local notification, no server. | unit test (planner: days, counts, past times, ids), widget test (switch + time) |
| 75 | Islamic days to calendar | All-day events for Islamic New Year, ʿAshura, start of Ramadan, Eid al-Fitr, ʿArafah, Eid al-Adha for three Hijri years, with the user's Hijri offset and the moon-sighting note in each event. | Same Umm al-Qura dates as the in-app calendar; only generally agreed days. | unit test (18 events, dates equal the calendar, escaping), widget test |
| 48 | Learn duas by heart | Cap icon on every dua adds it to a spaced-repetition list. Revision shows the meaning, the user recites, then the full dua card is revealed exactly as in the library (verbatim text with its sources). | Nothing is generated: the prompt is the existing translation/meaning, the answer is the bundled dua. | unit + widget test |
| 77 | Habits | User-defined private habits with a 7-day check grid; "on X of the last 7 / 30 days"; deleting a habit deletes its history. Suggestions: Quran, morning/evening adhkar, sadaqah. | Deliberately no streaks, no rankings, device only. | unit + widget test |

## Part G – Wave 4: Quran study (built and tested)

Eight learning features built on two new bundled, checksummed data sets (both listed in `assets/quran/SOURCES.json`, rebuilt by `tool/build_morphology.py` and `tool/build_tafsir.py`):

* **Morphology** – Quranic Arabic Corpus v0.4 (Kais Dukes, Leeds) with the corrections of `mustafa0x/quran-morphology`: lemma, root and grammar tags for all 77,429 words. Re-encoded only, not changed. It contains **no meanings**.
* **Tafsir** – five editions taken verbatim from quran.com / QUL via `spa5k/tafsir_api` (pinned tag v1.2.3): Al-Mukhtasar (Arabic, English, Italian, Turkish; Tafsir Center for Quranic Studies) and Tafsir al-Jalalayn (Arabic).

| # | Feature | What exactly | How it stays trustworthy | Tests |
|---|---|---|---|---|
| 1 | Quran Arabic | The 300 most frequent content words (nouns/verbs with a root) with root, frequency and every verse they occur in; word page with the word highlighted in each verse; root page with all words of the root; "words of this verse" from the ayah tools with lemma, root and grammar (verb form, tense, person, gender, number, case) for every word; word flash cards with the same spaced repetition as Hifz; a word quiz (root, word type, "which verse contains this word"). | Lemmas, roots and grammar come only from the corpus. Meanings are **not** invented: the app shows the verified verse translation and says that SIRAJ has no checked word-by-word meanings. Highlighting is only drawn when the corpus word count matches the Uthmani text (9 verses differ and are shown without highlight). | `wave4_test.dart` (checksum, coverage, 112:1 roots/POS, grammar parsing, quiz correctness, deck), widget tests (add word → revise → quiz; verse words) |
| 2 | Surah journeys | Each surah split by mushaf page (short sections merged). Per section: 1 read (Arabic + translation), 2 context from the tafsir (verbatim, per verse, with author), 3 key words of the section, 4 a private reflection note, 5 a short quiz on the section's own verses; "section done" saves progress per surah. | Context is only quoted tafsir; key words come from the corpus; the quiz uses the verse text. | unit (sections, quiz, key words, progress) + widget test (section → done) |
| 3 | Adaptive plan | "My learning plan today": due Hifz verses, duas and words ordered forgotten → overdue → due, limited by a daily capacity (15/30/60); plus today's challenge, next journey section and the khatm portion. New words per day adapt to the last 14 days' success rate (< 70 % → 3, > 90 % → 10, else 5; only after 10 answers). Weak areas list. | Only the user's own local learning data; nothing is shared. | unit (ordering, capacity, adaptation, log) + widget test (plan card) |
| 4 | Tafsir comparison | Any verse: choose editions, shown one under the other (side by side on wide screens), each with full name and author; previous/next verse. Without an edition in the user's language the app says so. | Text verbatim; no summarising, no AI. | checksums, grouped-entry lookup, widget test |
| 5 | Hifz exam | Choose surah and verse range, question types (next verse, which surah, missing word, how does the verse begin / end, put four verses in order), 10/20/30 questions. Result with all mistakes linking to the reader. A wrong answer on a memorised verse puts it back into today's revision. | Questions and answers are cut from the verified Quran text only. | unit (all six kinds) + widget test |
| 6 | Topic finder | 13 topics (patience, gratitude, justice, forgiveness, fear of Allah, family, mercy, repentance, trust, truthfulness, charity, remembrance, prayer) defined as lists of corpus lemmas; all verses containing them, filterable by word; free root search. | The topic is a word search, not an interpretation – the screen says it is not a fatwa or ruling and that a verse has to be read in context with tafsir. Lemma lists were checked (e.g. "forgiveness" excludes ʿafw = "surplus", "justice" excludes qāsiṭ = "unjust"). | unit (validity, exclusions) + widget test |
| 7 | Daily challenge | Five questions a day: Quran (which surah / revelation place / verse count), Hadith (which collection – from the bundled graded collections), prophets (name in Arabic; from level 2 the Arabic verse without translation), Quran Arabic (root of a word). Every answer shows its source. Wrong answers come back on following days; three right in a row raise the level, two wrong lower it. | Only bundled verified data. No Seerah questions, because no verified Seerah source is bundled (the screen says so). | unit (every question type is correct, state flow) + widget test |
| 8 | Audio studio | Any surah range: repeat each verse 1/3/5/10×, repeat the range, speed 0.5–1.5×, mark ranges for later, record one's own recitation and play it back or compare (reciter, then own recording). | Recordings stay on the device (app folder), are never uploaded and are deleted by "delete all data". The app gives **no verdict** on the recitation – it says that tajwid has to be checked by a qualified teacher. | unit (JSON) + widget test with a fake microphone |

Entry points: Learn tab (plan card + "Quran study" section), Quran tab (chips under the khatm card) and the ayah tools (Tafsir, Words of the verse, Audio studio).

### What still needs external data or a decision

| Gap | Why it is not built | What is needed |
|---|---|---|
| Word-by-word meanings (German, Albanian, …) | No verified, licensed word-by-word translation is bundled; generating meanings is not acceptable. | A licensed word-by-word data set per language. |
| Tafsir in German and Albanian | No verified German tafsir found under a usable licence; the Albanian Saʿdi edition exists but is not bundled yet (≈ 9 MB). | A licensed German tafsir; a decision on app size / on-demand download for Albanian. |
| Seerah questions in the challenge | No verified Seerah source bundled. | A referenced Seerah text. |
| Tajwid checking of recordings | Automatic judgement of recitation would not be reliable. | Only a qualified teacher. |
| **Licences before store release** | The morphology is GPL; the tafsir texts are published by quran.com / QUL and the Tafsir Center – their permission for redistribution in a store app must be confirmed. | Legal check / written permission before publishing. |
| Revelation place | Taken from the Tanzil metadata; for a few surahs scholars differ – the challenge notes this. | – |
| Microphone on a real device | Recording is tested with a fake microphone only; the Android/iOS permissions are declared. | Manual check on a phone. |

Fixed along the way: "delete all data" now also resets the Wave 2/3 screens immediately (previously they showed old values until restart) and deletes recordings.


## Part H – SIRAJ Pro features (built and tested)

Zugang: auf der Startseite über das Logo (bei aktivem Pro „SIRAJ Pro“) oder den Pro-Knopf oben rechts; Routen unter `/home/pro/…`. Nicht mehr im Profil.

All Pro features are listed only in the "Pro-Funktionen" menu on the Pro page (`proFeatures()` in `lib/features/pro/pro_screen.dart`). Each screen is wrapped in `ProGate`, so it only works with a server-signed entitlement (or in the owner-only preview build, see `kProPreviewBuild`). All personal data stays on the device (prefs keys `siraj.pro.*`, part of the data export and of "delete local data").

| Feature | What it does | Data / honesty | Tests (`test/pro_features_test.dart`) |
|---|---|---|---|
| Seiten-Gedächtnis | Quiz: page number of a verse, right/left page, how a page begins. Source: own hifz ranges or any juz. | Page starts from the Tanzil metadata (Madani mushaf, 604 pages). Odd pages are on the right. Position within a page is not offered, because there is no verified line data. | Juz and page facts, questions always contain the true answer, verbatim verse openings |
| Verwechslungs-Trainer | Near-identical verse pairs with the differing words marked; drill "which verse is this?". Mixed-up pairs go into a review deck. | Pairs from `similar.json`, differences from a word comparison; the text is never changed. | No duplicate pairs, real differences only, marked text joins back to the verse, deck saved |
| Kopfhörer-Hifz | Plays the verse before a hifz range as a cue, then pauses before every verse. The user recites, then presses play (headphone button, lock screen or app) to hear it. Optional rating on screen feeds the hifz plan. | Uses the existing player (`playRefs(stepwise: true)`). Single press = play/pause. Double-press gestures differ between headsets and are not used. | Pause rule, cue playlist, screen shows the user's ranges |
| Tages-Revision (Audio) | Today's due hifz verses as a playlist, optionally in stepwise quiz mode. | From the hifz schedule; listening alone does not mark verses as reviewed. | Due verses in mushaf order |
| Gedächtnis-Palast | The user links sections of a surah to their own places; a walk asks for each section and reveals the verses. | Content only from the user. | Validation (range, overlap, empty), persistence, add-and-walk screen |
| Ein Vers – sieben Tage | One verse per week (suggestion from the curated verse-of-the-day list, or own choice), one step per day: read, words, tafsir, memorise, reflect, intention, look back. | Steps open existing verified tools (words, tafsir, hifz); reflection and intention are the user's words. | Week start, steps per day, persistence, new week resets |
| Ramadan-Zeitkapsel | A letter sealed until 1 Ramadan of the next Ramadan (written during Ramadan → the following year's). | Date calculated with Umm al-Qura and the user's Hijri offset; the screen says that it can differ from the moon sighting. Hidden, not encrypted; part of the export. | Opening date is 1 Ramadan, sealing, closed until the date |
| Wurzel-Netz | Graph of the roots that most strongly share verses with a chosen root, plus all words of the root. | From the Quranic Arabic Corpus annotation; ranking = shared verses / verses of either root. No meanings are added. | Links exclude the root itself, sorted, shared counts checked against the verses |
| Hifz-Karte | All 604 pages grouped by juz, coloured: not in plan, partly, whole page in plan, whole page consolidated. Tap for details. | From the user's hifz plan and the Tanzil page boundaries. "Consolidated" = last correct revision interval ≥ 21 days. | Pages cover all 6236 ayahs once; status rules; tap shows the page line |
| Hifz-Planer | Revisions due on each of the next 30 days; goal (surah or whole Quran) with a pace slider → finish date, and the pace needed for 3/6/12 months. | Plain arithmetic on the local plan; the screen says the forecast changes with every revision. | Forecast counts, remaining verses, finish date, pace, goal saved |
| Wortschatz-Abdeckung | Share of all content-word occurrences (nouns and verbs with a root) covered by the user's word deck, milestones (how many top words make 50/75/90 %), the ten most useful next words with one-tap add. | Counted from the Quranic Arabic Corpus annotation; particles are excluded and the screen says so. | Coverage counts, next words, milestones, add-all screen |
| Lernstatistik | Answers and accuracy per area over 12 weeks. | Local study log. | `test/pro_test.dart` |

Not built, on purpose: **Verse-Orte** (would need a map service and stores locations – a privacy risk for personal religious activity) and **Situations-Duas** (would need an external weather service and motion detection; not verifiable here).

Not testable in this environment: the real headphone button and lock-screen controls (Android media session). The stepwise pause logic and the playlists are unit-tested; the player itself needs a device.

## Gebet geführt üben (kostenlos)

- Route `/lernen/gebet-gefuehrt`, erreichbar aus der Lektion „Das Gebet Schritt für Schritt“.
- Auswahl Fajr (2), Dhuhr (4), Asr (4), Maghrib (3), Isha (4) Rakʿas; Rakʿa-Zähler, Schritt-Zähler, Fortschrittsbalken, automatisches Weiterschalten/Pause, Zurück/Weiter, Von vorne.
- Bewusst ohne Figur, Fotos oder KI-Bilder: nur Schritt-Titel, Fortschritt und geprüfte Texte.
- Texte ausschließlich aus geprüften Assets: Lektion `salah_steps` (6 Sprachen, Quellen), Duas mit Hadith-Quelle, Al-Fatiha aus dem Quran-Text. Keine neuen religiösen Texte.
- Tashahhud: Die Erklärung des Propheten ﷺ im Hadith (Bukhari 831) wird nicht rezitiert und ist im Dua-Text als „…“ ausgelassen (Builder-Option `skip`; jedes Teilstück bleibt wörtlich, per Test geprüft).
- Unterschiede der Rechtsschulen werden aus der Lektion angezeigt; Status „Prüfung durch Gelehrte ausstehend“ bleibt sichtbar.
