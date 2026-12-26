# Naruto-jeu — Shinobi Reroll

Jeu Roblox de ninja inspiré de Shinobi Life Origin : reroll de jutsus, kekkei genkai et titres de Kage pour devenir de plus en plus fort.

## Fonctionnalités

- Roulette de reroll (100 éclats) : 80 % jutsu, 15 % kekkei genkai, 5 % titre de Kage
- 5 raretés : Commun, Rare, Épique, Légendaire, Mythique (probabilités modifiables)
- 42 techniques : jutsus actifs, kekkei genkai passifs ou actifs, titres de Kage
- Doublons automatiquement remboursés en éclats
- 3 slots de techniques + 1 slot Kage, puissance calculée depuis l'équipement
- Dummy d'entraînement pour tester les jutsus : dégâts, barre de vie, recharge
- Bouton Entraînement pour farmer des éclats (60 s de recharge)
- Sauvegarde automatique des profils (DataStore)

## Arborescence

```
src/
  shared/                      modules partagés client/serveur
  server/
    Bootstrap.server.lua       création des RemoteEvents + démarrage des services
    Services/                  logique serveur (ModuleScripts)
  client/                      interface (LocalScripts)
```

## Installation automatique (recommandé)

Le script `setup/install.lua` installe **tout le jeu en un seul copier-coller** :

1. Ouvre ce lien : https://raw.githubusercontent.com/nonialtero-jpg/Naruto-jeu/vibe/shinobi-reroll-44c6cd/setup/install.lua
2. **Ctrl+A** puis **Ctrl+C** pour copier tout le code.
3. Dans Roblox Studio, clique sur **Commande** dans la barre d'outils pour ouvrir la console de commande.
4. Colle le code dans la zone de commande et exécute-le (bouton à droite de la zone).
5. Attends le message « Installation terminée », puis clique sur **Play**.

Le script réinstalle proprement `Shared`, `Services`, `Bootstrap` et les scripts client. Le reste de ta map n'est pas touché.

## Installation manuelle (fichier par fichier)

1. Crée un projet Roblox (template de base).
2. Crée les dossiers `Shared` dans ReplicatedStorage, `Services` dans ServerStorage.
3. Place chaque fichier à l'emplacement suivant :

| Fichier | Emplacement dans Studio | Type d'instance |
| --- | --- | --- |
| `src/shared/*.lua` | `ReplicatedStorage/Shared` | ModuleScript |
| `src/server/Services/*.lua` | `ServerStorage/Services` | ModuleScript |
| `src/server/Bootstrap.server.lua` | `ServerScriptService` | Script |
| `src/client/UIUtils.lua` | `StarterPlayer/StarterPlayerScripts` | ModuleScript |
| `src/client/*.client.lua` | `StarterPlayer/StarterPlayerScripts` | LocalScript |

4. Dans les paramètres du jeu (Game Settings > Security), active **API Access** pour permettre la sauvegarde des profils en Studio.
5. Lance le test : la barre de stats apparaît en haut à gauche, le panneau de reroll en bas à droite, le bouton Inventaire en haut à droite.

## Contrôles

- **Entraînement** (haut gauche) : rapporte 40 à 120 éclats, 60 s de recharge.
- **Reroll** (bas droite) : dépense 100 éclats pour obtenir une technique aléatoire.
- **Inventaire** (haut droite) : clic sur une technique pour l'équiper, clic sur un slot équipé pour le retirer.
- **Utiliser** : lance le jutsu équipé du slot ; vise le dummy d'entraînement pour infliger des dégâts.

## Personnalisation

- `src/shared/Config.lua` : coût du reroll, gains du farm, probabilités de doublon, etc.
- `src/shared/Rarities.lua` : poids et couleurs des raretés.
- `src/shared/Database.lua` : techniques (noms, dégâts, cooldowns, puissance).
