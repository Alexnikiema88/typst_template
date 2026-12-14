#import "template/feif.typ": *
#import "lists/acronyms.typ": abkuerzungen
#import "lists/glossary.typ": glossar
#import "lists/symbols.typ": symbole

#show: feif.with(
  // Art des Dokuments (wie \documentclass[...]{template/feif}):
  //   sprache: "de", praxisbericht: true   -> deutscher Praxisbericht
  //   sprache: "en", praxisbericht: true   -> englischer Praxisbericht
  //   sprache: "de", praxisbericht: false  -> deutsche Arbeit (Bachelor, Master, Seminar, ...)
  //   sprache: "en", praxisbericht: false  -> englische Arbeit (Bachelor, Master, Seminar, ...)
  sprache: "en",
  praxisbericht: false,

  // Daten der Arbeit oder des Praxisberichts
  titel: [Vorlage für FEIF Arbeiten],        // Titel der Arbeit oder des Praxisberichts
  autor: "<NACHNAME, VORNAME>",              // Name der/des Studierenden
  geburtsdatum: "<GEBURTSDATUM>",            // Geburtsdatum im Format TT.MM.JJJJ
  matrikelnummer: "<MATRIKELNUMMER>",        // Matrikelnummer
  studiengang: "<STUDIENGANG>",              // Deutscher Name des Studiengangs, z. B. Visual Computing, B.Sc.
  ort: "<ORT>",                              // Ort, an dem die Ehrenwörtliche Erklärung unterschrieben wird
  beginn: "<BEGINN>",                        // Beginn der Arbeit oder des Praktikums
  ende: "<ENDE>",                            // Ende der Arbeit oder letzter Tag des Praktikums
  abgabedatum: auto,                         // Abgabedatum; auto = heute

  // Nur für Arbeiten und Seminararbeiten
  betreuer: "<DOZIERENDER>",                 // Betreuende Person an der FEIF (nicht für Praxisberichte)
  // Eine Art wählen:
  // art: [Seminararbeit],
  // art: [Bachelorarbeit],
  // art: [Masterarbeit],
  art: [Bachelor Thesis],
  // art: [Master Thesis],
  // art: [Seminar Paper],

  // Nur für Praxisberichte
  firma: "<FIRMENNAME>",                     // Name des Unternehmens
  abteilung: "<ABTEILUNG>",                  // Abteilung(en), in der/denen Sie hauptsächlich gearbeitet haben
  strasse: "<STRASSE>",                      // Straße der Postanschrift des Unternehmens
  firmenort: "<ORT>",                        // Ort der Postanschrift des Unternehmens
  betreuung-firma: "<BETREUENDE PERON>",     // Betreuende Person im Unternehmen (nicht an der HS Coburg)
  betreuung-funktion: "<FUNKTION>",          // Funktion der betreuenden Person
  betreuung-telefon: "<TEL.>",               // Telefonnummer der betreuenden Person
  betreuung-email: "<E-MAIL>",               // E-Mail-Adresse der betreuenden Person

  // Optionaler Vermerk für die Leserin/den Leser, z. B. Sperrvermerk:
  // vermerk: include "secs/Z0vermerk.typ",
  zusammenfassung: include "secs/A0abstract.typ",
  danksagung: include "secs/C0ack.typ",
  anhang: include "secs/D0appendix.typ",
  literatur: bibliography("common/bibliography.bib"),
  abkuerzungen: abkuerzungen,
  glossar: glossar,
  symbole: symbole,
)

#include "secs/structure.typ"
