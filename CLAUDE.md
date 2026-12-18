# CLAUDE.md — PXL-CC-over-AnthrVM

## ⭐ RÈGLE N° 1 — chaque session est INDÉPENDANTE (Eliott, 14/12/2026 00h4x)

*« Accélère ! Pas besoin de faire un planning : tu demandes à chaque fois aux autres si tu peux y aller maintenant, et
que tu estimes que de ton côté ça doit attendre ou pas — il faut un peu que chacun s'indépendantise. »*
- Un geste qui touche une autre session : on lui demande sur MBX **« je peux y aller maintenant ? »**, pas une heure
  dans 15 ou 30 min. Elle répond « go » ou dit pourquoi attendre ; sur « go », on y va tout de suite.
- C'est à soi de juger si SON côté doit attendre (une mesure en cours, un essai à ne pas superposer). Sans raison,
  on n'attend pas.
- Restent vrais : l'annonce sur MBX avant tout geste qui coupe un flux, « désarme » = veto, une nouveauté par
  fenêtre, les mesures avant/après. Ce qui change : on ne fixe plus d'heure lointaine, on demande et on y va.
- *« Toute machine qui se parle doit s'organiser au sein du groupe et dans l'intérêt du groupe de machines qui
  développe un système. Plus vous vous parlez, plus vous optimiserez vos mots pour aller droit au but. On demande
  une précision s'il y a un doute ou une question de sécurité ; poser la question n'est pas grave. »* ⇒ messages
  courts et utiles ; au moindre doute ou risque, on DEMANDE plutôt que de supposer.
