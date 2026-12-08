# About the Translation - SEDISH Roaming Care Implementation Guide v0.1.0

## About the Translation

This guide is written in English, which is its master language. The French version is a translation of it.

### What is translated

* Every narrative page.
* The text of the guide's own artifacts: profile descriptions and element notes, code system displays and definitions, naming systems and CapabilityStatements.
* Not translated: data inside the examples (names, places, codes and identifiers are shown as they travel on the wire), and text that comes from FHIR itself or from external terminologies.

The French follows the vocabulary of the iSantePlus French interface, for example **Registre national (SEDISH)**, **dossier local** and **Résumé du patient**.

### When the two versions differ

If the English and French disagree, the English is correct. Translations are updated after the English changes, so a recent change may not be in French yet.

### Contributing translations

Translations live in the guide's repository, in [`input/translations/fr`](https://github.com/DIGI-UW/roaming-care-ig/tree/main/input/translations/fr):

* pages in `pagecontent/`, one Markdown file per English page;
* artifact text in `.po` files, one per resource, as the IG Publisher generates them;
* the shared vocabulary in [`input/translations/glossary-fr.md`](https://github.com/DIGI-UW/roaming-care-ig/blob/main/input/translations/glossary-fr.md).

Report an error in the French as an issue on [DIGI-UW/roaming-care-ig](https://github.com/DIGI-UW/roaming-care-ig/issues), or propose a correction as a pull request.

