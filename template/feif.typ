// ===================================================================
//  FEIF-Vorlage für Typst
//  Nachbau von feif.cls (FEIF Document Class v1.0, 2025/01/28) der
//  Fakultät Elektrotechnik und Informatik, Hochschule Coburg.
//
//  Für Bachelor-, Master- und Seminararbeiten sowie Praxisberichte,
//  jeweils auf Deutsch oder Englisch.
//
//  Alle Maße sind aus dem PDF der LaTeX-Vorlage ausgemessen.
// ===================================================================

// ------------------------------------------------------------------
//  Texte in beiden Sprachen (entspricht \captionsngerman /
//  \captionsenglish und \ifgerman{...}{...} in feif.cls)
// ------------------------------------------------------------------
#let _texte = (
  de: (
    abb: "Abb.", tab: "Tab.", code: "Code",
    abbildung: "Abbildung", tabelle: "Tabelle", gleichung: "Gleichung",
    kapitel: "Kapitel", abschnitt: "Abschnitt", unterabschnitt: "Unterabschnitt",
    zusammenfassung: "Zusammenfassung",
    inhalt: "Inhaltsverzeichnis",
    abbildungen: "Abbildungsverzeichnis",
    tabellen: "Tabellenverzeichnis",
    codes: "Codebeispielverzeichnis",
    symbole: "Symbolverzeichnis",
    abkuerzungen: "Abkürzungsverzeichnis",
    glossar: "Glossar",
    literatur: "Literaturverzeichnis",
    dank: "Dankesagung",
    erklaerung: "Ehrenwörtliche Erklärung",
    hochschule: "Hochschule für angewandte Wissenschaften Coburg",
    fakultaet: "Fakultät Elektrotechnik und Informatik",
    studiengang-arbeit: "Studiengang: ",
    studiengang-praxis: "Studiengang: ",
    praxisbericht: "Praxisbericht",
    abgabe-arbeit: "Abgabe des Arbeit:",
    betreut: "Betreut durch:",
    hs-coburg: "Hochschule Coburg",
    unternehmen: "Unternehmen",
    zeitraum: "Zeitraum",
    bis: " bis ",
    abgabe-bericht: "Abgabe des Berichts:",
    freigabe: "Freigabe zur Vorlage des Praxisberichts an der HS Coburg:",
    betreuungsperson: "Betreuungsperson",
    funktion: "Funktion",
    ort-datum: "Ort, Datum",
    telefon: "Telefon",
    email: "E-Mail",
    unterschrift: "Unterschrift d. Betreuungsperson",
  ),
  en: (
    abb: "Fig.", tab: "Tab.", code: "Code",
    abbildung: "Figure", tabelle: "Table", gleichung: "Equation",
    kapitel: "Chapter", abschnitt: "Section", unterabschnitt: "Subsection",
    zusammenfassung: "Abstract",
    inhalt: "Contents",
    abbildungen: "List of Figures",
    tabellen: "List of Tables",
    codes: "Listings",
    symbole: "List of Symbols",
    abkuerzungen: "Acronyms",
    glossar: "Glossary",
    // feif.cls setzt \refname in beiden Sprachen auf \hscrefname
    literatur: "Literaturverzeichnis",
    dank: "Acknowledgements",
    erklaerung: "Declaration of Honor",
    hochschule: "Coburg University of Applied Sciences",
    fakultaet: "Faculty of Electrical Engineering and Computer Science",
    studiengang-arbeit: "Degree program: ",
    studiengang-praxis: "Degree Program: ",
    praxisbericht: "Internship Report",
    abgabe-arbeit: "Submission date:",
    betreut: "Advisor:",
    hs-coburg: "Coburg University",
    unternehmen: "Company",
    zeitraum: "Intership Period",
    bis: "–",
    abgabe-bericht: "Submission date:",
    freigabe: "Submission clearance of the internship report to Coburg University:",
    betreuungsperson: "Advisor",
    funktion: "Role",
    ort-datum: "Place, Date",
    telefon: "Phone",
    email: "E-Mail",
    unterschrift: "Signature of Advisor",
  ),
)

// Aktuelle Sprache ("de" oder "en"), wird von feif() gesetzt
#let _sprache = state("feif-sprache", "de")
#let _t(schluessel) = _texte.at(_sprache.get()).at(schluessel)

// ------------------------------------------------------------------
//  Maße (aus dem LaTeX-PDF gemessen; LaTeX-Größen bei 12pt-Grundschrift)
// ------------------------------------------------------------------
// LaTeX rechnet in TeX-Punkten (1/72,27 Zoll), Typst in PostScript-
// Punkten (1/72 Zoll). "12pt" in LaTeX sind also 11,955pt in Typst.
#let _pt = 1pt * 72 / 72.27

// Schriftgrößen von size12.clo und der zugehörige \baselineskip
#let _groessen-tabelle = (
  // Name:        (Größe, Zeilenabstand) in TeX-Punkten
  footnotesize: (10, 12),
  small: (10.95, 13.6),
  normal: (12, 14.5),
  large: (14.4, 18),
  Large: (17.28, 22),
  LARGE: (20.74, 25),
  huge: (24.88, 30),
  Huge: (24.88, 30),
)
#let _groesse = for (name, (g, z)) in _groessen-tabelle { ((name): g * _pt) }

