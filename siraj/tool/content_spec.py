"""Editorial spec for SIRAJ religious content.

This file contains ONLY references (which hadith / which ayah) and editorial
texts written by the SIRAJ team (titles, step explanations, meaning drafts,
transliterations). Primary-source texts (Arabic hadith text, English hadith
translation, Quran text and translations) are NEVER typed here – they are
extracted verbatim by tool/build_content_assets.py from the upstream data.

Every editorial text is marked review="pending" until a qualified scholar
(admin role scholar_reviewer) has approved it. The app shows this status.
"""

# Hadith collections and the upstream edition names (fawazahmed0/hadith-api).
COLLECTIONS = {
    'bukhari': {'de': 'Sahih al-Buchari', 'en': 'Sahih al-Bukhari', 'ar': 'صحيح البخاري'},
    'muslim': {'de': 'Sahih Muslim', 'en': 'Sahih Muslim', 'ar': 'صحيح مسلم'},
    'abudawud': {'de': 'Sunan Abi Dawud', 'en': 'Sunan Abi Dawud', 'ar': 'سنن أبي داود'},
    'tirmidhi': {'de': "Jami' at-Tirmidhi", 'en': "Jami' at-Tirmidhi", 'ar': 'جامع الترمذي'},
    'nawawi': {'de': '40 Hadithe an-Nawawi', 'en': "An-Nawawi's Forty Hadith", 'ar': 'الأربعون النووية'},
}

# Hadith references used by lessons (bundled with full Arabic + English text).
# Key: collection:hadithnumber (upstream numbering). Citation shown to users
# uses the upstream "arabicnumber" (Fu'ad 'Abd al-Baqi numbering for Muslim).
LESSON_HADITH = [
    'bukhari:1', 'bukhari:8', 'bukhari:159', 'bukhari:631', 'bukhari:757', 'bukhari:3935',
    'bukhari:38', 'bukhari:1923', 'bukhari:1957', 'bukhari:2017', 'bukhari:953', 'bukhari:1503',
    'muslim:93', 'muslim:553',
]

# --------------------------------------------------------------------------
# Duas. `seg` = index of the quoted segment (split on '"') in the Arabic
# hadith text; optional `start`/`end` = unvocalised markers that trim the
# segment (inclusive). The builder verifies markers exist and copies the
# original vocalised substring verbatim.
# --------------------------------------------------------------------------
DUA_CATEGORIES = [
    ('morning_evening', {'de': 'Morgen & Abend', 'en': 'Morning & evening', 'ar': 'أذكار الصباح والمساء', 'sq': 'Mëngjes & mbrëmje', 'it': 'Mattina e sera', 'tr': 'Sabah & akşam'}),
    ('prayer', {'de': 'Gebet', 'en': 'Prayer', 'ar': 'الصلاة', 'sq': 'Namazi', 'it': 'Preghiera', 'tr': 'Namaz'}),
    ('sleep', {'de': 'Schlafen & Aufwachen', 'en': 'Sleep & waking', 'ar': 'النوم والاستيقاظ', 'sq': 'Gjumi & zgjimi', 'it': 'Sonno e risveglio', 'tr': 'Uyku & uyanış'}),
    ('food', {'de': 'Essen & Trinken', 'en': 'Food & drink', 'ar': 'الطعام والشراب', 'sq': 'Ushqimi & pija', 'it': 'Cibo e bevande', 'tr': 'Yeme & içme'}),
    ('travel', {'de': 'Reisen', 'en': 'Travel', 'ar': 'السفر', 'sq': 'Udhëtimi', 'it': 'Viaggio', 'tr': 'Yolculuk'}),
    ('home_mosque', {'de': 'Haus, Moschee & Alltag', 'en': 'Home, mosque & daily life', 'ar': 'البيت والمسجد', 'sq': 'Shtëpia, xhamia & përditshmëria', 'it': 'Casa, moschea e quotidiano', 'tr': 'Ev, cami & günlük hayat'}),
    ('distress', {'de': 'Sorgen & Not', 'en': 'Worry & distress', 'ar': 'الهم والكرب', 'sq': 'Shqetësimi & vështirësia', 'it': 'Preoccupazione e angoscia', 'tr': 'Sıkıntı & keder'}),
    ('forgiveness', {'de': 'Vergebung', 'en': 'Forgiveness', 'ar': 'الاستغفار', 'sq': 'Falja', 'it': 'Perdono', 'tr': 'Bağışlanma'}),
    ('family', {'de': 'Familie & Eltern', 'en': 'Family & parents', 'ar': 'الأسرة والوالدين', 'sq': 'Familja & prindërit', 'it': 'Famiglia e genitori', 'tr': 'Aile & anne-baba'}),
    ('quran', {'de': 'Duas aus dem Quran', 'en': 'Duas from the Quran', 'ar': 'أدعية من القرآن', 'sq': 'Lutje nga Kurani', 'it': 'Invocazioni dal Corano', 'tr': "Kur'an'dan dualar"}),
]

