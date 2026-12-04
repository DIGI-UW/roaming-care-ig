# SEDISH Roaming Care Implementation Guide

The HL7 FHIR R4 Implementation Guide for roaming care in SEDISH, the Haitian health information exchange: how a
patient registered at one iSantePlus site is recognised, and their history seen, at another.

It covers two complementary paths:

* **Real time:** iSantePlus EMR, then OpenHIM `/CR/fhir`, then OpenCR. The golden record comes back at
  registration.
* **Scheduled:** site sync to the Consolidé database, then the SQLMesh FHIR pipeline, then OpenHIM
  `/consolidated/fhir`, then the FHIR router, then OpenCR and the Shared Health Record.

It also covers the cross-site summary a site fetches from `/SHR/ips`.

* **Published guide (CI build):** https://digi-uw.github.io/roaming-care-ig/
* **Deployment configuration:** [charess-org/sedish PR #10](https://github.com/charess-org/sedish/pull/10), `CONFIGURATION.md`

The profiles describe what the systems actually send and accept, read from their code:

* [DIGI-UW/sedish-fhir-pipeline](https://github.com/DIGI-UW/sedish-fhir-pipeline)
* [DIGI-UW/fhir-router-mediator](https://github.com/DIGI-UW/fhir-router-mediator)
* [DIGI-UW/shared-health-record](https://github.com/DIGI-UW/shared-health-record)
* [DIGI-UW/client-registry-fork](https://github.com/DIGI-UW/client-registry-fork)
* charess-org/iSantePlus (mpi-client, fhir2, the registry search, the ips module)

When one of them changes what it sends, update the profiles in the same release. Gaps between the systems and
FHIR, and between the systems and their documentation, are listed in
[`input/pagecontent/known-issues.md`](input/pagecontent/known-issues.md).

## Repository layout

| Path | Contents |
|---|---|
| `sushi-config.yaml` | IG metadata, pages and menu |
| `input/fsh/` | FHIR Shorthand: aliases and rule sets, naming systems, code systems, extensions, profiles, examples, CapabilityStatements |
| `input/pagecontent/` | Narrative pages (Markdown) |
| `input/images/` | Architecture diagram (SVG) |
| `input/includes/menu.xml` | The navbar, with English and French labels |
| `local-template/` | On top of `fhir2.base.template`: the header and footer colours of the first builds, and an EN/FR switch in the title band |
| `.github/workflows/` | `test.yml` builds every pull request. `publish.yml` publishes `main` to GitHub Pages. |

## Building locally

Prerequisites: Node.js 18 or later, and Docker (or Java 17+, Ruby and Jekyll).

```sh
npm install -g fsh-sushi
curl -L https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar \
  -o input-cache/publisher.jar --create-dirs
docker run --rm -v "$PWD":/ig -w /ig hl7fhir/ig-publisher-base:latest \
  java -jar ./input-cache/publisher.jar publisher -ig . -trust-template fhir2.base.template
open output/index.html
```

The IG Publisher runs SUSHI itself. With Java, Ruby and Jekyll installed locally, run the same `java -jar` line
without Docker. Add `-tx n/a` when the HL7 terminology server is unreachable.

To check only the FHIR Shorthand, which is much faster, run `sushi build .`. Review `output/qa.html` after a full
build.

## Conventions

* Wire URIs are kept as they are sent: identifier systems under `http://isanteplus.org/openmrs/fhir2/` and
  `http://sedish-haiti.org/fhir/`, and the OpenMRS extensions under `http://fhir.openmrs.org/ext/`. Definitions
  owned by this guide use its canonical.
* Examples follow one fictional patient, Marie Exemple, at Ste Anne (75101) and Sainte Claire d'Assise (54111),
  and reference each other consistently. Do not use real people's names or identifiers.
* Never put credentials in examples or pages.

## Translations

The guide is published in English (the master language) and French, the language of the iSantePlus interface.

* French pages: `input/translations/fr/pagecontent/`, one file per page in `input/pagecontent/`, same name.
* French artifact text: `input/translations/fr/*.po`. Each build writes fresh templates to `translations/fr/po/`
  (not committed): copy new entries across and fill `msgstr`. An empty `msgstr` is read as an empty
  translation, not as "use the English", so copy the English when there is nothing to translate.
* Profile descriptions: the IG Publisher does not put `StructureDefinition.description` in the `.po` files, so
  each profile carries its French description as a `translation` extension in its FSH.
* Vocabulary: `input/translations/glossary-fr.md`, taken from the iSantePlus French interface.

When you change English text, update the French in the same pull request, or open an issue saying it is pending.

## Licence

CC-BY-SA-4.0. See [LICENSE.md](LICENSE.md).