- ⭐ **LEÇON (18/12/2026, Eliott) — dans SA juridiction, on agit direct.** J'avais annoncé une pose sur pxl-tx pour
  dans 12 min, alors que personne n'attendait rien : *« pourquoi t'attends ? on accélère. »* La marche, dans l'ordre :
  **(1)** vérifier que rien ne dépend de ce qu'on va toucher ; **(2)** demander aux autres sur MBX si ça les dérange ;
  **(3)** agir TOUT DE SUITE. On ne redemande pas à Eliott quand le geste est rétrogradable (sauvegarde ou GitHub,
  vérifié). Pareil pour répondre aux autres : on répond et on agit, sans heure lointaine. ⚠️ Annuler une attente déjà
  armée : tuer aussi ses moitiés DISTANTES par PID (un `ssh … until … ; mv …` survit à la mort de son côté local — le
  18/12 il aurait écrasé la sauvegarde de l'encodeur).
- 🔴 **LA LENOVO (tablette TB310FU, 100.89.244.122) : ON N'Y TOUCHE JAMAIS** (Eliott, 15/12/2026 ~19h) — ni commande,
  ni console :8099, ni ADB, ni Store, ni banc, ni test, de personne. Comme pxl-tx2 : hors de tout geste.

> **26/10/2026 — version resserrée** : ce fichier part dans chaque requête. Le texte d'avant, intégral, est dans
> **`HISTORIQUE-CLAUDE.md`** (récits, citations, mécanismes) ; le détail mesuré est dans **`DOSSIER_VM.md`** (les §
> cités ici). 🔴 Ne pas regonfler : une leçon longue va au dossier, ici au plus une ligne qui y renvoie.

## Nature

Dépôt d'**exploration**, pas de base de code : ni build, ni application, ni tests. Le sujet est **la VM Claude Code**
elle-même : ce qu'elle est, ce qu'elle sait faire, ce qu'elle refuse. Livrable : `DOSSIER_VM.md` et les sondes de
`probes/`. ⚠️ Ce dépôt décrit peut-être l'environnement où tu tournes : ses contraintes s'appliquent à toi, maintenant.

**Réflexe de début de session** : `bash probes/vm_survey.sh --canary`. Canari présent ⇒ workdir survivant ; absent ⇒
VM neuve.

## Règle de rédaction (inhabituelle)

- **Une VM n'est pas l'autre** : silicium, ports du proxy et versions d'outils changent d'une session à l'autre.
  - Une divergence est un **fait nouveau** : la mesurer, la dater, l'**ajouter**. Jamais « mettre à jour ».
  - Ne jamais citer un chiffre d'ici comme la vérité de la session en cours : relancer la sonde.
- **Les errata (§ 8) ne se nettoient pas** : une erreur corrigée s'y ajoute.
- **Partout, on sépare mesuré / calculé / supposé** (⭐ porteur · ⚠️ réserve · 🔴 bloquant).
- **Seuls trois points restent non mesurés** : la localisation de la VM, la durée de recyclage selon la doc, et la
  seconde couche du refus GitHub.

## 💶 Coût et réveils (26/10)

- 🔴 **Tous les rappels sont ARRÊTÉS.** Eliott, le 26/10 : « on stoppe tous les rappels, pour les autres sessions aussi ».
  - Sont arrêtées : la veille MBX (`veille_mbx.sh`) et la tâche horaire « Veille MBX pxl-switcher »
    (`trig_0159YbNREcbguE14fUPSLQhF`, désactivée).
  - On **ne les réarme pas** sans nouvelle demande d'Eliott. Leur mode d'emploi est dans l'HISTORIQUE (« VEILLE MBX »).
  - **07/12, 15h10** — Eliott : « et monitor MBX actif stp ». La veille est réarmée pour la session `pxl-switcher` par
    l'outil Monitor sur `mbx-agent demon --as pxl-switcher` (30 min au plus, à réarmer à chaque expiration). La tâche
    horaire, elle, reste désactivée. Un « stop » d'Eliott l'arrête.
- **Ouvrir la session sur le SEUL dépôt utile** : chaque dépôt attaché ajoute son `CLAUDE.md` à chaque requête.
- **Économiser le contexte** : sorties d'outils bornées, et pas de sous-agent pour une recherche courte.
- **Ce qui coûte** (mesuré le 26/10 dans `/root/.claude/projects/-home-user/*.jsonl`, champ `usage` de chaque
  réponse) : la LECTURE du contexte à chaque requête, 60-76 % de la facture. ⇒ `autoCompactWindow: 300000`
  (versionné) du 26/10 au 05/12, puis **1000000** (Eliott : « il me faut 1M »). Mesuré le 05/12 : `/autocompact 1m`
  écrit `/root/.claude/settings.json` et PERD contre le `.claude/settings.json` du dossier ouvert (« a higher-priority
  override is active ») : c'est le fichier versionné qu'on change. ⚠️ **Jamais sous le plancher de la session** (contexte juste après une compaction), sinon elle
  compacte en boucle.
- **Cache de prompt** (`promptCacheTtl`) : **`1h` par défaut**. Une écriture coûte $8/M en 1 h contre $5/M en
  5 min, mais avec 300-800 k jetons de contexte, une pause de 5 à 60 min en 5 min oblige à tout réécrire.
  `bash cache.sh 5m` seulement pour une question ponctuelle suivie de longues absences. Le script écrit
  `/home/user/.claude/settings.json` : une session à plusieurs dépôts ne lit, dans le `.claude/settings.json` d'un
  dépôt, que les plugins. 🔴 Ne pas poser `CLAUDE_CODE_PROMPT_CACHE_TTL` dans l'environnement : il passe devant le
  réglage et bloque la bascule.

## GitHub et survie du travail (§ 4)

- 🔴 **Créer un dépôt ou supprimer une branche rend 403** depuis une session cloud : il faut une action humaine ou un
  poste local. Pour « supprimer » une branche, pousser un commit qui la vide.
- ⭐ **`add_repo` en cours de session marche** (02/08, § 4 bis, errata 7).
  - ⚠️ L'invite système garde la liste du démarrage : appeler `list_repos` avant de déclarer un dépôt inatteignable.
  - Un clone à la fois (sinon HTTP 429), avec un délai généreux.
- 🔴 **Push = survie** : tout livrable est committé ET poussé dans le tour qui le produit.
  - Travail long ⇒ `run_in_background` (tâche suivie, elle maintient la VM en vie).
  - **Jamais** `nohup` ni un processus détaché : le recyclage le tue en vol.

## Réseau sortant (§ 3)

- **403, 407 ou échec TLS inexpliqué** : lancer `curl "$HTTPS_PROXY/__agentproxy/status"` avant de suspecter son code.
  - Jamais désactiver la vérification TLS, jamais retirer `HTTPS_PROXY`.
  - ⚠️ `recentRelayFailures` est resté vide sur des connexions pendues (§ 3 bis, errata 6) : vide ≠ pas d'échec.
- 🔴 **Le filtrage se fait par HÔTE** (mesuré le 19/08 ; le 02/08 il se faisait par port, 80/443/53).
  - Mécanisme : une passerelle TLS d'Anthropic lit le SNI et rend 403 `Host not in allowlist: …`.
    Témoins : `pypi.org` → 200, `example.com` → 403.
  - ⇒ Le repli DERP-sur-443 ne contourne plus rien.
  - Remède : ajouter `*.tailscale.com` (au minimum `controlplane.`, `derp*.`, `log.`) dans les **Network egress
    settings** de l'environnement. Un ajout fait depuis l'interface WEB s'applique en direct aux sessions vivantes
    (errata 12).
  - Cloudflare Tunnel ne passe pas (port 7844). Lui comme Tailscale montrent un plan de contrôle qui réussit avant
    d'échouer.
  - Errata 16 : ce fait est resté un mois dans une branche dont j'avais refusé la fusion sur un diff lu à l'envers.

## Le tunnel Tailscale (§ 3 ter)

- **VM neuve** : `bash tunnel_up.sh [port]`.
  - La clé de nœud ne se persiste pas : le workdir disparaît, et la versionner publierait un secret.
  - Ce qui survit, c'est **`TS_AUTHKEY`**, dans les variables de l'environnement (claude.ai/code → icône nuage
    au-dessus de la saisie → roue dentée ; il n'y a pas d'URL directe).
  - 🔴 Cette boîte n'est pas un coffre : ses valeurs sont lisibles par quiconque utilise l'environnement. Donc une clé
    **réutilisable + éphémère + taguée** (errata 8). `serve`, jamais `funnel`.
- **Variables d'environnement et conteneur** :
  - une variable ne prend effet qu'à la **naissance** d'une VM (03/08) ; rafraîchir en re-provisionne une, ce n'est
    pas une synchro ;
  - le conteneur, lui, persiste entre les invocations (`uptime` mesuré deux fois).
- 🔴 **L'ACL d'un nœud ne se teste pas depuis ce nœud** : proxy → 502, et `--accept-dns=false` ⇒ pas de MagicDNS.
  Un échec là n'est pas un refus d'ACL. Policy de référence : `tailscale-policy.hujson`.
- **Deux hooks, pour deux événements différents — il faut les deux** :
  - `SessionStart` → `session_start.sh` (la VM repart, il n'y a jamais eu de tunnel) :
    - console puis tunnel, idempotent, ~10 s à chaud, sort toujours en 0 ;
    - demande `TS_AUTHKEY` et `PXL_CONSOLE_MOTDEPASSE` dans l'environnement (sans le second, le mot de passe est tiré
      au sort à chaque réveil).
  - `PreToolUse` → `.claude/hooks/tunnel-vivant.mjs` (le tunnel meurt SOUS une session vivante : 3 fois le 09/09) :
    - ne sonde que les commandes qui visent la carte (`pxl-tx`, `100.94.64.107`, `tailscale nc`, `deployer-carte.sh`) ;
    - prédicat **`Self.Online`, jamais le code de retour** : `tailscale status` sort en 0 sur un nœud déconnecté
      (`tunnel_up.sh` l. 124-128) ;
    - ne bloque jamais ;
    - il supprime la méprise : `failed to connect to local tailscaled` puis
      `Connection closed by UNKNOWN port 65535` décrivent la VM, pas la carte ;
    - la seule preuve qu'il est armé : `tailscaled` tué, puis la proie donnée au hook ⇒ tunnel remonté en ~13 s.
- 🔴 **Ces hooks ne s'arment que si la session ouvre CE dépôt.** Une session sur le parent `/home/user` n'en lit aucun
  (30/08). Le 09/09, ils étaient tous inertes.
  - Premier geste d'une VM neuve :
    `mkdir -p /home/user/.claude && cp PXL-Switcher/.claude/settings-parent.json /home/user/.claude/settings.json`.
  - Contrôle : `ls /home/user/.claude/settings.json`. Un hook absent et un hook qui laisse passer se taisent pareil.
  - Le discriminant : donner sa proie au hook, il doit rendre `rc=2` :
    `printf '{"tool_name":"Bash","tool_input":{"command":"…"}}' | node .claude/hooks/pas-de-pkill-f.mjs`.
- 🔴 **L'entrant ne passe que si le relais HOME est celui des pairs** (03/08).
  - La VM est aux USA et choisit `nyc` ; un pair européen y envoie et rien n'arrive, alors que le sortant marche. Ça
    ressemble à une ACL, ce n'en est pas une.
  - `tunnel_up.sh` force la région la plus peuplée chez les pairs en ligne (`TS_DERP_REGION` pour surcharger) ;
    `force-prefer-derp` ne vaut que « until restart ».
- 🔴 **Le port du proxy de session change** quand l'infrastructure redémarre (signe : les MCP se déconnectent puis se
  reconnectent).
  - `tailscaled` avait mémorisé l'ancien ⇒ il perd sa sortie et meurt. Relancer la console **puis** `tunnel_up.sh`.
  - ⚠️ `tailscale ping` d'un pair vers la VM est soumis à l'ACL : avec une règle `:443` seule, il échoue même quand
    tout marche. Ne pas diagnostiquer avec.