# Hadith duas: translit + German meaning are SIRAJ drafts (review pending).
HADITH_DUAS = [
    dict(id='sayyid_istighfar', cat='forgiveness', ref='bukhari:6306', seg=1, start='اللهم انت ربي', repeat=1,
         translit="Allāhumma anta rabbī, lā ilāha illā anta, khalaqtanī wa ana ʿabduk, wa ana ʿalā ʿahdika wa waʿdika mastaṭaʿt, aʿūdhu bika min sharri mā ṣanaʿt, abūʾu laka bi-niʿmatika ʿalayya wa abūʾu laka bi-dhanbī, faghfir lī fa-innahu lā yaghfiru adh-dhunūba illā ant.",
         de='O Allah, Du bist mein Herr, es gibt keinen Gott außer Dir. Du hast mich erschaffen und ich bin Dein Diener. Ich halte an meinem Bund und Versprechen Dir gegenüber fest, so gut ich kann. Ich suche Zuflucht bei Dir vor dem Übel dessen, was ich getan habe. Ich erkenne Deine Gnade über mich an und bekenne Dir meine Sünde – so vergib mir, denn niemand vergibt die Sünden außer Dir.',
         also=['morning_evening']),
    dict(id='evening_mulk', cat='morning_evening', ref='muslim:6907', seg=1, repeat=1,
         translit='Amsaynā wa amsal-mulku lillāh, wal-ḥamdu lillāh, lā ilāha illallāhu waḥdahū lā sharīka lah.',
         de='Wir haben den Abend erreicht und die Herrschaft gehört Allah. Alles Lob gebührt Allah. Es gibt keinen Gott außer Allah, Er allein, ohne Teilhaber.'),
    dict(id='bika_asbahna', cat='morning_evening', ref='tirmidhi:3391', seg=1, start='اللهم بك اصبحنا', end='واليك المصير', repeat=1,
         translit='Allāhumma bika aṣbaḥnā wa bika amsaynā wa bika naḥyā wa bika namūtu wa ilaykal-maṣīr.',
         de='O Allah, durch Dich erreichen wir den Morgen und durch Dich den Abend, durch Dich leben wir und durch Dich sterben wir, und zu Dir ist die Heimkehr.'),
    dict(id='bismillah_la_yadurru', cat='morning_evening', ref='tirmidhi:3388', seg=1, start='بسم الله الذي', end='وهو السميع العليم', repeat=3,
         translit="Bismillāhil-ladhī lā yaḍurru maʿasmihī shayʾun fil-arḍi wa lā fis-samāʾi wa huwas-samīʿul-ʿalīm.",
         de='Im Namen Allahs, mit dessen Namen nichts auf der Erde und nichts im Himmel schaden kann, und Er ist der Allhörende, der Allwissende.'),
    dict(id='subhanallah_wabihamdihi', cat='morning_evening', ref='bukhari:6405', seg=1, start='سبحان الله وبحمده', end='سبحان الله وبحمده', repeat=100,
         translit='Subḥānallāhi wa biḥamdih.', de='Gepriesen sei Allah und Lob sei Ihm.'),
    dict(id='opening_baid', cat='prayer', ref='bukhari:744', seg=1, start='اللهم باعد', repeat=1,
         translit="Allāhumma bāʿid baynī wa bayna khaṭāyāya kamā bāʿadta baynal-mashriqi wal-maghrib. Allāhumma naqqinī minal-khaṭāyā kamā yunaqqath-thawbul-abyaḍu minad-danas. Allāhummaghsil khaṭāyāya bil-māʾi wath-thalji wal-barad.",
         de='O Allah, entferne mich von meinen Sünden, so wie Du den Osten vom Westen entfernt hast. O Allah, reinige mich von den Sünden, wie ein weißes Gewand vom Schmutz gereinigt wird. O Allah, wasche meine Sünden ab mit Wasser, Schnee und Hagel.'),
    dict(id='ruku', cat='prayer', ref='muslim:1814', seg=1, repeat=3,
         translit='Subḥāna rabbiyal-ʿaẓīm.', de='Gepriesen sei mein Herr, der Gewaltige.'),
    dict(id='rising_ruku', cat='prayer', ref='muslim:1814', seg=7, repeat=1,
         translit='Samiʿallāhu liman ḥamidah, rabbanā lakal-ḥamd.', de='Allah hört den, der Ihn lobt. Unser Herr, Dir gebührt das Lob.'),
    dict(id='sujud', cat='prayer', ref='muslim:1814', seg=5, repeat=3,
         translit="Subḥāna rabbiyal-aʿlā.", de='Gepriesen sei mein Herr, der Höchste.'),
    # skip: the Prophet's ﷺ explanation inside the hadith is not recited.
    dict(id='tashahhud', cat='prayer', ref='bukhari:831', seg=1, start='التحيات لله', end='عبده ورسوله', repeat=1,
         skip=[('فانكم اذا قلتموها', 'السماء والارض')],
         translit="At-taḥiyyātu lillāhi waṣ-ṣalawātu waṭ-ṭayyibāt, as-salāmu ʿalayka ayyuhan-nabiyyu wa raḥmatullāhi wa barakātuh, as-salāmu ʿalaynā wa ʿalā ʿibādillāhiṣ-ṣāliḥīn … ashhadu an lā ilāha illallāh, wa ashhadu anna Muḥammadan ʿabduhū wa rasūluh.",
         de='Alle Grüße, Gebete und guten Worte gebühren Allah. Friede sei mit dir, o Prophet, und die Barmherzigkeit Allahs und Sein Segen. Friede sei mit uns und mit den rechtschaffenen Dienern Allahs … Ich bezeuge, dass es keinen Gott außer Allah gibt, und ich bezeuge, dass Muhammad Sein Diener und Gesandter ist.'),
    dict(id='salawat_ibrahimiyya', cat='prayer', ref='bukhari:3370', seg=1, start='اللهم صل', repeat=1,
         translit="Allāhumma ṣalli ʿalā Muḥammadin wa ʿalā āli Muḥammad, kamā ṣallayta ʿalā Ibrāhīma wa ʿalā āli Ibrāhīm, innaka ḥamīdun majīd. Allāhumma bārik ʿalā Muḥammadin wa ʿalā āli Muḥammad, kamā bārakta ʿalā Ibrāhīma wa ʿalā āli Ibrāhīm, innaka ḥamīdun majīd.",
         de='O Allah, segne Muhammad und die Familie Muhammads, wie Du Ibrahim und die Familie Ibrahims gesegnet hast; Du bist der Lobenswerte, der Ruhmreiche. O Allah, gib Muhammad und der Familie Muhammads Barakah, wie Du Ibrahim und der Familie Ibrahims Barakah gegeben hast; Du bist der Lobenswerte, der Ruhmreiche.'),
    dict(id='after_prayer_tasbih', cat='prayer', ref='muslim:1352', seg=1, repeat=33,
         translit='Subḥānallāh (33×), al-ḥamdu lillāh (33×), Allāhu akbar (33×), lā ilāha illallāhu waḥdahū lā sharīka lah, lahul-mulku wa lahul-ḥamdu wa huwa ʿalā kulli shayʾin qadīr.',
         de='Wer nach jedem Gebet 33-mal „Subhanallah“, 33-mal „Alhamdulillah“ und 33-mal „Allahu akbar“ sagt und zur Vollendung der Hundert „Es gibt keinen Gott außer Allah …“ spricht – (der Hadith nennt die Vergebung der Sünden als Lohn).'),
    dict(id='after_wudu', cat='prayer', ref='muslim:553', seg=3, start='اشهد ان لا', end='عبد الله ورسوله', repeat=1,
         translit="Ashhadu an lā ilāha illallāh, wa anna Muḥammadan ʿabdullāhi wa rasūluh.",
         de='Ich bezeuge, dass es keinen Gott außer Allah gibt, und dass Muhammad Allahs Diener und Gesandter ist.'),
    dict(id='before_sleep', cat='sleep', ref='bukhari:6312', seg=1, repeat=1,
         translit='Bismika amūtu wa aḥyā.', de='In Deinem Namen sterbe ich und lebe ich.'),
    dict(id='wake_up', cat='sleep', ref='bukhari:6312', seg=3, repeat=1,
         translit='Al-ḥamdu lillāhil-ladhī aḥyānā baʿda mā amātanā wa ilayhin-nushūr.',
         de='Lob sei Allah, der uns lebendig gemacht hat, nachdem Er uns sterben ließ, und zu Ihm ist die Auferstehung.'),
    dict(id='bismika_rabbi', cat='sleep', ref='bukhari:6320', seg=1, start='باسمك رب', repeat=1,
         translit="Bismika rabbī waḍaʿtu janbī, wa bika arfaʿuh, in amsakta nafsī farḥamhā, wa in arsaltahā faḥfaẓhā bimā taḥfaẓu bihī ʿibādakaṣ-ṣāliḥīn.",
         de='In Deinem Namen, mein Herr, lege ich mich nieder, und durch Dich erhebe ich mich. Wenn Du meine Seele zurückhältst, so erbarme Dich ihrer, und wenn Du sie zurückschickst, so beschütze sie, wie Du Deine rechtschaffenen Diener beschützt.'),
    dict(id='before_eating', cat='food', ref='bukhari:5376', seg=1, start='يا غلام', repeat=1,
         translit='Bismillāh.', de='„O Junge, sprich den Namen Allahs (Bismillah), iss mit deiner rechten Hand und iss von dem, was vor dir liegt.“'),
    dict(id='after_eating', cat='food', ref='bukhari:5458', seg=1, repeat=1,
         translit='Al-ḥamdu lillāhi kathīran ṭayyiban mubārakan fīh, ghayra makfiyyin wa lā muwaddaʿin wa lā mustaghnan ʿanhu rabbanā.',
         de='Lob sei Allah, viel, gutes und gesegnetes Lob – ein Lob, das nie genügt, nie aufgegeben wird und auf das man nie verzichten kann, unser Herr.'),
    dict(id='breaking_fast', cat='food', ref='abudawud:2357', seg=1, repeat=1,
         translit="Dhahabaẓ-ẓamaʾu wabtallatil-ʿurūqu wa thabatal-ajru in shāʾallāh.",
         de='Der Durst ist vergangen, die Adern sind befeuchtet und der Lohn ist – so Allah will – sicher.', also=['ramadan']),
    dict(id='travel', cat='travel', ref='muslim:3275', seg=1, repeat=1,
         translit="Subḥānal-ladhī sakhkhara lanā hādhā wa mā kunnā lahū muqrinīn, wa innā ilā rabbinā lamunqalibūn. Allāhumma innā nasʾaluka fī safarinā hādhal-birra wat-taqwā, wa minal-ʿamali mā tarḍā …",
         de='Gepriesen sei Der, Der uns dies dienstbar gemacht hat, wozu wir selbst nicht imstande gewesen wären, und wahrlich, zu unserem Herrn kehren wir zurück. O Allah, wir bitten Dich auf dieser unserer Reise um Güte und Gottesfurcht und um Taten, mit denen Du zufrieden bist …'),
    dict(id='travel_return', cat='travel', ref='muslim:3275', seg=3, repeat=1,
         translit='Āyibūna tāʾibūna ʿābidūna li-rabbinā ḥāmidūn.', de='Wir kehren zurück, bereuend, (Allah) dienend und unseren Herrn lobpreisend.'),
    dict(id='leaving_home', cat='home_mosque', ref='abudawud:5095', seg=1, start='بسم الله', repeat=1,
         translit="Bismillāh, tawakkaltu ʿalallāh, lā ḥawla wa lā quwwata illā billāh.",
         de='Im Namen Allahs, ich vertraue auf Allah; es gibt keine Macht und keine Kraft außer bei Allah.'),
    dict(id='entering_mosque', cat='home_mosque', ref='muslim:1652', seg=1, start='اللهم افتح', end='ابواب رحمتك', repeat=1,
         translit="Allāhummaftaḥ lī abwāba raḥmatik.", de='O Allah, öffne mir die Tore Deiner Barmherzigkeit.'),
    dict(id='leaving_mosque', cat='home_mosque', ref='muslim:1652', seg=1, start='اللهم اني اسالك', repeat=1,
         translit="Allāhumma innī asʾaluka min faḍlik.", de='O Allah, ich bitte Dich um Deine Huld.'),
    dict(id='entering_toilet', cat='home_mosque', ref='bukhari:142', seg=1, repeat=1,
         translit="Allāhumma innī aʿūdhu bika minal-khubuthi wal-khabāʾith.", de='O Allah, ich suche Zuflucht bei Dir vor den bösen männlichen und weiblichen (Dschinn).'),
    dict(id='leaving_toilet', cat='home_mosque', ref='abudawud:30', seg=1, repeat=1,
         translit="Ghufrānak.", de='(Ich bitte um) Deine Vergebung.'),
    dict(id='sneezing', cat='home_mosque', ref='bukhari:6224', seg=1, start='الحمد لله', repeat=1,
         translit="Al-ḥamdu lillāh – Yarḥamukallāh – Yahdīkumullāhu wa yuṣliḥu bālakum.",
         de='Wer niest, sagt „Alhamdulillah“; der andere antwortet „Yarhamukallah“ (Allah erbarme sich deiner); darauf sagt der Niesende „Yahdikumullah wa yuslihu balakum“ (Allah leite euch und bessere euren Zustand).'),
    dict(id='rain', cat='home_mosque', ref='bukhari:1032', seg=1, repeat=1,
         translit="Ṣayyiban nāfiʿā.", de='(O Allah, lass ihn) einen nützlichen Regen (sein).'),
    dict(id='worry', cat='distress', ref='bukhari:6369', seg=1, repeat=1,
         translit="Allāhumma innī aʿūdhu bika minal-hammi wal-ḥazan, wal-ʿajzi wal-kasal, wal-jubni wal-bukhl, wa ḍalaʿid-dayn, wa ghalabatir-rijāl.",
         de='O Allah, ich suche Zuflucht bei Dir vor Sorge und Kummer, vor Unvermögen und Faulheit, vor Feigheit und Geiz, vor der Last der Schulden und davor, von Menschen überwältigt zu werden.'),
    dict(id='karb', cat='distress', ref='bukhari:6346', seg=1, repeat=1,
         translit="Lā ilāha illallāhul-ʿaẓīmul-ḥalīm, lā ilāha illallāhu rabbul-ʿarshil-ʿaẓīm, lā ilāha illallāhu rabbus-samāwāti wa rabbul-arḍi wa rabbul-ʿarshil-karīm.",
         de='Es gibt keinen Gott außer Allah, dem Gewaltigen, dem Nachsichtigen. Es gibt keinen Gott außer Allah, dem Herrn des gewaltigen Thrones. Es gibt keinen Gott außer Allah, dem Herrn der Himmel, dem Herrn der Erde und dem Herrn des edlen Thrones.'),
    dict(id='rabbana_atina', cat='quran', ref='bukhari:6389', seg=1, repeat=1,
         translit="Allāhumma rabbanā ātinā fid-dunyā ḥasanatan wa fil-ākhirati ḥasanatan wa qinā ʿadhāban-nār.",
         de='O Allah, unser Herr, gib uns im Diesseits Gutes und im Jenseits Gutes und bewahre uns vor der Strafe des Feuers.'),
    dict(id='laylat_al_qadr', cat='forgiveness', ref='tirmidhi:3513', seg=1, start='اللهم انك', repeat=1,
         translit="Allāhumma innaka ʿafuwwun karīmun tuḥibbul-ʿafwa faʿfu ʿannī.",
         de='O Allah, Du bist der Verzeihende, der Edle, Du liebst das Verzeihen, so verzeih mir.', also=['ramadan']),
]

