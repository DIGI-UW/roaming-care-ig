### 0.1.0 (2026-12-04) {#0-1-0-2026-12-04}

Première ébauche. Décrit la pile de continuité des soins entre sites de SEDISH telle que la PR #10 de charess-org/sedish (`08dec62`) la déploie :
client-registry-fork `develop` (`1a5a945`), shared-health-record `develop` (`127f58a`), fhir-router-mediator
(`b7e7cf3`), sedish-fhir-pipeline (`871c35c`) et les DME iSantePlus de charess-org/iSantePlus (`a82e71c`).

Le guide est publié en anglais et en français. Il suit les
[recommandations HL7 pour les IG](https://build.fhir.org/ig/FHIR/ig-guidance/en/index.html) : le modèle
`fhir2.base.template`, une page Contexte qui définit must support, une page Sécurité et confidentialité, une page
Téléchargements, des notes d'usage au lieu de `0..0` et de valeurs fixes pour ce que les émetteurs font
aujourd'hui, et des exemples qui ne déclarent pas `meta.profile`.