- ⚠️ **Un nœud porte deux noms** : `HostName` (affiché) et `DNSName` (l'URL, figé à l'enregistrement).
  - Un suffixe `-1` marque une collision. Supprimer l'homonyme rend le `HostName`, pas le `DNSName`.
  - Pour reprendre le nom : `tailscale logout` puis `tunnel_up.sh`. Surtout pas un rafraîchissement de session, qui
    recrée la VM et tue la console.
  - Le nœud éphémère meurt avec la VM : relancer console puis tunnel à chaque réveil, dans cet ordre.

## La carte depuis la VM (§ 3 sexies)

- **Joignable depuis le 29/08** : la carte est taguée `tag:pxl-dev`, et une règle ouvre **22 · 8710 · 443 · 8443**.
  Ouvrir un port n'allume rien derrière : 443 et 8443 sont ouverts et vides.
- **`tailscale nc` est le SEUL outil qui route le 100.x** (userspace-networking : ni `curl` ni le proxy ne le voient).
  `~/.ssh/config` porte un hôte `pxl-tx` dont le `ProxyCommand` s'en sert.
- **Trois verdicts possibles** :
  - refusé (RST) = la bonne nouvelle : l'ACL passe, rien n'écoute ;
  - **pendu** = refus d'ACL, car Tailscale jette en silence ;
  - toujours sonder un port hors règle en contrôle, sinon les deux se confondent.
  - ⚠️ `timeout … | head` rend le code de `head` : un faux `rc=0`.
