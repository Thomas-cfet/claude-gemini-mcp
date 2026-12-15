# Fonctionnement et intérêt

## Le principe : Claude pense, Gemini voit et produit

Claude excelle pour **raisonner, écrire, structurer et organiser** : synthèse de sources, plans, scripts, argumentation, code. En revanche, dans Claude Desktop, il ne peut pas nativement :

- **regarder une vidéo YouTube** (image et son) à partir de son lien ;
- **écouter un fichier audio** long ;
- **générer** des images, des voix, de la musique ou des vidéos.

Gemini, lui, est **nativement multimodal** sur ces points. L'idée est donc de ne pas choisir entre les deux : Claude reste l'interlocuteur, et **délègue à Gemini** les tâches multimédia, comme un chef de projet qui confie le tournage à un spécialiste.

## Architecture

```
 Vous
  │  (vous parlez en langage naturel)
  ▼
┌──────────────────┐   MCP (stdio)   ┌──────────────────────┐   HTTPS + clé API   ┌──────────────┐
│  Claude Desktop  │ ──────────────► │  gemini-mcp-server   │ ──────────────────► │  API Gemini  │
│  (client MCP)    │ ◄────────────── │  (lancé par npx,     │ ◄────────────────── │  (Google)    │
└──────────────────┘    résultats    │   en local)          │                     └──────────────┘
                                     └──────────────────────┘
                                               │
                                               ▼
                                  Documents\Gemini\{images,audio,musique,videos}
```

- **MCP (Model Context Protocol)** : protocole standard qui permet à une IA d'utiliser des outils externes.
- **Claude Desktop** est le *client* MCP : il lit `claude_desktop_config.json` au démarrage et lance les serveurs déclarés.
- **Le serveur MCP** est un petit programme Node.js lancé par `npx`. Il communique avec Claude par l'entrée/sortie standard (*stdio*) et appelle l'API Gemini avec votre clé.
- Les fichiers générés sont enregistrés dans les dossiers définis par les variables `GEMINI_*_OUTPUT_DIR`.

## Les 10 outils ajoutés à Claude

| Outil | Ce qu'il fait |
|---|---|
| `query` | Interroger Gemini, y compris avec des images, de l'audio, de la vidéo ou des documents |
| `search` / `fetch` / `reference_search` | Recherche et lecture de pages web côté Gemini |
| `generate_image` | Génération d'images |
| `generate_speech` | Synthèse vocale (TTS), utile pour les voix de podcast |
| `generate_music` | Génération de musique (Lyria), utile pour jingles et fonds sonores |
| `generate_video` / `check_video` / `generate_omni_video` | Génération de vidéos et suivi de leur avancement |

## Cas d'usage

### 1. Podcasts « intelligents »
Le meilleur exemple de complémentarité :
1. **Gemini** regarde les sources : vidéos YouTube, conférences, cours enregistrés.
2. **Claude** croise ces sources avec vos notes et lectures, vérifie la cohérence et écrit un **script de dialogue** à deux voix, structuré et argumenté.
3. **Gemini** transforme le script en **audio multi-voix** (`generate_speech`) et ajoute un **jingle** (`generate_music`).

> Exemple de demande : « Résume ces deux vidéos sur la politique monétaire de la BCE, écris un dialogue de 5 minutes entre un étudiant et une économiste, puis génère l'audio avec deux voix différentes. »

### 2. Exploiter YouTube pour les études
- Résumés de conférences avec **timestamps** des moments clés.
- Questions précises : « À quel moment parle-t-il de l'élasticité-prix ? »
- Extraction du contenu **visuel** (slides, schémas, tableaux au tableau), que les sous-titres seuls ne donnent pas.
- Fiches de révision rédigées ensuite par Claude.

### 3. Contenus visuels et vidéo
- Illustrations pour présentations ou posts.
- Courtes vidéos (intro, B-roll, storyboard) à partir d'un script écrit par Claude.

### 4. Second avis
Demander à Gemini de relire ou contredire une analyse de Claude, puis faire synthétiser les deux points de vue.

## Pourquoi ne pas utiliser Gemini seul (ou Antigravity) ?
Le Gemini intégré à Antigravity ou à gemini.google.com reste **cloisonné** : Claude ne peut pas s'en servir. Le serveur MCP crée le pont dans l'autre sens, pour que **tout le flux de travail tienne dans une seule conversation** avec Claude : recherche, rédaction, production audio et vidéo.

## Limites à connaître
- **Coût** : la génération (surtout vidéo) est payante au-delà du palier gratuit. Voir [`../02-guide-installation/paiement.md`](../02-guide-installation/paiement.md).
- **Serveur communautaire** : ce n'est pas un produit officiel de Google ni d'Anthropic. Relisez le code avant de lui confier une clé.
- **Données** : en palier gratuit, Google peut utiliser vos contenus pour améliorer ses produits. Évitez d'y envoyer des données personnelles ou confidentielles.
- **Vérification** : Gemini peut se tromper sur le contenu d'une vidéo. Vérifiez les citations et chiffres importants.
