Cette section s'adresse au personnel chargé de la sécurité et de la confidentialité des systèmes qui participent à SEDISH. Elle expose comment les
échanges de ce guide sont protégés aujourd'hui, ce qu'ils laissent exposé et ce qui doit être traité dans le déploiement ou dans les
politiques. Pour le contexte, voir le [module sécurité et confidentialité](https://hl7.org/fhir/R4/secpriv-module.html) et la
[liste de contrôle de sécurité](https://hl7.org/fhir/R4/security.html) de FHIR.

### Données échangées {#data}

Chaque échange de ce guide transporte des informations de santé personnelles :

* Les données démographiques du patient (nom, sexe, date de naissance, adresse, téléphone, nom de la mère, lieu de naissance et contacts), envoyées à
  OpenCR et conservées par lui.
* Les identifiants, dont l'identifiant national par empreinte digitale (fpnid).
* Les données cliniques (rencontres, observations, diagnostics, allergies, médicaments, vaccinations), conservées dans le SHR.

Le SHR ne conserve aucune donnée démographique : il réduit chaque Patient à un [stub](StructureDefinition-shr-patient-stub.html). Le
routeur envoie pourtant des Patient complets au SHR, si bien que des données démographiques traversent le canal `/SHR/fhir` (problème connu 19).

### Contrôles en place {#controls}

| Contrôle | Où | Protège contre |
|---|---|---|
| TLS sur chaque point de terminaison public (`openhimcore.*`, `opencr.*`, `shr.*`) | Proxy inverse nginx | L'écoute entre les sites et le HIE |
| Authentification HTTP Basic avec un client OpenHIM par système | OpenHIM | Les appels de systèmes inconnus |
| Accès aux canaux selon le rôle du client | Canaux OpenHIM | Un client qui appelle un service pour lequel il n'a pas de rôle |
| OpenCR enregistre quel client a écrit chaque dossier (étiquette `clientid`) | OpenCR | La perte de la provenance des dossiers du registre |
| Aucune donnée démographique conservée dans le SHR | Médiateur SHR (`mpiLinkOnly`) | La duplication des données d'identité hors du registre |
| Le résumé du patient n'est affiché que s'il contient la clé source de ce site, ou une date de naissance et un nom de famille concordants | Module ips | L'affichage du résumé d'un autre patient (pas encore installé ; voir le problème connu 21) |

### Risques résiduels {#risks}

Les échanges eux-mêmes ne traitent pas ces risques, qui doivent être corrigés dans le déploiement ou dans les politiques :

1. **Les identifiants de connexion d'un site donnent plus de droits que nécessaire.** Chaque client de site a le rôle `emr`. Ce rôle
   ouvre aussi `/consolidated/fhir` et l'écriture sur `/SHR/fhir`, si bien que les identifiants de connexion de n'importe quel site permettent de publier des bundles du pipeline ou de
   modifier des données cliniques (problème connu 25). Des rôles distincts pour les DME et pour le pipeline fermeraient cette brèche.
2. **Les DME exposent leurs propres identifiants de connexion.** `GET /openmrs/ws/rest/v1/systemsetting` répond sans
   authentification sur les trois instances, y compris pour `mpi-client.security.authtoken` (problème connu 27). mpi-client
   écrit aussi ce mot de passe dans son journal au niveau INFO (problème connu 28). Les mots de passe des clients OpenHIM devraient être
   changés une fois ce point de terminaison fermé.
3. **Le résumé du patient peut appartenir à quelqu'un d'autre.** Le xds-sender déployé aujourd'hui recherche le patient par iSantePlus ID,
   qui se répète d'un site à l'autre (problème connu 21). Le SHR peut aussi lier un dossier au mauvais dossier maître (golden record) par
   un tel identifiant (problème connu 24a).
4. **Aucun audit au niveau de l'utilisateur.** OpenHIM journalise quel système a appelé ; rien n'enregistre quelle personne du site a recherché un
   patient. L'audit des accès des utilisateurs reste à la charge de chaque DME.
5. **Authentification Basic.** Les mots de passe accompagnent chaque appel (à l'intérieur de TLS) et sont stockés dans les propriétés globales.
   mpi-client prend aussi en charge les identifiants client OAuth (`mpi-client.security.authType=oauth`), que SEDISH n'utilise
   pas.
6. **La synchronisation site-Consolidé sort du cadre de ce guide.** Elle transporte les mêmes données en JSON sur HTTPS avec sa propre
   authentification, que ce guide n'a pas examinée (problème connu 20).

### Exigences pour les nouveaux participants {#requirements}

Un système qui rejoint SEDISH DOIT utiliser son propre client OpenHIM et NE DOIT PAS partager ses identifiants de connexion avec un autre système. Il
DOIT appeler OpenHIM uniquement via TLS. Il NE DEVRAIT PAS exposer ses identifiants de connexion OpenHIM par une interface
non authentifiée.