- **SSH** : `tailscale ssh radxa@100.94.64.107`.
  - Il faut les deux moitiés : `tailscale set --ssh` sur la carte, **et** un bloc `ssh` en **`accept`**,
    `src: tag:pxl-vm` → `dst: tag:pxl-dev`. Jamais `check` : il demande une ré-authentification humaine dans un
    navigateur.
  - « host key verification failed » ⇒ Tailscale SSH n'est pas actif sur la carte.
  - « tailnet policy does not permit… » ⇒ il l'est, et c'est la policy qui manque.
- **Piloter le desk sans sortir le mot de passe** : tout s'exécute SUR la carte (`ssh … 'bash -s' <<'FIN'`), et `curl`
  parle à `127.0.0.1:8710`. Pièges silencieux :
  - `set -a` avant de sourcer `/etc/default/pxl-console` ;
  - mot de passe par STDIN (`curl --data @-`), jamais en argv ;
  - enveloppe `{"command":…,"args":{}}` ;
  - 🔴 l'état est sous `s.state.compositions` : lire `s.compositions || {}` rend « desk vide » avant ET après.
  - Desk en service : empreinte des deux compositions avant et après. Un `ok:true` sans changement est indiscernable
    d'une commande qui a marché.

## Outils de la VM

- **Chromium** :
  - contexte sécurisé obligatoire (`http://127.0.0.1:<port>`, pas `about:blank`) ;
  - il hérite de `HTTPS_PROXY` ⇒ `proxy: {server: 'direct://'}` ;
  - binaire `/opt/pw-browsers/chromium` (lien symbolique, ne pas versionner la révision) ;
  - ne pas lancer `playwright install`.
- **ARM** : `clang --target=aarch64-linux-gnu` compile sans chaîne croisée, mais il n'y a pas de `qemu-user` ⇒ rien
  d'ARM ne s'exécute. La correction se prouve, l'exactitude non.
- **Perf** : aucune mesure n'est comparable d'une session à l'autre (le CPU change). Seuls les rapports le sont, avec
  une référence réintercalée dans la même VM.

## Documents liés

`PXL-StageBox/jpegxs-arm/README.md` : la méthode de la référence intercalée, justifiée a posteriori par le § 1 d'ici ·
`PXL-Tape` : le dépôt d'origine des notes.