// Zeilenabstand (\baselineskip) je Schriftgröße, mal 1,241 für
// \onehalfspacing (setspace); in Gleitobjekten gilt Faktor 1.
#let _zeilenabstand(groesse, faktor: 1.241) = {
  let treffer = _groessen-tabelle.values().filter(((g, z)) => calc.abs(g * _pt - groesse) < 0.01pt)
  let bls = if treffer.len() > 0 { treffer.first().at(1) * _pt } else { groesse * 1.2 }
  bls * faktor
}
// Abstand zwischen zwei Zeilen in Typst: Zeilenabstand minus Zeilenhöhe.
// Jede Textzeile ist genau 1em hoch (0,7em über, 0,3em unter der Grundlinie).
#let _durchschuss(groesse, faktor: 1.241) = _zeilenabstand(groesse, faktor: faktor) - groesse

#let _schrift = "TeX Gyre Termes"        // mathptmx: Times (aus NimbusRomNo9L)
#let _schrift-mono = "TeX Gyre Cursor"   // courier: Courier
#let _schrift-mathe = "TeX Gyre Termes Math" // Times-Formeln

// ------------------------------------------------------------------
//  Kurze Beschriftung für Verzeichnisse: \caption[kurz]{lang}
//  Beispiel: caption: beschriftung(kurz: [Test Meshes])[Langer Text ...]
// ------------------------------------------------------------------
#let _im-verzeichnis = state("feif-im-verzeichnis", false)
#let beschriftung(kurz: none, lang) = context {
  if _im-verzeichnis.get() and kurz != none { kurz } else { lang }
}

// ------------------------------------------------------------------
//  Abkürzungen (glossaries: \ac, \acp, \acs, \acl, \acf)
// ------------------------------------------------------------------
#let _abkuerzungen = state("feif-abkuerzungen", (:))
#let _glossar = state("feif-glossar", (:))

#let _abk-nutzung(art, schluessel) = [#metadata((art: art, schluessel: schluessel))<feif-nutzung>]
#let _erste-nutzung(art, schluessel) = {
  let bisher = query(selector(<feif-nutzung>).before(here()))
    .filter(m => m.value.art == art and m.value.schluessel == schluessel)
  bisher.len() <= 1
}
#let _abk-eintrag(schluessel) = {
  let db = _abkuerzungen.get()
  assert(schluessel in db, message: "Unbekannte Abkürzung: " + schluessel)
  let e = db.at(schluessel)
  if type(e) == dictionary { e } else { (kurz: schluessel, lang: e) }
}
#let _gross(t) = if type(t) == str and t.len() > 0 {
  upper(t.first()) + t.slice(t.first().len())
} else { t }

/// Abkürzung: beim ersten Mal "lang (KURZ)", danach "KURZ".
#let ac(schluessel) = {
  _abk-nutzung("abk", schluessel)
  context {
    let e = _abk-eintrag(schluessel)
    if _erste-nutzung("abk", schluessel) [#e.lang (#e.kurz)] else [#e.kurz]
  }
}
/// Wie `ac`, aber mit großem Anfangsbuchstaben (\Ac).
#let Ac(schluessel) = {
  _abk-nutzung("abk", schluessel)
  context {
    let e = _abk-eintrag(schluessel)
    if _erste-nutzung("abk", schluessel) [#_gross(e.lang) (#e.kurz)] else [#e.kurz]
  }
}
/// Mehrzahl: "langs (KURZs)", danach "KURZs" (\acp).
#let acp(schluessel) = {
  _abk-nutzung("abk", schluessel)
  context {
    let e = _abk-eintrag(schluessel)
    let lang-pl = e.at("lang-mehrzahl", default: e.lang + "s")
    let kurz-pl = e.at("kurz-mehrzahl", default: e.kurz + "s")
    if _erste-nutzung("abk", schluessel) [#lang-pl (#kurz-pl)] else [#kurz-pl]
  }
}
/// Immer nur die Kurzform (\acs).
#let acs(schluessel) = { _abk-nutzung("abk", schluessel); context _abk-eintrag(schluessel).kurz }
/// Immer nur die Langform (\acl).
#let acl(schluessel) = { _abk-nutzung("abk", schluessel); context _abk-eintrag(schluessel).lang }
/// Immer "lang (KURZ)" (\acf).
#let acf(schluessel) = {
  _abk-nutzung("abk", schluessel)
  context { let e = _abk-eintrag(schluessel); [#e.lang (#e.kurz)] }
}

// ------------------------------------------------------------------
//  Glossar (glossaries: \gls, \Gls, \glspl)
// ------------------------------------------------------------------
#let _gls-eintrag(schluessel) = {
  let db = _glossar.get()
  assert(schluessel in db, message: "Unbekannter Glossareintrag: " + schluessel)
  db.at(schluessel)
}
#let gls(schluessel) = { _abk-nutzung("gls", schluessel); context _gls-eintrag(schluessel).name }
#let Gls(schluessel) = { _abk-nutzung("gls", schluessel); context _gross(_gls-eintrag(schluessel).name) }
#let glspl(schluessel) = {
  _abk-nutzung("gls", schluessel)
  context { let e = _gls-eintrag(schluessel); e.at("mehrzahl", default: e.name + "s") }
}