# Quran duas: text, transliteration and translations come from the verified
# Quran assets at runtime; only the reference is stored.
QURAN_DUAS = [
    dict(id='q_2_201', cat='quran', ayahs=[(2, 201)]),
    dict(id='q_2_286', cat='quran', ayahs=[(2, 286)]),
    dict(id='q_3_8', cat='quran', ayahs=[(3, 8)]),
    dict(id='q_7_23', cat='forgiveness', ayahs=[(7, 23)]),
    dict(id='q_20_114', cat='quran', ayahs=[(20, 114)]),
    dict(id='q_21_87', cat='distress', ayahs=[(21, 87)]),
    dict(id='q_18_10', cat='quran', ayahs=[(18, 10)]),
    dict(id='q_14_40', cat='family', ayahs=[(14, 40), (14, 41)]),
    dict(id='q_17_24', cat='family', ayahs=[(17, 24)]),
    dict(id='q_25_74', cat='family', ayahs=[(25, 74)]),
    dict(id='q_46_15', cat='family', ayahs=[(46, 15)]),
    dict(id='q_2_127', cat='quran', ayahs=[(2, 127)]),
    dict(id='q_23_118', cat='forgiveness', ayahs=[(23, 118)]),
    dict(id='q_3_147', cat='forgiveness', ayahs=[(3, 147)]),
]

