local Items = {
	{ Id = "boule_de_feu", Name = "Boule de Feu", Type = "Jutsu", Rarity = "Common", Element = "Feu", Damage = 8, Cooldown = 3, Power = 10, Description = "Lance une boule de feu enflammée." },
	{ Id = "clone_dombre", Name = "Clon d'Ombre", Type = "Jutsu", Rarity = "Common", Element = "Ombre", Damage = 5, Cooldown = 12, Power = 10, Description = "Crée un clone pour distraire l'ennemi." },
	{ Id = "projection_eau", Name = "Projection d'Eau", Type = "Jutsu", Rarity = "Common", Element = "Eau", Damage = 6, Cooldown = 3, Power = 10, Description = "Projette un jet d'eau pressurisé." },
	{ Id = "mur_de_terre", Name = "Mur de Terre", Type = "Jutsu", Rarity = "Common", Element = "Terre", Damage = 7, Cooldown = 5, Power = 10, Description = "Forme un mur de pierres compact." },
	{ Id = "lame_de_vent", Name = "Lame de Vent", Type = "Jutsu", Rarity = "Common", Element = "Vent", Damage = 7, Cooldown = 3, Power = 10, Description = "Décoche une lame coupante de vent." },
	{ Id = "decharge", Name = "Décharge", Type = "Jutsu", Rarity = "Common", Element = "Foudre", Damage = 7, Cooldown = 4, Power = 10, Description = "Libère une petite décharge électrique." },

	{ Id = "chidori", Name = "Chidori", Type = "Jutsu", Rarity = "Rare", Element = "Foudre", Damage = 20, Cooldown = 6, Power = 25, Description = "Lance une lance d'éclairs concentrée." },
	{ Id = "grande_boule_de_feu", Name = "Grande Boule de Feu", Type = "Jutsu", Rarity = "Rare", Element = "Feu", Damage = 18, Cooldown = 5, Power = 25, Description = "Une boule de feu beaucoup plus massive." },
	{ Id = "lame_eau_tranchante", Name = "Lame d'Eau Tranchante", Type = "Jutsu", Rarity = "Rare", Element = "Eau", Damage = 16, Cooldown = 5, Power = 25, Description = "Une lame d'eau affûtée comme du verre." },
	{ Id = "rafale_sable", Name = "Rafale de Sable", Type = "Jutsu", Rarity = "Rare", Element = "Vent", Damage = 15, Cooldown = 5, Power = 25, Description = "Envoie une rafale de sable abrasive." },
	{ Id = "pierres_vivantes", Name = "Pierres Vivantes", Type = "Jutsu", Rarity = "Rare", Element = "Terre", Damage = 14, Cooldown = 6, Power = 25, Description = "Des rochers prennent vie et foncent sur l'ennemi." },

	{ Id = "rasenshuriken", Name = "Rasenshuriken", Type = "Jutsu", Rarity = "Epic", Element = "Vent", Damage = 30, Cooldown = 8, Power = 50, Description = "Une lame en forme d'obus tournoyant." },
	{ Id = "lame_fulminante", Name = "Lame Fulminante", Type = "Jutsu", Rarity = "Epic", Element = "Foudre", Damage = 32, Cooldown = 8, Power = 50, Description = "Une lame forgée dans la foudre." },
	{ Id = "mur_lave", Name = "Mur de Lave", Type = "Jutsu", Rarity = "Epic", Element = "Feu", Damage = 28, Cooldown = 7, Power = 50, Description = "Élève un mur de lave incandescente." },
	{ Id = "tornado_sable", Name = "Tornade de Sable Géante", Type = "Jutsu", Rarity = "Epic", Element = "Vent", Damage = 27, Cooldown = 8, Power = 50, Description = "Un vortex de sable dévastateur." },
	{ Id = "tsunami", Name = "Vague Tsunami", Type = "Jutsu", Rarity = "Epic", Element = "Eau", Damage = 29, Cooldown = 8, Power = 50, Description = "Une vague géante submersive." },

	{ Id = "rasengan", Name = "Rasengan", Type = "Jutsu", Rarity = "Legendary", Element = "Feu", Damage = 50, Cooldown = 12, Power = 100, Description = "Une sphère de chakra enflammée qui tourne." },
	{ Id = "cent_lames_eau", Name = "Cent Lames d'Eau", Type = "Jutsu", Rarity = "Legendary", Element = "Eau", Damage = 45, Cooldown = 10, Power = 100, Description = "Des centaines de lames d'eau." },
	{ Id = "seisme_pierre", Name = "Séisme de Pierre", Type = "Jutsu", Rarity = "Legendary", Element = "Terre", Damage = 48, Cooldown = 12, Power = 100, Description = "Fracture le sol et provoque un séisme." },
	{ Id = "tempete_lames_vent", Name = "Tempête de Lames de Vent", Type = "Jutsu", Rarity = "Legendary", Element = "Vent", Damage = 46, Cooldown = 10, Power = 100, Description = "Une tempête de lames tranchantes." },
	{ Id = "orage_celeste", Name = "Orage Céleste", Type = "Jutsu", Rarity = "Legendary", Element = "Foudre", Damage = 47, Cooldown = 12, Power = 100, Description = "Provoque un orage destructeur sur l'ennemi." },

	{ Id = "lame_orange_supreme", Name = "Lame d'Orage Suprême", Type = "Jutsu", Rarity = "Mythic", Element = "Foudre", Damage = 75, Cooldown = 15, Power = 200, Description = "Une lame d'éclairs d'une puissance colossale." },
	{ Id = "boule_feu_solaire", Name = "Boule de Feu Solaire", Type = "Jutsu", Rarity = "Mythic", Element = "Feu", Damage = 78, Cooldown = 15, Power = 200, Description = "Une petite étoile enflammée." },
	{ Id = "tsunami_supreme", Name = "Tsunami Suprême", Type = "Jutsu", Rarity = "Mythic", Element = "Eau", Damage = 72, Cooldown = 15, Power = 200, Description = "Un mur d'eau capable de tout submerger." },
	{ Id = "cyclone_annihilateur", Name = "Cyclone Annihilateur", Type = "Jutsu", Rarity = "Mythic", Element = "Vent", Damage = 74, Cooldown = 15, Power = 200, Description = "Un cyclone qui balaie tout sur son passage." },
	{ Id = "montagne_vivante", Name = "Montagne Vivante Suprême", Type = "Jutsu", Rarity = "Mythic", Element = "Terre", Damage = 70, Cooldown = 15, Power = 200, Description = "Une montagne entière qui s'écroule." },

	{ Id = "sens_chakra", Name = "Sens du Chakra", Type = "KekkeiGenkai", Rarity = "Rare", Element = "Aucun", Damage = 0, Cooldown = 0, Power = 30, Description = "Perçoit le chakra des autres Shinobis. Passif." },
	{ Id = "peau_de_pierre", Name = "Peau de Pierre", Type = "KekkeiGenkai", Rarity = "Rare", Element = "Terre", Damage = 0, Cooldown = 0, Power = 30, Description = "Durcit sa peau et la rend aussi dure que la pierre. Passif." },

	{ Id = "goka_mekkyu", Name = "Goka Mekkyu", Type = "KekkeiGenkai", Rarity = "Epic", Element = "Feu", Damage = 35, Cooldown = 10, Power = 60, Description = "Fait exploser l'ennemi de l'intérieur." },
	{ Id = "ecorce_supreme", Name = "Peau d'Écorce Suprême", Type = "KekkeiGenkai", Rarity = "Epic", Element = "Terre", Damage = 0, Cooldown = 0, Power = 60, Description = "Recouvre son corps d'une écorce incassable. Passif." },

	{ Id = "sharingan", Name = "Sharingan", Type = "KekkeiGenkai", Rarity = "Legendary", Element = "Aucun", Damage = 0, Cooldown = 0, Power = 120, Description = "Perçoit et copie les techniques adverses. Passif." },
	{ Id = "byakugan", Name = "Byakugan", Type = "KekkeiGenkai", Rarity = "Legendary", Element = "Aucun", Damage = 0, Cooldown = 0, Power = 120, Description = "Voit à 360 degrés, même à travers les obstacles. Passif." },
	{ Id = "kagutsuchi", Name = "Kagutsuchi", Type = "KekkeiGenkai", Rarity = "Legendary", Element = "Feu", Damage = 55, Cooldown = 12, Power = 120, Description = "Forge une flamme bleue noire inextinguible." },

	{ Id = "rinnegan", Name = "Rinnegan", Type = "KekkeiGenkai", Rarity = "Mythic", Element = "Aucun", Damage = 0, Cooldown = 0, Power = 250, Description = "L'œil de tous les mondes. Passif." },
	{ Id = "mangekyo_sharingan", Name = "Mangekyo Sharingan", Type = "KekkeiGenkai", Rarity = "Mythic", Element = "Ombre", Damage = 0, Cooldown = 0, Power = 250, Description = "L'éveil ultime du Sharingan. Passif." },
	{ Id = "amaterasu", Name = "Amaterasu", Type = "KekkeiGenkai", Rarity = "Mythic", Element = "Feu", Damage = 80, Cooldown = 15, Power = 250, Description = "Des flammes noires qui brûlent à l'infini." },

	{ Id = "hokage", Name = "Hokage", Type = "Kage", Rarity = "Legendary", Element = "Feu", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Feu. Passif." },
	{ Id = "kazekage", Name = "Kazekage", Type = "Kage", Rarity = "Legendary", Element = "Vent", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Sable. Passif." },
	{ Id = "mizukage", Name = "Mizukage", Type = "Kage", Rarity = "Legendary", Element = "Eau", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Eau. Passif." },
	{ Id = "tsuchikage", Name = "Tsuchikage", Type = "Kage", Rarity = "Legendary", Element = "Terre", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Terre. Passif." },
	{ Id = "raikage", Name = "Raikage", Type = "Kage", Rarity = "Legendary", Element = "Foudre", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Foudre. Passif." },
	{ Id = "kage_supreme", Name = "Kage Suprême", Type = "Kage", Rarity = "Mythic", Element = "Ombre", Damage = 0, Cooldown = 0, Power = 1000, Description = "La somme de tous les Kage. Passif." },
}

local byId = {}
for _, item in ipairs(Items) do
	byId[item.Id] = item
end

local Database = {}

function Database.GetAll()
	return Items
end

function Database.GetById(id)
	return byId[id]
end

return Database
