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
- Interface avec **menu principal** : bouton Menu pour accéder au reroll (roue), à l'inventaire et à l'admin
- Boutons **X** pour fermer chaque panneau
- **Effets visuels des attaques** : projectiles colorés selon l'élément (feu, eau, vent, terre, foudre, ombre), traînées de particules, explosion à l'impact et dégâts flottants
- **Yeux lumineux soudés au visage** avec les kekkei genkai oculaires équipés : Sharingan (rouge), Mangekyo (violet), Byakugan (bleu), Rinnegan (mauve)
- Commandes **Admin réservées au propriétaire** : donner des éclats et des items, noclip, invisible, vitesse, vol et ban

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

Le script réinstalle proprement `Shared`, `Services`, `Bootstrap` et les scripts client (il supprime aussi les anciennes interfaces). Le reste de ta map n'est pas touché.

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
| `src/client/MainMenu.client.lua` | `StarterPlayer/StarterPlayerScripts` | LocalScript |

4. Dans les paramètres du jeu (Game Settings > Security), active **API Access** pour permettre la sauvegarde des profils en Studio.
5. Lance le test : la barre de stats apparaît en haut à gauche et le bouton **Menu** en haut à droite.

## Contrôles

- **Menu** (haut droite) : ouvre le menu principal.
- **Reroll (roue)** : dans le menu, lance la roulette pour débloquer une technique aléatoire (100 éclats).
- **Inventaire** : dans le menu ; clic sur une technique pour l'équiper, clic sur un slot équipé pour le retirer. Bouton **X** pour fermer.
- **Utiliser** : dans l'inventaire, lance le jutsu équipé du slot en visant le dummy d'entraînement ; le projectile et l'impact sont visibles.
- **Entraînement** (haut gauche) : rapporte 40 à 120 éclats, 60 s de recharge.
- **Vol** (admin) : active **Vol** dans le panneau Admin ; tu advances **là où tu regardes** (regarde en haut pour monter, en bas pour descendre). Reclique sur **Vol** pour arrêter. Active aussi **Noclip** pour traverser les murs.
- **Admin** : dans le menu, visible uniquement pour le propriétaire du jeu.

## Permissions administrateur

Seul le propriétaire du jeu peut utiliser le panneau **Admin** (vérification côté serveur : les autres joueurs n'y ont pas accès). Le UserId du propriétaire est configuré dans `src/shared/Config.lua` (`OwnerUserIds`).

Le panneau Admin permet :
- de donner des éclats (+500, +5000) et des items (Rasengan, Rinnegan, Kage Suprême)
- **Noclip** : traverser les murs
- **Vol** : voler en regardant simplement la direction
- **Invisible** : rendre son personnage invisible
- **Vitesse rapide** : avancer beaucoup plus vite
- **Ban / Unban** : bannir ou rétablir un joueur (pseudo d'un joueur en ligne ou UserId) ; le ban est sauvegardé et le joueur est expulsé

## Personnalisation

- `src/shared/Config.lua` : coût du reroll, gains du farm, UserIds des admins, etc.
- `src/shared/Rarities.lua` : poids et couleurs des raretés.
- `src/shared/Database.lua` : techniques (noms, dégâts, cooldowns, puissance).
- `src/server/Services/VFXService.lua` : couleurs des éléments et effet des yeux.