# --------------------------------------------------------------------------
# Lessons. Texts are SIRAJ summaries (de/en), review pending. Every lesson
# lists its primary sources: 'q:S:A' (Quran ayah, text from Quran assets),
# 'h:collection:number' (bundled hadith), 'd:dua_id' (dua card).
# Madhab notes describe well-known positions of the four Sunni schools and
# must be confirmed by a scholar before review status becomes "approved".
# --------------------------------------------------------------------------
def S(de, en, refs=(), dua=None):
    return {'de': de, 'en': en, 'refs': list(refs), 'dua': dua}

LESSONS = [
  dict(id='wudu', section='salah', icon='water',
    title={'de': 'Wudu – die rituelle Waschung', 'en': 'Wudu – ritual ablution'},
    intro=S('Die Waschung (Wudu) ist Voraussetzung für das Gebet. Ihre Pflichtteile nennt der Quran in Sure 5, Vers 6; die Ausführung des Propheten ﷺ beschreibt ʿUthman ibn ʿAffan.',
            'Ablution (wudu) is a precondition of prayer. Its obligatory parts are named in Quran 5:6; ʿUthman ibn ʿAffan described how the Prophet ﷺ performed it.',
            ['q:5:6', 'h:bukhari:159']),
    steps=[
      S('Absicht (Niyya) im Herzen fassen und „Bismillah“ sagen.', 'Make the intention (niyya) in the heart and say “Bismillah”.', ['h:bukhari:1']),
      S('Die Hände dreimal waschen.', 'Wash the hands three times.', ['h:bukhari:159']),
      S('Dreimal den Mund ausspülen und die Nase reinigen.', 'Rinse the mouth and clean the nose three times.', ['h:bukhari:159']),
      S('Das Gesicht dreimal waschen.', 'Wash the face three times.', ['q:5:6', 'h:bukhari:159']),
      S('Die Arme bis einschließlich der Ellenbogen dreimal waschen, rechts zuerst.', 'Wash the arms up to and including the elbows three times, right first.', ['q:5:6', 'h:bukhari:159']),
      S('Mit nassen Händen über den Kopf streichen.', 'Wipe over the head with wet hands.', ['q:5:6', 'h:bukhari:159']),
      S('Die Füße bis einschließlich der Knöchel dreimal waschen, rechts zuerst.', 'Wash the feet up to and including the ankles three times, right first.', ['q:5:6', 'h:bukhari:159']),
      S('Nach der Waschung das Glaubensbekenntnis sprechen.', 'After ablution, say the testimony of faith.', ['h:muslim:553'], dua='after_wudu'),
    ],
    madhab=[
      S('Kopf bestreichen: Hanafiten – mindestens ein Viertel des Kopfes; Schafiiten – ein Teil genügt; Malikiten und Hanbaliten – der ganze Kopf.',
        'Wiping the head: Hanafi – at least a quarter; Shafiʿi – any part suffices; Maliki and Hanbali – the whole head.'),
      S('Absicht (Niyya): nach Malikiten, Schafiiten und Hanbaliten Pflicht für die Gültigkeit; nach Hanafiten Sunna.',
        'Intention: required for validity according to Maliki, Shafiʿi and Hanbali; sunna according to Hanafi.'),
      S('Reihenfolge der Glieder: bei Schafiiten und Hanbaliten Pflicht; bei Hanafiten und Malikiten Sunna.',
        'Order of the limbs: obligatory for Shafiʿi and Hanbali; sunna for Hanafi and Maliki.'),
    ]),
  dict(id='salah_basics', section='salah', icon='clock',
    title={'de': 'Die fünf täglichen Gebete', 'en': 'The five daily prayers'},
    intro=S('Das Gebet ist zu festgesetzten Zeiten vorgeschrieben (Quran 4:103) und eine der fünf Säulen des Islam. Die Pflicht-Rakʿas: Fajr 2, Dhuhr 4, ʿAsr 4, Maghrib 3, ʿIsha 4.',
            'Prayer is prescribed at fixed times (Quran 4:103) and is one of the five pillars of Islam. Obligatory rakʿahs: Fajr 2, Dhuhr 4, ʿAsr 4, Maghrib 3, ʿIsha 4.',
            ['q:4:103', 'h:bukhari:8', 'h:bukhari:3935']),
    steps=[
      S('Fajr – 2 Rakʿas, laut rezitiert. Zeit: Morgendämmerung bis Sonnenaufgang.', 'Fajr – 2 rakʿahs, recited aloud. Time: dawn until sunrise.', ['h:bukhari:3935']),
      S('Dhuhr – 4 Rakʿas, leise. Zeit: nach dem Zenit.', 'Dhuhr – 4 rakʿahs, silent. Time: after the zenith.', ['h:bukhari:3935']),
      S('ʿAsr – 4 Rakʿas, leise. Zeit: Nachmittag (Berechnung je nach Rechtsschule, siehe Gebetszeiten-Einstellungen).', 'ʿAsr – 4 rakʿahs, silent. Time: afternoon (calculation depends on school, see prayer-time settings).', ['h:bukhari:3935']),
      S('Maghrib – 3 Rakʿas, die ersten zwei laut. Zeit: nach Sonnenuntergang.', 'Maghrib – 3 rakʿahs, first two aloud. Time: after sunset.', ['h:bukhari:3935']),
      S('ʿIsha – 4 Rakʿas, die ersten zwei laut. Zeit: nach Einbruch der Nacht.', 'ʿIsha – 4 rakʿahs, first two aloud. Time: after nightfall.', ['h:bukhari:3935']),
    ],
    madhab=[
      S('ʿAsr-Beginn: Mehrheit (Malikiten, Schafiiten, Hanbaliten) – Schatten gleich Gegenstandslänge; Hanafiten – doppelte Länge. In SIRAJ unter Gebet → Einstellungen wählbar.',
        'Start of ʿAsr: majority (Maliki, Shafiʿi, Hanbali) – shadow equals object length; Hanafi – twice the length. Selectable in SIRAJ under Prayer → Settings.'),
      S('Witr: bei Hanafiten wajib (verpflichtend), bei der Mehrheit stark empfohlene Sunna.', 'Witr: wajib for Hanafi, a strongly recommended sunna for the majority.'),
    ]),
  dict(id='salah_steps', section='salah', icon='pray',
    title={'de': 'Das Gebet Schritt für Schritt', 'en': 'Prayer step by step'},
    intro=S('Der Prophet ﷺ sagte: „Betet, wie ihr mich beten gesehen habt.“ Den Ablauf lehrte er auch dem Mann, der sein Gebet nicht richtig verrichtete.',
            'The Prophet ﷺ said: “Pray as you have seen me praying.” He also taught the sequence to the man who did not pray correctly.',
            ['h:bukhari:631', 'h:bukhari:757']),
    steps=[
      S('Stehen (Qiyam), zur Qibla gewandt, Absicht fassen.', 'Stand (qiyam) facing the Qibla and make the intention.', ['h:bukhari:757', 'h:bukhari:1']),
      S('Eröffnungs-Takbir: „Allahu akbar“ sagen und die Hände heben.', 'Opening takbir: say “Allahu akbar” and raise the hands.', ['h:bukhari:757']),
      S('Eröffnungsbittgebet (empfohlen), dann Al-Fatiha rezitieren.', 'Opening supplication (recommended), then recite Al-Fatiha.', ['h:bukhari:744', 'q:1:1'], dua='opening_baid'),
      S('In den ersten beiden Rakʿas nach der Fatiha weitere Verse rezitieren.', 'In the first two rakʿahs recite further verses after Al-Fatiha.', ['h:bukhari:757']),
      S('Verbeugung (Rukuʿ): ruhig verharren.', 'Bowing (rukuʿ): remain still.', ['h:bukhari:757', 'h:muslim:1814'], dua='ruku'),
      S('Aufrichten (Iʿtidal) bis man gerade steht.', 'Rise (iʿtidal) until standing straight.', ['h:bukhari:757', 'h:muslim:1814'], dua='rising_ruku'),
      S('Niederwerfung (Sujud): ruhig verharren.', 'Prostration (sujud): remain still.', ['h:bukhari:757', 'h:muslim:1814'], dua='sujud'),
      S('Aufsitzen zwischen den Niederwerfungen, dann zweite Niederwerfung.', 'Sit between the two prostrations, then the second prostration.', ['h:bukhari:757']),
      S('Nach jeder zweiten Rakʿa sitzen und den Taschahhud sprechen.', 'After every second rakʿah sit and recite the tashahhud.', ['h:bukhari:831'], dua='tashahhud'),
      S('Im letzten Sitzen nach dem Taschahhud die Salawat auf den Propheten ﷺ.', 'In the final sitting, after the tashahhud, send blessings on the Prophet ﷺ.', ['h:bukhari:3370'], dua='salawat_ibrahimiyya'),
      S('Mit dem Friedensgruß nach rechts und links beenden.', 'End with the greeting of peace to the right and left.', []),
    ],
    madhab=[
      S('Hände im Stehen: Hanafiten – unter dem Nabel; Schafiiten – unter der Brust, über dem Nabel; Hanbaliten – meist unter dem Nabel; bei Malikiten verbreitet: Arme seitlich herabhängen lassen.',
        'Hands while standing: Hanafi – below the navel; Shafiʿi – below the chest, above the navel; Hanbali – usually below the navel; widespread among Maliki: arms at the sides.'),
      S('Hände heben: Hanafiten und Malikiten (verbreitete Ansicht) – nur beim Eröffnungs-Takbir; Schafiiten und Hanbaliten – auch vor und nach dem Rukuʿ.',
        'Raising the hands: Hanafi and Maliki (common view) – only at the opening takbir; Shafiʿi and Hanbali – also before and after rukuʿ.'),
      S('Fatiha hinter dem Imam: Hanafiten – der Betende rezitiert nicht; Schafiiten – Pflicht; Malikiten und Hanbaliten – bei lauten Gebeten zuhören, bei leisen rezitieren.',
        'Fatiha behind the imam: Hanafi – the follower does not recite; Shafiʿi – obligatory; Maliki and Hanbali – listen in loud prayers, recite in silent ones.'),
    ]),
  dict(id='pillars', section='basics', icon='pillars',
    title={'de': 'Die fünf Säulen des Islam', 'en': 'The five pillars of Islam'},
    intro=S('Der Prophet ﷺ sagte: Der Islam ist auf fünf (Säulen) gebaut.', 'The Prophet ﷺ said: Islam is built upon five.', ['h:bukhari:8']),
    steps=[
      S('Schahada – bezeugen, dass es keinen Gott außer Allah gibt und Muhammad Allahs Gesandter ist.', 'Shahada – testifying that there is no god but Allah and Muhammad is the Messenger of Allah.', ['h:bukhari:8']),
      S('Salah – das Gebet verrichten.', 'Salah – establishing prayer.', ['h:bukhari:8', 'q:4:103']),
      S('Zakah – die Pflichtabgabe entrichten.', 'Zakah – paying the obligatory alms.', ['h:bukhari:8', 'q:9:60']),
      S('Hajj – die Pilgerfahrt (für den, der dazu fähig ist).', 'Hajj – the pilgrimage (for whoever is able).', ['h:bukhari:8', 'q:3:97']),
      S('Saum – das Fasten im Ramadan.', 'Sawm – fasting in Ramadan.', ['h:bukhari:8', 'q:2:183']),
    ]),
  dict(id='iman', section='basics', icon='star',
    title={'de': 'Die sechs Glaubensartikel', 'en': 'The six articles of faith'},
    intro=S('Im Hadith Jibril beschreibt der Prophet ﷺ den Glauben (Iman).', 'In the hadith of Jibril the Prophet ﷺ describes faith (iman).', ['h:muslim:93', 'q:2:285']),
    steps=[
      S('Glaube an Allah.', 'Belief in Allah.', ['h:muslim:93']),
      S('Glaube an Seine Engel.', 'Belief in His angels.', ['h:muslim:93']),
      S('Glaube an Seine Bücher.', 'Belief in His books.', ['h:muslim:93']),
      S('Glaube an Seine Gesandten.', 'Belief in His messengers.', ['h:muslim:93']),
      S('Glaube an den Jüngsten Tag.', 'Belief in the Last Day.', ['h:muslim:93']),
      S('Glaube an die Vorherbestimmung (Qadar), das Gute wie das Schlechte.', 'Belief in divine decree (qadar), the good and the bad.', ['h:muslim:93']),
    ]),
  dict(id='fasting', section='ramadan', icon='moon',
    title={'de': 'Das Fasten im Ramadan', 'en': 'Fasting in Ramadan'},
    intro=S('Das Fasten ist vorgeschrieben (Quran 2:183). Gefastet wird von der Morgendämmerung (Fajr) bis zum Sonnenuntergang (Maghrib) (Quran 2:187).',
            'Fasting is prescribed (Quran 2:183). One fasts from dawn (Fajr) until sunset (Maghrib) (Quran 2:187).', ['q:2:183', 'q:2:187']),
    steps=[
      S('Wer krank oder auf Reisen ist, holt die versäumten Tage später nach.', 'Whoever is ill or travelling makes up the missed days later.', ['q:2:184', 'q:2:185']),
      S('Das Sahur (Vormahlzeit) ist gesegnet.', 'The pre-dawn meal (suhoor) is blessed.', ['h:bukhari:1923']),
      S('Das Fastenbrechen nicht hinauszögern.', 'Do not delay breaking the fast.', ['h:bukhari:1957'], dua='breaking_fast'),
      S('Wer Ramadan aus Glauben und in Erwartung des Lohnes fastet, dem werden frühere Sünden vergeben.', 'Whoever fasts Ramadan out of faith and seeking reward, his past sins are forgiven.', ['h:bukhari:38']),
      S('Die Nacht der Bestimmung (Laylat al-Qadr) in den ungeraden Nächten der letzten zehn Tage suchen.', 'Seek the Night of Decree in the odd nights of the last ten days.', ['h:bukhari:2017', 'q:97:1'], dua='laylat_al_qadr'),
    ]),
  dict(id='eid', section='ramadan', icon='gift',
    title={'de': 'Eid al-Fitr & Zakat al-Fitr', 'en': 'Eid al-Fitr & Zakat al-Fitr'},
    intro=S('Am Ende des Ramadan wird die Zakat al-Fitr entrichtet und das Fest des Fastenbrechens gefeiert.', 'At the end of Ramadan, Zakat al-Fitr is paid and the festival of breaking the fast is celebrated.', ['h:bukhari:1503']),
    steps=[
      S('Zakat al-Fitr: ein Saʿ (Hohlmaß) Datteln oder Gerste für jede muslimische Person, vor dem Festgebet zu entrichten.', 'Zakat al-Fitr: one saʿ of dates or barley for every Muslim, to be given before the Eid prayer.', ['h:bukhari:1503']),
      S('Vor dem Festgebet am Eid al-Fitr eine ungerade Zahl Datteln essen.', 'Eat an odd number of dates before the Eid al-Fitr prayer.', ['h:bukhari:953']),
    ],
    madhab=[
      S('Zakat al-Fitr in Geld: nach Hanafiten zulässig; nach Mehrheit (Malikiten, Schafiiten, Hanbaliten) in Grundnahrungsmitteln.', 'Zakat al-Fitr in money: permitted by Hanafi; the majority (Maliki, Shafiʿi, Hanbali) require staple food.'),
    ]),
  dict(id='zakat', section='ramadan', icon='coins',
    title={'de': 'Zakat – Grundlagen', 'en': 'Zakat – basics'},
    intro=S('Zakat ist eine Säule des Islam; die Empfängergruppen nennt Quran 9:60. Auf Gold, Silber, Geld und Handelsware, die ein Mondjahr lang den Mindestbetrag (Nisab) erreichen, werden 2,5 % entrichtet.',
            'Zakat is a pillar of Islam; the recipients are named in Quran 9:60. On gold, silver, money and trade goods that reach the minimum (nisab) for a lunar year, 2.5% is due.',
            ['h:bukhari:8', 'q:9:60']),
    steps=[
      S('Nisab Gold: 85 g (verbreitete Umrechnung von 20 Mithqal).', 'Gold nisab: 85 g (common conversion of 20 mithqal).', []),
      S('Nisab Silber: 595 g (verbreitete Umrechnung von 200 Dirham).', 'Silver nisab: 595 g (common conversion of 200 dirhams).', []),
      S('Satz: 2,5 % (ein Vierzigstel) des zakatpflichtigen Vermögens.', 'Rate: 2.5% (one fortieth) of zakatable wealth.', []),
    ],
    madhab=[
      S('Geld-Nisab: Viele heutige Gelehrte richten sich nach Gold, andere nach Silber (dem für Bedürftige günstigeren Wert). Der Rechner zeigt beide.', 'Cash nisab: many contemporary scholars use gold, others silver (more favourable to the poor). The calculator shows both.'),
    ]),
  dict(id='halal_haram', section='basics', icon='leaf',
    title={'de': 'Halal & Haram bei Speisen', 'en': 'Halal & haram in food'},
    intro=S('Allah gebietet, von dem Guten und Erlaubten zu essen, und nennt im Quran die verbotenen Speisen.', 'Allah commands eating from what is good and lawful and names the forbidden foods in the Quran.', ['q:2:168', 'q:2:172']),
    steps=[
      S('Verboten: Verendetes, Blut, Schweinefleisch und was einem anderen als Allah geweiht wurde – außer in einer Notlage.', 'Forbidden: carrion, blood, pork and what is dedicated to other than Allah – except in necessity.', ['q:2:173', 'q:5:3']),
      S('Berauschendes (Khamr) und Glücksspiel sind verboten.', 'Intoxicants (khamr) and gambling are forbidden.', ['q:5:90']),
    ]),
  dict(id='adab', section='basics', icon='heart',
    title={'de': 'Gutes Benehmen (Adab)', 'en': 'Good manners (adab)'},
    intro=S('Ausgewählte Hadithe aus den 40 Hadithen von an-Nawawi zum Verhalten gegenüber Allah und den Menschen.', 'Selected hadiths from an-Nawawi’s Forty on conduct towards Allah and people.', ['h:nawawi:13', 'h:nawawi:15', 'h:nawawi:18']),
    steps=[
      S('Seinem Bruder wünschen, was man sich selbst wünscht.', 'Wish for your brother what you wish for yourself.', ['h:nawawi:13']),
      S('Gutes sprechen oder schweigen; Nachbarn und Gäste ehren.', 'Speak good or remain silent; honour neighbours and guests.', ['h:nawawi:15']),
      S('Allah fürchten, wo immer man ist; einer schlechten Tat eine gute folgen lassen; gut mit Menschen umgehen.', 'Fear Allah wherever you are; follow a bad deed with a good one; treat people well.', ['h:nawawi:18']),
    ]),
]