// ------------------------------------------------------------------
//  Interne Überschriften
//  <feif-mark>:     sichtbar, erscheint in der Kopfzeile
//  <feif-unsichtbar>: nicht sichtbar, nur Eintrag im Inhaltsverzeichnis
//                    und in der Kopfzeile (wie \addcontentsline + \markboth)
// ------------------------------------------------------------------
#let _ueberschrift(titel, im-inhalt: true) = [#heading(numbering: none, outlined: im-inhalt, titel)<feif-mark>]
#let _unsichtbar(titel, im-inhalt: true) = [#heading(numbering: none, outlined: im-inhalt, titel)<feif-unsichtbar>]

#let _hat-label(el, lbl) = el.has("label") and el.label == lbl

// Erscheint diese Kapitelüberschrift in der Kopfzeile?
// Nummerierte Kapitel ja; \section* nur, wenn die Vorlage sie markiert.
#let _markiert(h) = h.numbering != none or _hat-label(h, <feif-mark>) or _hat-label(h, <feif-unsichtbar>)

#let _kopf-text(ue) = {
  if ue.numbering != none {
    let nr = numbering(ue.numbering, ..counter(heading).at(ue.location()))
    [#nr#h(1em)#ue.body]
  } else { ue.body }
}

// Kopfzeile: letzter Kapitelname auf der Seite, sonst der zuletzt
// gültige (wie \leftmark bei fancyhdr), darunter eine 0,4pt-Linie.
#let _kopfzeile = context {
  let alle = query(heading.where(level: 1)).filter(_markiert)
  let seite = here().page()
  let hier = alle.filter(h => h.location().page() == seite)
  let davor = alle.filter(h => h.location().page() < seite)
  let ue = if hier.len() > 0 { hier.last() } else if davor.len() > 0 { davor.last() } else { none }
  if ue != none {
    stack(spacing: 0.24mm, block(_kopf-text(ue)), line(length: 100%, stroke: 0.4 * _pt))
  }
}

#let _fusszeile = context {
  let nummerierung = here().page-numbering()
  if nummerierung != none {
    align(right, counter(page).display(nummerierung))
  }
}

// ------------------------------------------------------------------
//  Verzeichniseinträge (tocloft-Einstellungen aus feif.cls)
// ------------------------------------------------------------------
#let _punkte = box(width: 1fr, repeat(gap: 0.24em, justify: false)[.])

#let _eintrag(einzug: 0pt, nummer: none, nummernbreite: 0pt, titel, seite, punkte: true, fett: false) = {
  set text(weight: if fett { "bold" } else { "regular" })
  block(spacing: 0pt, grid(
    columns: (einzug, nummernbreite, 1fr, 1.55em),
    [], nummer,
    {
      titel
      if punkte { [ ]; _punkte; h(0.6em) } else { h(1fr) }
    },
    align(right, seite),
  ))
}

#let _inhalt-eintrag(it) = {
  let el = it.element
  if el.func() == heading {
    let nr = if el.numbering != none {
      numbering(el.numbering, ..counter(heading).at(el.location()))
    }
    let (einzug, breite, abstand) = if el.level == 1 {
      (0pt, 1.5em, 17.67pt)
    } else if el.level == 2 {
      (1.5em, 2.3em, 6pt)
    } else {
      (3.8em, 3.2em, 6pt)
    }
    block(above: abstand, below: 0pt, link(el.location(), _eintrag(
      einzug: einzug,
      nummer: nr,
      nummernbreite: if nr == none { 0pt } else { breite },
      el.body, it.page(),
      punkte: el.level > 1,
      fett: el.level == 1,
    )))
  } else { it }
}

#let _bild-eintrag(praefix, nummernbreite: 20mm, einzug: 0pt, doppelpunkt: true) = it => {
  let el = it.element
  if el.caption == none { return none }
  let nr = numbering(el.numbering, ..el.counter.at(el.location()))
  block(above: 6pt, below: 0pt, link(el.location(), _eintrag(
    einzug: einzug,
    nummer: if praefix == none { nr } else if doppelpunkt [#praefix~#nr:] else [#praefix~#nr],
    nummernbreite: nummernbreite,
    el.caption.body, it.page(),
  )))
}

// ------------------------------------------------------------------
//  Titelseiten
// ------------------------------------------------------------------
// Auf den Titelseiten wird zeilenweise wie in LaTeX gesetzt: v(…) ist
// immer der Abstand von Grundlinie zu Grundlinie.
// nachlauf: In feif.cls endet manche Titelzeile mit einem Leerzeichen
// (vor \vspace), das LaTeX mitzentriert. Das verschiebt die Zeile um
// eine halbe Leerzeichenbreite nach links.
#let _grundlinie(groesse, nachlauf: false, body) = {
  set text(size: groesse, top-edge: "baseline", bottom-edge: "baseline")
  set par(leading: _zeilenabstand(groesse), spacing: 0pt, justify: false)
  block(spacing: 0pt, width: 100%, align(center, if nachlauf [#body#h(0.25em)] else { body }))
}

#let _logo(sprache) = align(center, image(
  "assets/logo_hscoburg_" + sprache + "_rot.pdf", width: 128mm,
))

#let _titelseite-arbeit(d) = context {
  let t = _t
  _logo(_sprache.get())
  v(11.7mm)
  _grundlinie(_groesse.Large)[#t("hochschule") \ #t("fakultaet")]
  v(26.7mm)
  _grundlinie(_groesse.Large, nachlauf: true)[#t("studiengang-arbeit")#d.studiengang]
  v(26.7mm)
  _grundlinie(_groesse.Large, nachlauf: true, d.art)
  v(25.2mm)
  _grundlinie(_groesse.Huge, nachlauf: true, d.titel)
  v(35.2mm)
  _grundlinie(_groesse.huge, nachlauf: true, d.autor)
  v(31.7mm)
  _grundlinie(_groesse.Large)[#t("abgabe-arbeit") #d.abgabedatum]
  v(11.7mm)
  // "Advisor: " endet im Original mit Leerzeichen, "Betreut durch:" nicht
  _grundlinie(_groesse.Large, nachlauf: _sprache.get() == "en", t("betreut"))
  v(11.7mm)
  _grundlinie(_groesse.Large, nachlauf: true)[#d.betreuer, #t("hs-coburg")]
}

#let _zelle-oben = 2.29mm
#let _titel-tabelle(spalten, zeilenhoehe, ..zellen) = {
  set text(size: _groesse.normal)
  set par(justify: false)
  table(
    columns: spalten,
    inset: (x: 2.12mm, top: _zelle-oben, bottom: zeilenhoehe - _zelle-oben - _groesse.normal),
    stroke: none,
    align: left,
    ..zellen,
  )
}

#let _titelseite-praxis(d) = context {
  let t = _t
  _logo(_sprache.get())
  v(11.7mm)
  _grundlinie(_groesse.Large)[#t("hochschule") \ #t("fakultaet")]
  v(26.7mm)
  _grundlinie(_groesse.Large, nachlauf: true)[#t("studiengang-praxis")#d.studiengang]
  v(26.7mm)
  _grundlinie(_groesse.Large, t("praxisbericht"))
  v(25.2mm)
  _grundlinie(_groesse.huge, d.autor)
  v(13.76mm)
  // Firma und Zeitraum (tblr {|X[3]|X[11]|})
  let linie = table.hline(stroke: 0.4pt)
  let senk = (x) => table.vline(x: x, stroke: 0.4pt)
  _titel-tabelle((36.3mm, 1fr), 7.73mm,
    linie, senk(0), senk(1), senk(2),
    t("unternehmen"), d.firma,
    [], d.abteilung,
    [], d.strasse,
    [], d.firmenort,
    linie,
    t("zeitraum"), [#d.beginn#t("bis")#d.ende],
    linie,
  )
  // Im Original fallen die Abstände in der englischen Fassung etwas
  // größer aus (gemessen), daher je Sprache eigene Werte
  let en = _sprache.get() == "en"
  v(6.3mm)
  _grundlinie(_groesse.large)[#t("abgabe-bericht") #d.abgabedatum]
  v(if en { 12.0mm } else { 11.4mm })
  _grundlinie(_groesse.normal, align(left, t("freigabe")))
  v(if en { 6.84mm } else { 6.4mm })
  // Freigabe durch die Firma (tblr {|X[2.7]|X[5.3]|X[5.5]|})
  let fett-kursiv(x) = text(weight: "bold", style: "italic", x)
  _titel-tabelle((33.3mm, 62.3mm, 1fr), 7.87mm,
    linie, senk(0), senk(1), senk(2), senk(3),
    t("betreuungsperson"), d.betreuung-firma, [],
    linie,
    t("funktion"), d.betreuung-funktion, fett-kursiv(t("ort-datum")),
    linie,
    t("telefon"), d.betreuung-telefon, [],
    table.hline(stroke: 0.4pt, start: 0, end: 2),
    t("email"), d.betreuung-email, [],
    linie,
    [], [], fett-kursiv(t("unterschrift")),
    linie,
  )
}

// ------------------------------------------------------------------
//  Ehrenwörtliche Erklärung (\MakeDeclarationOfHonor)
//  Das Formular-PDF wird eingebunden und die Daten darauf gedruckt.
// ------------------------------------------------------------------
#let _erklaerung(d) = {
  set text(size: _groesse.large, top-edge: "baseline", bottom-edge: "baseline")
  let feld(y, inhalt) = place(top + left, dx: 26.4mm, dy: y, inhalt)
  place(top + left, image("assets/declaration_of_honor.pdf", width: 210mm))
  feld(46.1mm, d.autor)
  feld(57.0mm, d.geburtsdatum)
  feld(67.8mm, d.studiengang)
  feld(78.4mm, d.matrikelnummer)
  feld(268.4mm, [#d.ort, den #d.heute])
}

// ------------------------------------------------------------------
//  Die Vorlage
// ------------------------------------------------------------------
#let feif(
  // Sprache: "de" (\documentclass[ngerman]{feif}) oder "en"
  sprache: "de",
  // true für einen Praxisbericht (\documentclass[praxis]{feif})
  praxisbericht: false,

  // Daten der Arbeit
  titel: [Vorlage für FEIF Arbeiten],
  autor: "<NACHNAME, VORNAME>",
  geburtsdatum: "<GEBURTSDATUM>",
  matrikelnummer: "<MATRIKELNUMMER>",
  studiengang: "<STUDIENGANG>",
  ort: "<ORT>",
  beginn: "<BEGINN>",
  ende: "<ENDE>",
  abgabedatum: auto,      // auto = heutiges Datum (\today)

  // Nur für Arbeiten (Bachelor, Master, Seminar)
  betreuer: "<DOZIERENDER>",
  art: [Bachelor Thesis], // z. B. Seminararbeit, Bachelorarbeit, Masterarbeit,
                          // Bachelor Thesis, Master Thesis, Seminar Paper

  // Nur für Praxisberichte
  firma: "<FIRMENNAME>",
  abteilung: "<ABTEILUNG>",
  strasse: "<STRASSE>",
  firmenort: "<ORT>",
  betreuung-firma: "<BETREUENDE PERON>",
  betreuung-funktion: "<FUNKTION>",
  betreuung-telefon: "<TEL.>",
  betreuung-email: "<E-MAIL>",

  // Inhalte
  vermerk: none,          // optionaler Vermerk (secs/Z0vermerk)
  zusammenfassung: none,  // Abstract
  danksagung: none,       // Danksagung
  anhang: none,           // Anhang (Kapitel A, B, …)
  literatur: none,        // bibliography("…")
  abkuerzungen: (:),      // ("GPU": "graphics processing unit", …)
  glossar: (:),           // ("Glossar": (name: …, mehrzahl: …, beschreibung: …))
  symbole: (),            // ((symbol, bedeutung), …)

  body,
) = {
  let heute = datetime.today().display("[day].[month].[year]")
  let daten = (
    titel: titel, autor: autor, geburtsdatum: geburtsdatum,
    matrikelnummer: matrikelnummer, studiengang: studiengang, ort: ort,
    beginn: beginn, ende: ende,
    abgabedatum: if abgabedatum == auto { heute } else { abgabedatum },
    heute: heute,
    betreuer: betreuer, art: art,
    firma: firma, abteilung: abteilung, strasse: strasse, firmenort: firmenort,
    betreuung-firma: betreuung-firma, betreuung-funktion: betreuung-funktion,
    betreuung-telefon: betreuung-telefon, betreuung-email: betreuung-email,
  )
  let t(s) = _texte.at(sprache).at(s)

  _sprache.update(sprache)
  _abkuerzungen.update(abkuerzungen)
  _glossar.update(glossar)

  set document(title: titel, author: if type(autor) == str { autor } else { () })

  // ---------------- Grundschrift und Absätze ----------------
  // 12pt Times, 1,5-zeilig, kein Einzug, 6pt Absatzabstand
  set text(
    font: _schrift, size: _groesse.normal, lang: sprache,
    top-edge: 0.7em, bottom-edge: -0.3em,
  )
  set par(
    justify: true, first-line-indent: 0pt,
    // Wortabstand wie TeX bei Times: 3pt, dehnbar um 1,8pt, stauchbar um 0,72pt
    justification-limits: (spacing: (min: 76%, max: 160%), tracking: (min: 0pt, max: 0pt)),
    leading: _durchschuss(_groesse.normal),
    spacing: _durchschuss(_groesse.normal) + 6 * _pt,
  )
  show math.equation: set text(font: _schrift-mathe)
  // Matrizen, Vektoren, Fallunterscheidungen: Zeilenabstand wie bei
  // array mit \onehalfspacing
  set math.mat(row-gap: 0.65em)
  set math.vec(gap: 0.65em)
  set math.cases(gap: 0.65em)
  show raw: set text(font: _schrift-mono, size: 1em / 0.8)

  // Unterstreichungsfreie, schwarze Links; URLs blau und kursiv
  show link: it => if type(it.dest) == str {
    text(fill: blue, style: "italic", it)
  } else { it }

  // Kapitälchen wie in LaTeX mit Times: verkleinerte Großbuchstaben
  show smallcaps: it => {
    show regex("\p{Ll}+"): m => text(size: 0.8em, upper(m.text))
    it.body
  }

  // ---------------- Seitenlayout ----------------
  // feif.cls lädt geometry mit links/rechts/oben 2,5 cm und unten 3 cm,
  // setzt danach aber \headheight = 1,25 cm, \headsep = 1 cm und
  // \footskip = 1 cm. Dadurch liegt der Textbereich tatsächlich bei
  // 34,5 mm bis 276,5 mm (\textheight = 688,56pt). Genau so hier:
  set page(
    paper: "a4",
    margin: (left: 25mm, right: 25mm, top: 34.5mm, bottom: 20.5mm),
    header: _kopfzeile,
    header-ascent: 10mm,      // \headsep
    footer: _fusszeile,
    footer-descent: 7.04mm,   // \footskip bis zur Grundlinie
  )

  // ---------------- Überschriften ----------------
  set heading(numbering: "1.1.1")
  show heading: set text(weight: "bold")
  show heading: it => {
    if _hat-label(it, <feif-unsichtbar>) { return none }
    let groesse = (_groesse.Large, _groesse.large, _groesse.normal).at(calc.min(it.level, 3) - 1)
    let nr = if it.numbering != none and it.level <= 3 {
      numbering(it.numbering, ..counter(heading).at(it.location()))
    }
    set text(size: groesse)
    set par(leading: _durchschuss(groesse), justify: false)
    let inhalt = if nr != none [#nr#h(1em)#it.body] else { it.body }
    // Abstände von Grundlinie zu Grundlinie wie im Original:
    //   Kapitel -> Text 36,3pt, Text -> Abschnitt 45,6pt, Kapitel -> Abschnitt 40,5pt,
    //   Abschnitt -> Text 32pt, Text -> Unterabschnitt 41,4pt.
    // Nach Text kommt in LaTeX noch \parskip (6pt) dazu, nach einer
    // Überschrift nicht. Das bildet das v(-6.7pt) nach: weiche Abstände
    // fallen in Typst auch über einen festen Abstand hinweg zusammen.
    if it.level == 1 {
      // \AddToHook{cmd/section/before}{\clearpage}
      pagebreak(weak: true)
      counter(math.equation).update(0)
      block(above: 0pt, below: 22.7pt + 6.7pt, sticky: true, inhalt)
    } else if it.level == 2 {
      block(above: 31.97pt, below: 19.3pt + 6.7pt, sticky: true, inhalt)
    } else {
      block(above: 29.44pt, below: 20.1pt + 6.7pt, sticky: true, inhalt)
    }
    v(-6.7pt)
  }

  // ---------------- Gleichungen ----------------
  // Nummerierung pro Kapitel: (3.1), (3.2), … bzw. (A.1) im Anhang
  set math.equation(numbering: (..n) => context {
    let kapitel = counter(heading).get().first()
    let fmt = query(heading.where(level: 1).before(here()))
      .filter(h => h.numbering != none)
    let k = if fmt.len() > 0 { numbering(fmt.last().numbering, kapitel) } else { str(kapitel) }
    "(" + k + "." + str(n.pos().last()) + ")"
  })
  // Abstände um abgesetzte Formeln wie bei TeX: Grundlinienabstand
  // mindestens \baselineskip, bei hohen Formeln aber nur 1pt (\lineskip)
  // zwischen Unterlänge der Zeile davor und Oberkante der Formel.
  // (TeX verwendet \abovedisplayshortskip = 0pt, wenn die Zeile vor der
  // Formel kurz ist, wie in den Beispielen; davor stehende Leerzeilen
  // berücksichtigt Typst nicht.)
  show math.equation.where(block: true): it => context {
    // Die Formel wird als zentrierte Zeile gesetzt (wie bei TeX ein
    // Kasten mit Grundlinie), die Nummer rechts auf derselben Grundlinie.
    let inline = math.equation(block: false, math.display(it.body))
    // Ober- und Unterlänge der Zeile (mindestens die einer Textzeile)
    let oben = measure(block[#inline#box(height: 100pt, baseline: 100pt)]).height - 100pt
    let unten = measure(block[#inline#box(height: 100pt)]).height - 100pt
    let zeile = _zeilenabstand(_groesse.normal)
    let ueber = 0.7em.to-absolute()
    let unter = 0.3em.to-absolute()
    let tiefe = 0.22em.to-absolute()   // typische Unterlänge der Zeile davor
    // Grundlinie davor -> Formel: \baselineskip, mindestens aber
    // Unterlänge + Oberlänge + \lineskip (1pt)
    let davor = calc.max(zeile, tiefe + oben + 1 * _pt)
    // Formel -> Grundlinie danach: \belowdisplayshortskip + \baselineskip,
    // mindestens aber Unterlänge + Oberlänge + \lineskip
    let danach = 8.1 * _pt + calc.max(zeile, unten + ueber + 1 * _pt)
    let nummer = if it.numbering != none {
      numbering(it.numbering, ..counter(math.equation).at(it.location()))
    }
    block(
      width: 100%,
      above: davor - unter - oben,
      below: danach - unten - ueber,
      {
        set par(justify: false, first-line-indent: 0pt)
        align(center, inline)
        if nummer != none {
          place(top + right, dy: oben - ueber, text(font: _schrift, nummer))
        }
      },
    )
  }

  // ---------------- Abbildungen, Tabellen, Code ----------------
  set figure(placement: top, numbering: "1", gap: 0pt)
  set figure.caption(separator: [: ])
  show figure.where(kind: raw): set figure(placement: none)

  // Bildunterschriften linksbündig, einzeilig gesetzt (setspace gilt
  // nicht in Gleitumgebungen)
  show figure.caption: it => context {
    let kurz = (image: t("abb"), table: t("tab"), raw: t("code")).at(
      repr(it.kind).trim("\""), default: it.supplement,
    )
    set par(leading: _durchschuss(_groesse.normal, faktor: 1), justify: false)
    set align(left)
    block(width: 100%, [#kurz~#it.counter.display(it.numbering)#it.separator#it.body])
  }

  show figure: it => {
    // Ohne Bildunterschrift keine Nummer (wie figure ohne \caption)
    if it.caption == none and it.numbering != none {
      it.counter.update(n => n - 1)
    }
    set block(spacing: 0pt)
    let inhalt = if it.kind == image {
      // \floatstyle{boxed}: Rahmen um den Inhalt, Unterschrift darunter;
      // \AtBeginEnvironment{figure}{\vspace{1em}}
      block(width: 100%, spacing: 0pt, {
        pad(x: -3.2pt, block(width: 100%, inset: 3.2pt, stroke: 0.4 * _pt, align(center, it.body)))
        if it.caption != none { v(1.52mm); it.caption }
      })
    } else if it.kind == table {
      block(width: 100%, spacing: 0pt, {
        // \abovecaptionskip über der Tabellenüberschrift
        if it.caption != none { v(4.14mm); it.caption; v(2.1pt) }
        align(center, it.body)
      })
    } else if it.kind == raw {
      // lstlisting: frame=single, captionpos=b
      block(width: 100%, spacing: 0pt, {
        v(-0.4mm)
        block(width: 100%, outset: (x: 3.4pt, top: 7.4pt, bottom: 4pt + 0.31mm), stroke: 0.4 * _pt, align(left, it.body))
        if it.caption != none { v(3.7mm + 4pt); it.caption }
      })
    } else { it }
    if it.placement != none {
      // Gleitobjekt (Platzierung [tbp] in LaTeX: bevorzugt oben)
      // \textfloatsep = 20pt
      place(it.placement, float: true, clearance: 20 * _pt, inhalt)
    } else {
      block(width: 100%, above: 12 * _pt, below: 12 * _pt, inhalt)
    }
  }

  // Codeblöcke: \small\ttfamily, Schlüsselwörter blau, Kommentare grau
  set raw(theme: "listings.tmTheme")
  show raw.where(block: true): set text(size: _groesse.small)
  show raw.where(block: true): set par(leading: _durchschuss(_groesse.small), justify: false)

  // Tabellen wie tabular: \tabcolsep = 6pt, Zeilenhöhe = \baselineskip
  // (in Gleitobjekten einfacher Zeilenabstand)
  set table(stroke: none, inset: (x: 6 * _pt, y: 0.1042em))
  show table: set par(leading: _durchschuss(_groesse.normal, faktor: 1), justify: false)

  // Aufzählungen wie itemize/enumerate: Text bei 2,5em, Marke 0,5em davor
  set list(indent: 6.98mm, body-indent: 2.12mm, spacing: 15.8pt)
  set enum(indent: 5.29mm, body-indent: 2.12mm, spacing: 15.8pt)
  // \topsep + \parskip vor und nach der Liste (Grundlinienabstand 34pt)
  show list: it => block(above: 22pt, below: 22pt, it)
  show enum: it => block(above: 22pt, below: 22pt, it)

  // Fußnoten: \footnotesize (10pt), Linie über 40 % der Textbreite,
  // Nummer rechtsbündig in einer 1,8em breiten Box
  set super(typographic: false, size: 0.75em, baseline: -0.364em)
  set footnote.entry(
    separator: line(length: 64mm, stroke: 0.4 * _pt),
    clearance: 12 * _pt,
    gap: 4.6pt,
    indent: 0pt,
  )
  show footnote.entry: it => {
    let nr = numbering(it.note.numbering, ..counter(footnote).at(it.note.location()))
    // Die letzte Fußnotenzeile steht mit ihrer Grundlinie auf der
    // Unterkante des Textbereichs (wie bei TeX)
    set text(size: _groesse.footnotesize, bottom-edge: "baseline")
    set par(leading: _zeilenabstand(_groesse.footnotesize, faktor: 1) - 0.7em, justify: true)
    [#box(width: 1.8em, align(right, super(nr)))#it.note.body]
  }

  // ---------------- Querverweise ----------------
  // \imgref, \tabref, \coderef, \mathref, \secref (\autoref)
  show ref: it => {
    let el = it.element
    if el == none or it.supplement != auto { return it }
    let nummer(el) = numbering(el.numbering, ..el.counter.at(el.location()))
    if el.func() == figure {
      let wort = (image: t("abbildung"), table: t("tabelle"), raw: t("code")).at(
        repr(el.kind).trim("\""), default: el.supplement,
      )
      link(el.location(), [#wort~#nummer(el)])
    } else if el.func() == math.equation {
      let n = counter(math.equation).at(el.location()).first()
      let k = counter(heading).at(el.location()).first()
      let fmt = query(heading.where(level: 1).before(el.location())).filter(h => h.numbering != none)
      let kk = if fmt.len() > 0 { numbering(fmt.last().numbering, k) } else { str(k) }
      link(el.location(), [#t("gleichung")~#kk.#n])
    } else if el.func() == heading {
      let wort = (t("kapitel"), t("abschnitt"), t("unterabschnitt")).at(calc.min(el.level, 3) - 1)
      let nr = numbering(el.numbering, ..counter(heading).at(el.location()))
      link(el.location(), [#wort~#nr])
    } else { it }
  }

  // ---------------- Literaturverzeichnis ----------------
  set bibliography(title: none, style: "alphadin.csl")
  show bibliography: set par(spacing: 15.8pt, justify: true)

  // ================================================================
  //  Titelseite (\maketitle)
  // ================================================================
  page(header: none, footer: none, margin: (x: 25mm, top: 25mm, bottom: 25mm), {
    if praxisbericht { _titelseite-praxis(daten) } else { _titelseite-arbeit(daten) }
  })

  // ================================================================
  //  Vorspann (\frontmatter): römische Seitenzahlen
  // ================================================================
  set page(numbering: "I")
  counter(page).update(1)

  if vermerk != none {
    page(header: none, footer: none, vermerk)
  }

  if zusammenfassung != none {
    _ueberschrift(t("zusammenfassung"))
    zusammenfassung
  }

  // Inhaltsverzeichnis
  _ueberschrift(t("inhalt"))
  {
    show outline.entry: _inhalt-eintrag
    v(-6pt)
    outline(title: none, depth: 3)
  }

  // Abbildungs-, Tabellen- und Codeverzeichnis (nur wenn vorhanden)
  context {
    let hat(art) = query(figure.where(kind: art)).filter(f => f.caption != none).len() > 0
    if hat(image) {
      _ueberschrift(t("abbildungen"))
      show outline.entry: _bild-eintrag(t("abb"))
      _im-verzeichnis.update(true)
      v(-6pt)
      outline(title: none, target: figure.where(kind: image))
      _im-verzeichnis.update(false)
    }
    if hat(table) {
      _ueberschrift(t("tabellen"))
      show outline.entry: _bild-eintrag(t("tab"))
      _im-verzeichnis.update(true)
      v(-6pt)
      outline(title: none, target: figure.where(kind: table))
      _im-verzeichnis.update(false)
    }
    if hat(raw) {
      // \lstlistoflistings: erscheint (wie im Original) nicht im
      // Inhaltsverzeichnis
      _ueberschrift(t("codes"), im-inhalt: false)
      show outline.entry: _bild-eintrag(none, einzug: 1.5em, nummernbreite: 2.3em)
      _im-verzeichnis.update(true)
      outline(title: none, target: figure.where(kind: raw))
      _im-verzeichnis.update(false)
    }
  }

  // Symbolverzeichnis (nomencl, Breite der Symbolspalte 2,5 cm)
  if symbole.len() > 0 {
    _ueberschrift(t("symbole"))
    v(-0.9pt)
    for (i, (symbol, bedeutung)) in symbole.enumerate() {
      block(above: if i == 0 { 0pt } else { 15.8pt }, below: 0pt,
        grid(columns: (27.1mm, 1fr), symbol, bedeutung))
    }
  }

  // Abkürzungsverzeichnis: nur benutzte Abkürzungen (glossaries, Stil "super")
  context {
    let benutzt = query(<feif-nutzung>)
      .filter(m => m.value.art == "abk")
      .map(m => m.value.schluessel).dedup().sorted()
    if benutzt.len() > 0 {
      _ueberschrift(t("abkuerzungen"))
      v(0.5pt)
      pad(left: 2.12mm, grid(
        columns: (auto, 1fr), column-gutter: 4.24mm, row-gutter: 6pt,
        ..benutzt.map(s => {
          let e = _abk-eintrag(s)
          (e.kurz, e.lang)
        }).flatten()
      ))
    }
  }

  [#metadata(none)<feif-vorspann-ende>]

  // ================================================================
  //  Hauptteil (\mainmatter): arabische Seitenzahlen
  // ================================================================
  set page(numbering: "1")
  counter(page).update(1)

  body

  // Anhang (\begin{appendix}): Kapitel A, B, …
  if anhang != none {
    counter(heading).update(0)
    set heading(numbering: "A.1.1")
    anhang
  }

  // ================================================================
  //  Nachspann (\backmatter): römisch, weiter nach dem Vorspann
  // ================================================================
  set page(numbering: "I")
  context counter(page).update(counter(page).at(<feif-vorspann-ende>).first() + 1)

  if danksagung != none {
    _unsichtbar(t("dank"))
    danksagung
  }

  // Glossar (Stil "altlist"): nur wenn Einträge benutzt wurden
  context {
    let benutzt = query(<feif-nutzung>)
      .filter(m => m.value.art == "gls")
      .map(m => m.value.schluessel).dedup().sorted()
    if benutzt.len() > 0 {
      _ueberschrift(t("glossar"))
      for s in benutzt {
        let e = _gls-eintrag(s)
        block(above: 12pt, below: 0pt, {
          text(weight: "bold", e.name)
          linebreak()
          pad(left: 2.5em, e.beschreibung)
        })
      }
    }
  }

  // Literaturverzeichnis: nur wenn zitiert wurde
  if literatur != none {
    context {
      if query(cite).len() > 0 {
        _ueberschrift(t("literatur"))
        literatur
      } else {
        // Verzeichnis trotzdem laden, aber nicht anzeigen
        hide(place(literatur))
      }
    }
  }

  // Ehrenwörtliche Erklärung
  page(header: none, footer: none, margin: 0pt, {
    _unsichtbar(t("erklaerung"))
    _erklaerung(daten)
  })
}