# Arabic, Albanian, Italian and Turkish versions of every lesson text
# (tool/lesson_translations.py). Missing translations stop the build.
from lesson_translations import localize as _localize  # noqa: E402
LESSONS = [
    {**l,
     'title': _localize(l['title']),
     'intro': _localize(l['intro']),
     'steps': [_localize(x) for x in l['steps']],
     **({'madhab': [_localize(x) for x in l['madhab']]} if 'madhab' in l else {})}
    for l in LESSONS
]

# Prophets named in the Quran. `match` = words that must occur in the English
# (Rowwad) translation of the cited ayah; verified by the builder.
PROPHETS = [
    ('adam', 'Adam', 'آدم', (2, 31), ['Adam']),
    ('idris', 'Idris', 'إدريس', (19, 56), ['Idrīs', 'Idris']),
    ('nuh', 'Nuh (Noah)', 'نوح', (71, 1), ['Noah', 'Nūḥ', 'Nuh']),
    ('hud', 'Hud', 'هود', (11, 50), ['Hūd', 'Hud']),
    ('salih', 'Salih', 'صالح', (11, 61), ['Ṣāliḥ', 'Salih', 'Sālih', 'Saleh']),
    ('ibrahim', 'Ibrahim (Abraham)', 'إبراهيم', (2, 124), ['Abraham', 'Ibrāhīm', 'Ibrahim']),
    ('lut', 'Lut (Lot)', 'لوط', (11, 81), ['Lot', 'Lūṭ', 'Lut']),
    ('ismail', 'Ismail (Ismael)', 'إسماعيل', (19, 54), ['Ishmael', 'Ismāʿīl', 'Ismail', 'Ismā‘īl']),
    ('ishaq', 'Ishaq (Isaak)', 'إسحاق', (37, 112), ['Isaac', 'Isḥāq', 'Ishaq']),
    ('yaqub', 'Yaqub (Jakob)', 'يعقوب', (19, 49), ['Jacob', 'Yaʿqūb', 'Yaqub']),
    ('yusuf', 'Yusuf (Josef)', 'يوسف', (12, 4), ['Joseph', 'Yūsuf', 'Yusuf']),
    ('ayyub', 'Ayyub (Hiob)', 'أيوب', (21, 83), ['Job', 'Ayyūb', 'Ayyub']),
    ('shuayb', "Shu'ayb", 'شعيب', (11, 84), ['Shu‘ayb', 'Shuʿayb', "Shu'ayb", 'Shuayb', 'Shu`aib', 'Shu‘aib']),
    ('musa', 'Musa (Mose)', 'موسى', (19, 51), ['Moses', 'Mūsā', 'Musa']),
    ('harun', 'Harun (Aaron)', 'هارون', (19, 53), ['Aaron', 'Hārūn', 'Harun']),
    ('dhulkifl', 'Dhul-Kifl', 'ذو الكفل', (21, 85), ['Kifl']),
    ('dawud', 'Dawud (David)', 'داود', (38, 17), ['David', 'Dāwūd', 'Dawud']),
    ('sulayman', 'Sulayman (Salomo)', 'سليمان', (27, 15), ['Solomon', 'Sulaymān', 'Sulayman']),
    ('ilyas', 'Ilyas (Elias)', 'إلياس', (37, 123), ['Elias', 'Ilyās', 'Ilyas', 'Elijah']),
    ('alyasa', "Al-Yasa' (Elisa)", 'اليسع', (38, 48), ['Elisha', 'Yasaʿ', "Yasa'", 'Yasa‘', 'Alyasa']),
    ('yunus', 'Yunus (Jona)', 'يونس', (37, 139), ['Jonah', 'Yūnus', 'Yunus']),
    ('zakariyya', 'Zakariyya (Zacharias)', 'زكريا', (19, 2), ['Zachariah', 'Zechariah', 'Zakariyyā', 'Zakariyya', 'Zakariya']),
    ('yahya', 'Yahya (Johannes)', 'يحيى', (19, 12), ['John', 'Yaḥyā', 'Yahya']),
    ('isa', "'Isa (Jesus)", 'عيسى', (19, 34), ['Jesus', 'ʿĪsā', 'Isa', '‘Īsā']),
    ('muhammad', 'Muhammad ﷺ', 'محمد', (33, 40), ['Muhammad']),
]
