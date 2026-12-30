local _,P=...
-- WCL Forever, top 100 by role. Each entry is {spec, best rank, points, count, gear IDs, boss records, level}.
P.asOf="29–30/12/2026"
-- 29/12/2026: boards 4, 5, 9. 30/12/2026: remaining boards. Rank 0 denotes outside top 100.
P.specs={
    [0]="Prêtre · Ombre",
    [1]="Démoniste · Démonologie",
    [2]="Guerrier · Armes",
    [3]="Voleur · Combat",
    [4]="Chasseur · Précision",
    [5]="Voleur · Assassinat",
    [6]="Démoniste · Affliction",
    [7]="Chaman · Amélioration",
    [8]="Druide · Farouche",
    [9]="Chasseur · Maîtrise des bêtes",
    [10]="Mage · Feu",
    [11]="Voleur · Finesse",
    [12]="Chaman · Élémentaire",
    [13]="Mage · Arcanes",
    [14]="Chasseur · Survie",
    [15]="Druide · Équilibre",
    [16]="Paladin · Vindicte",
    [17]="Guerrier · Fureur",
    [18]="Mage · Givre",
    [19]="Démoniste · Destruction",
    [20]="Paladin · Protection",
    [21]="Guerrier · Protection",
    [22]="Druide · Gardien",
    [23]="Paladin · Sacré",
    [24]="Druide · Restauration",
    [25]="Prêtre · Sacré",
    [26]="Chaman · Restauration",
    [27]="Prêtre · Discipline",
}
P.items={
    [13211]="Objet 13211",
    [249396]="Objet 249396",
    [277844]="Objet 277844",
    [278263]="Objet 278263",
    [278916]="Objet 278916",
    [278970]="Objet 278970",

    [280924]="Crown of Conviction",
    [19426]="Orbe de Sombrelune",
    [226955]="Épaulettes vertueuses",
    [272411]="Cape en tisse-arcane",
    [280919]="Garb of Conviction",
    [226953]="Couvre-bras vertueux",
    [278923]="Grips of Tortured Worlds",
    [18405]="Ceinture de l'archimage",
    [22342]="Leggings of Torment",
    [226959]="Mules vertueuses",
    [12543]="Songstone of Ironforge",
    [22433]="Don Mauricio's Band of Domination",
    [272438]="Analyseur de faiblesse",
    [13968]="Eye of the Beast",
    [228166]="Key to the Kingdom",
    [278667]="Sorrow's Reflection",
    [280887]="Demonheart Skullcap",
    [278495]="King's Covenant",
    [19050]="Mantelet des Grumegueules",
    [14153]="Robe du Vide",
    [18497]="Sublime Wristguards",
    [226911]="Protège-mains Mortebrume",
    [273940]="Jambières cœur-de-démon",
    [11822]="Omnicast Boots",
    [278395]="Band of the Bound Wyrm",
    [272406]="Anneau de canaliste",
    [18467]="Royal Seal of Eldre'Thalas",
    [22383]="Lame feuille-de-saule",
    [19315]="Toucher de Therazane",
    [13938]="Bonecreeper Stylus",
    [12640]="Heaume Coeur-de-lion",
    [18205]="Eskhandar's Collar",
    [272741]="Espauliers de qualité en plaques",
    [278412]="Cloak of the Unerring",
    [252484]="Tunique grumegueule",
    [278322]="Bearclaw Bracers",
    [272793]="Gantelets de qualité de lieutenant-commandant en plaques",
    [272791]="Ceinturon de qualité de chevalier-capitaine en plaques",
    [280901]="Legplates of Glory",
    [272792]="Bottes de qualité de chevalier-champion en plaques",
    [19325]="Anneau de Don Julio",
    [272408]="Chevalière de coupe-gorge",
    [19289]="Carte de Sombrelune : Maelström",
    [19287]="Carte de Sombrelune : Héroïsme",
    [22384]="Eloquente",
    [871]="Rafaleuse",
    [19107]="Sanguinaire",
    [226829]="Coiffe Sombremante",
    [279498]="Locket of Forbidden Love",
    [226826]="Spallières Sombremante",
    [278962]="Omenfur Pelt",
    [226825]="Tunique Sombremante",
    [226830]="Brassards Sombremante",
    [226828]="Poignes Sombremante",
    [272395]="Sangle d’assassin",
    [226827]="Pantalon Sombremante",
    [226831]="Souliers Sombremante",
    [274444]="Insigne supérieur de la Horde",
    [18537]="Counterattack Lodestone",
    [278218]="Rumination",
    [18202]="Eskhandar's Left Claw",
    [287026]="Escape Plan",
    [252605]="Heaume en écailles de dragon noir",
    [18404]="Pendentif en dent d'Onyxia",
    [280897]="Wildstalker's Spaulders",
    [252483]="Armure de l’aube",
    [226885]="Manchettes de belluaire",
    [278205]="Longwatch Handguards",
    [278951]="Darklash Girdle",
    [18736]="Plaguehound Leggings",
    [278919]="Pulsewalker Boots",
    [22321]="Heart of Wyrmthalak",
    [260205]="Tablette de recherches de Bien-né",
    [279910]="Beastslayer's Trident",
    [278957]="Buriza-Do Kyanon",
    [22150]="Perles de puissance ogre",
    [13340]="Cape of the Black Baron",
    [15063]="Gantelets diablosaures",
    [15062]="Jambières diablosaures",
    [10455]="Chained Essence of Eranikus",
    [12940]="Dal'Rend's Sacred Charge",
    [12939]="Dal'Rend's Tribal Guardian",
    [12651]="Blackcrow",
    [22267]="Spellweaver's Turban",
    [10142]="Mantelet de grand conseiller",
    [278964]="Darlissa's Embrace",
    [10213]="Brassards élégants",
    [18407]="Gants en gangrétoffe",
    [10137]="Bottes de grand conseiller",
    [278981]="Signet of Darkhallow",
    [278229]="Soulrip Staff",
    [280957]="Spiritcaller Crown",
    [280956]="Spiritcaller Spaulders",
    [227024]="Anneaux des Cinq tonnerres",
    [278542]="Dreamsap Wristguards",
    [280952]="Spiritcaller Grips",
    [252486]="Jambières en plumacier",
    [280953]="Spiritcaller Treads",
    [13209]="Seal of the Dawn",
    [12969]="Seeping Willow",
    [272432]="Totem du maelström",
    [226792]="Coiffe Cœur-Farouche",
    [19491]="Amulette de la Sombrelune",
    [226790]="Épaulettes Cœur-Farouche",
    [226788]="Poignets Cœur-Farouche",
    [280209]="Gloves of Stolen Divinity",
    [272396]="Ceinture de transfert",
    [15065]="Jambières de l'ours de guerre",
    [226794]="Brodequins Cœur-Farouche",
    [280065]="Behemoth Bones",
    [13965]="Blackhand's Breadth",
    [278477]="Sorlandris, Branch of a Thousand Shapes",
    [220606]="Idole du Rêve",
    [280898]="Wildstalker's Helm",
    [273902]="Spallières de traqueur sauvage",
    [278259]="Phantom Commander Cloak",
    [272397]="Ceinture de forestier",
    [280895]="Wildstalker's Legguards",
    [280894]="Wildstalker's Greaves",
    [278666]="Crystalstring Hornbow",
    [280455]="Manaflare Crown",
    [278441]="Dreamless Sky Epaulets",
    [14152]="Robe de l'archimage",
    [226929]="Manchettes du sorcier",
    [278971]="Gloves of Distant Self",
    [278520]="Moonscribe Trousers",
    [280452]="Manaflare Boots",
    [22268]="Draconic Infused Emblem",
    [270225]="Joyau de capitaine de la garde",
    [944]="Bâton de mage élémentaire",
    [22408]="Ritssyn's Wand of Bad Mojo",
    [272526]="Heaume de qualité de seigneur de guerre en pelombre",
    [272527]="Spallières de qualité de général en pelombre",
    [272414]="Fourrure du hurleur",
    [272528]="Cuirasse de qualité de seigneur de guerre en pelombre",
    [272524]="Brachiales de qualité de légionnaire en pelombre",
    [272525]="Mitaines de qualité de champion en pelombre",
    [272522]="Ceinturon de qualité de légionnaire en pelombre",
    [272529]="Garde-jambes de qualité de général en pelombre",
    [272523]="Bottines de qualité de centurion en pelombre",
    [18465]="Royal Seal of Eldre'Thalas",
    [2100]="Precisely Calibrated Boomstick",
    [278457]="Starsong Circlet",
    [22403]="Nacreous Shell Necklace",
    [227003]="Espauliers des Cinq tonnerres",
    [278270]="Decayer's Drape",
    [280057]="Robes of Dark Summons",
    [227001]="Manchettes des Cinq tonnerres",
    [227006]="Gantelets des Cinq tonnerres",
    [279489]="Starcaller Cord",
    [278301]="Phasewalkers",
    [18103]="Band of Rumination",
    [22326]="Amalgam's Band",
    [18471]="Royal Seal of Eldre'Thalas",
    [278209]="Bandalar's Grasp",
    [278658]="Crystalline Rampart",
    [23199]="Totem de l'orage",
    [226935]="Couronne du sorcier",
    [280454]="Manaflare Mantle",
    [280450]="Manaflare Robes",
    [280453]="Manaflare Pants",
    [273907]="Bottes de fuse-mana",
    [278304]="Prism of Duality",
    [270276]="Icône vilebranche purifiée",
    [22253]="Tome of the Lost",
    [280896]="Wildstalker's Breastplate",
    [278435]="Bands of the Abyss",
    [278256]="Belt of Endless Marches",
    [18371]="Mindtap Talisman",
    [278614]="Strataspike",
    [226773]="Capuche Cœur-Farouche",
    [22149]="Perles de mojo ogre",
    [226778]="Spallières Cœur-Farouche",
    [278307]="Starshaper Vestments",
    [226782]="Manchettes Cœur-Farouche",
    [226777]="Mains Cœur-Farouche",
    [226772]="Écharpe Cœur-Farouche",
    [226774]="Galoches Cœur-Farouche",
    [22339]="Rune Band of Wizardry",
    [12930]="Briarwood Reed",
    [17067]="Ancient Cornerstone Grimoire",
    [272430]="Idole grouillante",
    [15411]="Mark of Fordring",
    [226969]="Spallières d’Âmeforge",
    [226973]="Cuirasse d’Âmeforge",
    [226975]="Gantelets d’Âmeforge",
    [278424]="Girdle of the Drowned",
    [252606]="Jambières en écailles de scorpide immaculées",
    [278459]="Direclaw Greaves",
    [279512]="Ring of Feral Hunger",
    [278661]="Hexcalibur",
    [272435]="Libram de législation",
    [278933]="Riptide Pendant",
    [272637]="Épaulières de qualité en plaques cimentières",
    [13400]="Vambraces of the Sadist",
    [13162]="Reiver Claws",
    [279517]="Frost Giant Belt",
    [278611]="Legguards of Bitter Cold",
    [272477]="Bottes de qualité en plaques cimentières",
    [13098]="Painweaver Band",
    [278410]="Spaulders of the King's Hunt",
    [18368]="Gordok's Gloves",
    [16678]="Pantalon de bestiaire",
    [260217]="Eagle's Head Signet",
    [280074]="Scalding Flamehoof",
    [1490]="Guardian Talisman",
    [280205]="Cloak of Wild Majesty",
    [280451]="Manaflare Gloves",
    [278428]="Cincture of Possession",
    [278975]="Inverted Stopwatch",
    [19108]="Baguette du froid mordant",
    [226801]="Ventaille Cœur-Farouche",
    [226798]="Espauliers Cœur-Farouche",
    [226804]="Armure Cœur-Farouche",
    [226796]="Garde-poignets Cœur-Farouche",
    [226802]="Poignes Cœur-Farouche",
    [226797]="Sangle Cœur-Farouche",
    [226799]="Garde-jambes Cœur-Farouche",
    [278409]="Ashleaf Treads",
    [15855]="Anneau de protection",
    [272437]="Assistant de combat adaptatif",
    [19323]="La Force irrésistible",
    [23198]="Idol of Brutality",
    [10588]="Heaume-fusée gobelin",
    [280876]="Grimstitch Spaulders",
    [280879]="Grimstitch Chestpiece",
    [278948]="Destructive Bindings",
    [273929]="Gants sombrepoint",
    [280872]="Grimstitch Pants",
    [280878]="Grimstitch Boots",
    [278426]="Gloomrunner's Ring",
    [1404]="Charme des flots",
    [274445]="Insigne supérieur de l’Alliance",
    [278224]="Yjn'raathma, Sword of the Still Wind",
    [18392]="Distracting Dagger",
    [18691]="Dark Advisor's Pendant",
    [280923]="Mantle of Conviction",
    [10136]="Brassards de grand conseiller",
    [11662]="Ban'thok Sash",
    [10101]="Pantalon de conseiller",
    [10247]="Bottes de maître",
    [22335]="Lord Valthalak's Staff of Command",
    [13396]="Skul's Ghastly Touch",
    [278280]="Tempestwing Circlet",
    [272549]="Épaulières de qualité en tisse-gangrène",
    [278539]="Astral Veil",
    [272552]="Bottes de qualité en tisse-gangrène",
    [12545]="Eye of Orgrimmar",
    [291869]="Wild God's Blessing",
    [13937]="Headmaster's Charge",
    [19120]="Rune de capitaine de la garde",
    [278461]="Secare'alas, Edge of Shattering Skies",
    [12590]="Felstriker",
    [278260]="Wraithfang Knives",
    [226932]="Robe du sorcier",
    [226930]="Gantelets du sorcier",
    [226933]="Jambières du sorcier",
    [226931]="Sandales du sorcier",
    [278671]="Parallax",
    [227021]="Visage des Cinq tonnerres",
    [227019]="Spallières des Cinq tonnerres",
    [227017]="Poignets des Cinq tonnerres",
    [227018]="Ceinturon des Cinq tonnerres",
    [278669]="Blackmaw Chopper",
    [280963]="Spiritcaller Headdress",
    [278959]="Skyhowl Spaulder",
    [280958]="Spiritcaller Gloves",
    [227007]="Mules des Cinq tonnerres",
    [278454]="Astralthorn Dagger",
    [280893]="Wildstalker's Gauntlets",
    [278444]="Boots of Emerald Lightning",
    [278219]="Featherstorm Longbow",
    [278607]="Auroral Epaulets",
    [226776]="Gilet Cœur-Farouche",
    [226775]="Couvre-bras Cœur-Farouche",
    [226860]="Couronne d’héroïsme",
    [280903]="Shoulders of Glory",
    [12895]="Breastplate of the Chromatic Flight",
    [226865]="Garde-poignets d’héroïsme",
    [226861]="Gantelets d’héroïsme",
    [272403]="Sangle des vaillants",
    [226868]="Garde-jambes d’héroïsme",
    [280900]="Greaves of Glory",
    [278311]="Ring of Last Light",
    [17075]="Vis'kag the Bloodletter",
    [278220]="Stormwraith's Talon",
    [12653]="Riphook",
    [272736]="Espauliers de qualité en mailles",
    [272713]="Bottes de qualité en mailles",
    [13285]="The Blackrock Slicer",
    [226936]="Mantelet du sorcier",
    [226934]="Ceinture du sorcier",
    [19288]="Carte de Sombrelune : Dragon bleu",
    [276632]="Wit's Edge",
    [270275]="Médaillon vilebranche purifié",
    [18323]="Satyr's Bow",
    [272393]="Corde de magicien",
    [13170]="Skyshroud Leggings",
    [19812]="Rune of the Dawn",
    [18316]="Obsidian Bauble",
    [18681]="Burial Shawl",
    [272555]="Brassards de qualité de légionnaire en tisse-gangrène",
    [272630]="Garde-jambes de qualité en tisse-gangrène",
    [11122]="Carotte et bâton",
    [278226]="Wand of Forgotten Wails",
    [278271]="Seed of Unreason",
    [278499]="Kindred Bands",
    [13963]="Voone's Vice Grips",
    [14136]="Robe de la nuit hivernale",
    [278210]="Moonwake Bands",
    [14146]="Gants de maîtrise magique",
    [21563]="Anneau de Don Rodrigue",
    [280023]="Nanaya's Control Spire",
    [280910]="Greathelm of Glory",
    [226858]="Spallières d’héroïsme",
    [280902]="Breastplate of Glory",
    [12936]="Battleborn Armbraces",
    [278513]="Belt of Fallen Kingdoms",
    [226859]="Cuissards d’héroïsme",
    [226857]="Bottes de guerre d’héroïsme",
    [12548]="Magni's Will",
    [279259]="Lame en bois-de-fer",
    [273942]="Spallières cœur-de-démon",
    [13001]="Anneau de damoiselle",
    [19309]="Tome de force d'ombre",
    [273906]="Mantelet de fuse-mana",
    [13253]="Hands of Power",
    [16687]="Jambières de magistère",
    [18102]="Dragonrider Boots",
    [280877]="Grimstitch Mask",
    [280020]="Deep Jungle Rifle",
    [18686]="Bone Golem Shoulders",
    [22232]="Marksman's Girdle",
    [15058]="Epaulières tempétueuses",
    [21278]="Gants tempétueux",
    [15057]="Pantalon tempétueux",
    [275972]="Chevalière de férocité de traque",
    [280021]="Tooth of the Matriarch",
    [272738]="Heaume de qualité en plaques",
    [280073]="Burnished Pridescales",
    [272717]="Gantelets de qualité en plaques",
    [14554]="Cloudkeeper Legplates",
    [647]="Destiny",
    [250599]="Heaume infrangible",
    [226970]="Brassards d’Âmeforge",
    [278277]="Huntmaster's Gauntlets",
    [278308]="Moonsplitter Cord",
    [226974]="Bottes de guerre d’Âmeforge",
    [280206]="Abysswalker Greathammer",
    [23203]="Libram de ferveur",
    [280955]="Spiritcaller Armor",
    [278458]="Bracers of Natural Order",
    [227022]="Poings des Cinq tonnerres",
    [280954]="Spiritcaller Leggings",
    [14616]="Bloodmail Boots",
    [12587]="Eye of Rend",
    [12927]="Truestrike Shoulders",
    [270124]="Warpwood Bracers",
    [19049]="Batailleurs grumegueules",
    [12553]="Swiftwalker Boots",
    [278204]="Wildkeeper's Cord",
    [227002]="Coiffe des Cinq tonnerres",
    [278931]="Breastplate of the Drowned Moon",
    [227008]="Corde des Cinq tonnerres",
    [227005]="Kilt des Cinq tonnerres",
    [278274]="Summitrider Footpads",
    [2243]="Main d'Edward l'étrange",
    [22336]="Draconian Aegis of the Legion",
    [274241]="Espauliers de qualité de général en écailles",
    [226992]="Corselet d’Âmeforge",
    [274236]="Gants de qualité de champion en écailles",
    [278393]="Primeval Beast Girdle",
    [274240]="Cuissards de qualité de général en écailles",
    [274237]="Bottes de qualité de centurion en écailles",
    [278921]="Ring of Violet Diamonds",
    [280207]="Amalgamation Splitter",
    [278216]="Bulwark of Lost Seasons",
    [279247]="Libram inébranlable",
    [280904]="Helm of Glory",
    [278550]="Regent's Veil",
    [278537]="Great-Horn Gauntlets",
    [278616]="Winterhide Cinch",
    [13498]="Handcrafted Mastersmith Leggings",
    [278961]="Earthshaker Sabatons",
    [18466]="Royal Seal of Eldre'Thalas",
    [11684]="Ironfoe",
    [19321]="L'Objet inébranlable",
    [278475]="Gorget of Remorse",
    [280993]="Grovekeeper Mantle",
    [278514]="Shroud of Bygone Thrones",
    [278429]="Dreambound Husk",
    [12966]="Blackmist Armguards",
    [278464]="Gloves of Bitter Service",
    [280996]="Grovekeeper Sandals",
    [278945]="The Uncertain Circle",
    [22397]="Idol of Ferocity",
    [278297]="Thundercrest Pauldrons",
    [280899]="Gauntlets of Glory",
    [13142]="Brigam Girdle",
    [278555]="Deepscar Knucklebreaker",
    [226786]="Coiffure Cœur-Farouche",
    [18723]="Animated Chain Necklace",
    [226785]="Mantelet Cœur-Farouche",
    [10224]="Cape de la belladone",
    [226783]="Étreinte Cœur-Farouche",
    [13208]="Bleak Howler Armguards",
    [226784]="Gantelets Cœur-Farouche",
    [226780]="Corde Cœur-Farouche",
    [226787]="Pantalon Cœur-Farouche",
    [226781]="Sandales Cœur-Farouche",
    [13178]="Rosewine Circle",
    [22334]="Band of Mending",
    [272439]="Champ de sérénité",
    [13360]="Gift of the Elven Magi",
    [15805]="Penelope's Rose",
    [272429]="Idole de synthèse",
    [275736]="Corne de Ve’han",
    [272789]="Garde-épaules de qualité de maréchal en plaques",
    [278445]="Vambraces of Bound Spirit",
    [272788]="Jambières de qualité de maréchal en plaques",
    [272516]="Épaulettes de qualité de général en peau de dragon",
    [226795]="Tunique Cœur-Farouche",
    [278300]="Astral Bindings",
    [278248]="Leggings of Forgotten Duty",
    [272519]="Bottes de qualité de centurion en peau de dragon",
    [275975]="Chevalière de vigilance de traque",
    [226989]="Ventaille d’Âmeforge",
    [13091]="Médaillon du connétable Morris",
    [14552]="Stockade Pauldrons",
    [18495]="Redoubt Cloak",
    [226985]="Garde-poignets d’Âmeforge",
    [226990]="Garde-mains d’Âmeforge",
    [278240]="Rootbound Girdle",
    [226988]="Garde-jambes d’Âmeforge",
    [226991]="Solerets d’Âmeforge",
    [22331]="Band of the Steadfast Hero",
    [272409]="Anneau de vigilance",
    [18406]="Talisman de sang d'Onyxia",
    [272440]="Stabilisateur de poigne de défense",
    [1168]="Skullflame Shield",
    [252561]="Couronne vivante",
    [226979]="Épaulettes d’Âmeforge",
    [18510]="Peau du Fauve",
    [278956]="Doomseer Breastplate",
    [13969]="Loomguard Armbraces",
    [226982]="Poings d’Âmeforge",
    [278268]="Girdle of Living Granite",
    [226980]="Jambières d’Âmeforge",
    [278556]="Sayaadstep Sandals",
    [272407]="Bague de Lumière bénie",
    [16058]="Fordring's Seal",
    [11302]="Force d'Uther",
    [278551]="Matron's Call",
    [272436]="Libram d’économie",
    [280977]="Grovekeeper Cover",
    [280974]="Grovekeeper Chestguard",
    [280965]="Grovekeeper Handguards",
    [252477]="Sangle de soigneur en cuir",
    [11823]="Luminary Kilt",
    [252472]="Bottes de soigneur en cuir",
    [18470]="Royal Seal of Eldre'Thalas",
    [278668]="The Tangleclaw",
    [19312]="Lei du Donneur de vie",
    [278460]="Idol of the Wild Court",
    [16693]="Collerette de dévot",
    [22405]="Mantle of the Scarlet Crusade",
    [272413]="Drapé de récupération",
    [13346]="Robes of the Exalted",
    [16697]="Brassards de dévot",
    [16692]="Gants de dévot",
    [16696]="Ceinture de dévot",
    [16694]="Pantalon de dévot",
    [16691]="Sandales de dévot",
    [11832]="Burst of Knowledge",
    [18469]="Royal Seal of Eldre'Thalas",
    [13249]="Argent Crusader",
    [278940]="Circlet of Preserved Moments",
    [1443]="Jeweled Amulet of Cainwyn",
    [278481]="Final Bloom Spaulders",
    [940]="Robes of Insight",
    [278978]="Bracers of Unending Watch",
    [278438]="Soulwake Gauntlets",
    [278295]="Girdle of Soothing Winds",
    [18386]="Padre's Trousers",
    [278238]="Thornrot Treads",
    [249398]="Icône en bois flotté poli",
    [13102]="Grâce de Cassandre",
    [13960]="Heart of the Fiend",
    [16695]="Mantelet de dévot",
    [226949]="Brassards vertueux",
    [226950]="Mitaines vertueuses",
    [226948]="Ceinture vertueuse",
    [11841]="Senior Designer's Pantaloons",
    [22254]="Wand of Eternal Light",
    [12103]="Star of Mystaria",
    [278526]="Pauldrons of Zin-Azshari",
    [12632]="Gantelets tempêtes",
    [13101]="Bottes de course lupine",
    [20512]="Sanctified Orb",
    [2801]="Lame d'Hanna",
    [278498]="Astraea's Promise",
    [13964]="Witchblade",
    [14553]="Sash of Mercy",
    [226779]="Kilt Cœur-Farouche",
    [11819]="Second Wind",
    [249441]="Serres de la colère",
    [226947]="Couronne vertueuse",
    [280917]="Pauldrons of Conviction",
    [276072]="Soulwoven Drape",
    [226945]="Robe vertueuse",
    [278272]="Belt of Restorative Gales",
    [226946]="Jupe vertueuse",
    [226952]="Sandales vertueuses",
    [272677]="Chaperon de qualité en étoffe lunaire",
    [226951]="Mantelet vertueux",
    [273448]="Robe de qualité en étoffe lunaire",
    [19990]="Blessed Prayer Beads",
    [276404]="Masterwork Crimson Hammer",
    [22225]="Dragonskin Cowl",
    [15856]="Talisman de grande lumière",
    [14538]="Deadwalker Mantle",
    [19121]="Cape des bois profonds",
    [14626]="Necropile Robe",
    [18306]="Gloves of Shadowy Mist",
    [11118]="Pierre archaïque",
    [18321]="Energetic Rod",
    [7685]="Orbe du Prophète oublié",
    [13386]="Archivist Cape",
    [812]="Bâton des bois luminescent",
    [18727]="Crimson Felt Hat",
    [11624]="Kentic Amice",
    [11623]="Spritecaster Cape",
    [11924]="Robes of the Royal Crown",
    [13958]="Wyrmthalak's Shackles",
    [13525]="Darkbind Fingers",
    [20006]="Circle of Hope",
    [11922]="Blood-Etched Blade",
    [12462]="Embrace of the Wind Serpent",
    [13349]="Scepter of the Unholy",
    [13387]="Foresight Girdle",
    [14154]="Habit de vraie foi",
    [14615]="Bloodmail Gauntlets",
    [15061]="Epaulières vivantes",
    [17045]="Blood of the Martyr",
    [18717]="Hammer of the Grand Crusader",
    [20133]="Skyfury Gauntlets",
    [22315]="Hammer of Revitalization",
    [22400]="Libram of Truth",
    [226958]="Mains vertueuses",
    [226981]="Couronne d’Âmeforge",
    [227016]="Tunique des Cinq tonnerres",
    [249473]="Cœur dormant de la montagne",
    [250600]="Cuissards de martyr",
    [260212]="Mauvais chapeau",
    [272394]="Cordelière de pénitence",
    [272405]="Corde cintrée de rédemption",
    [272678]="Mantelet de qualité en étoffe lunaire",
    [273355]="Brodequins de qualité en mailles annelées",
    [273360]="Espauliers de qualité en mailles annelées",
    [273443]="Bottes de qualité en étoffe lunaire",
    [273924]="Jambières de conviction",
    [274247]="Épaulières de qualité lamellaires",
    [274256]="Gantelets de qualité lamellaires",
    [275969]="Chevalière de clairvoyance d’initiation",
    [278223]="Fang of the Forlorn",
    [278247]="Hood of Twisted Renewal",
    [278253]="Fallen Grove Sabatons",
    [278257]="Spiritbound Wristguards",
    [278296]="Aerieguard Breastplate",
    [278317]="Shroud of Vitality",
    [278392]="Grovemender's Cinch",
    [278408]="Chaps of Faded Reverie",
    [278417]="Helm of the Murkwatch",
    [278422]="Gloomhide Chestguard",
    [278430]="Rothide Handguards",
    [278442]="Sunken Spaulders",
    [278443]="Leggings of Ancient Council",
    [278448]="Lucid Slumber Leggings",
    [278453]="Whisperchain Amulet",
    [278505]="Shackles of Lost Sisters",
    [278508]="Last Seer's Handwraps",
    [278519]="Votive Ring",
    [278664]="Gallowsbough",
    [278913]="Umbrinoth's Heart",
    [278917]="Drape of the Black March",
    [278967]="Kilt of Eternal Devotion",
    [279246]="Torche de lumière",
    [279248]="Libram d’imprégnation",
    [279250]="Idole de rapidité",
    [279254]="Pantalon de Sylvancienne",
    [279262]="Bouclier sempervirent",
    [279487]="Shoulders of the First Priestess",
    [279494]="Vambraces of Echoing Stone",
    [280018]="Hammer of Thundering Hooves",
    [280213]="Darkened Apotheosis Signet",
    [280918]="Halo of Conviction",
    [280932]="Justice Treads",
    [280967]="Grovekeeper Boots",
    [4397]="Système d'occultation gnome",
    [6622]="Epée de zèle",
    [10248]="Brassards de maître",
    [10256]="Brassards d'aventurier",
    [10725]="Coq de combat gnome",
    [10771]="Echarpe de mage mortel",
    [11815]="Hand of Justice",
    [13282]="Ogreseer Tower Boots",
    [13314]="Alanna's Embrace",
    [13369]="Fire Striders",
    [13397]="Stoneskin Gargoyle Cape",
    [14331]="Cape éternelle",
    [15281]="Bâtonnet de l'étoile luminescente",
    [15861]="Swiftfoot Treads",
    [16675]="Bottes de bestiaire",
    [16681]="Manchettes de bestiaire",
    [16699]="Jambières de Brume-funeste",
    [16701]="Mantelet de Brume-funeste",
    [16702]="Ceinture de Brume-funeste",
    [16703]="Brassards de Brume-funeste",
    [17713]="Blackstone Ring",
    [17728]="Albino Crocscale Boots",
    [17774]="Mark of the Chosen",
    [18204]="Eskhandar's Pelt",
    [18317]="Tempest Talisman",
    [18393]="Warpwood Binding",
    [18472]="Royal Seal of Eldre'Thalas",
    [18491]="Lorespinner",
    [18507]="Boots of the Full Moon",
    [18524]="Leggings of Destruction",
    [18527]="Harmonious Gauntlets",
    [18720]="Shroud of the Nathrezim",
    [18721]="Barrage Girdle",
    [18725]="Peacemaker",
    [18734]="Pale Moon Cloak",
    [18735]="Maleki's Footwraps",
    [19047]="Sagesse des Grumegueules",
    [20717]="Gants de la fleur du désert",
    [21318]="Gants de gardien de la terre",
    [22274]="Grizzled Pelt",
    [22340]="Pendant of Celerity",
    [22748]="Jambières de sentinelle en anneaux",
    [226832]="Ceinture Sombremante",
    [226971]="Ceinture d’Âmeforge",
    [254067]="Crispins de perle-du-Néant",
    [254123]="Crispins en étoffe runique",
    [270117]="Shapeshifter's Helm",
    [272001]="Anneau d’or",
    [272404]="Ceinture de redresseur de torts",
    [272517]="Jambières de qualité de général en peau de dragon",
    [272553]="Gants de qualité en tisse-gangrène",
    [272611]="Brodequins de qualité soyeux",
    [272650]="Mantelet de qualité soyeux",
    [272716]="Bottes de qualité en plaques",
    [272771]="Bottes de qualité de chevalier-champion en mailles",
    [272777]="Spallières de qualité de maréchal en mailles",
    [272810]="Bottes de qualité en étoffe du Vide",
    [272817]="Amict de qualité en étoffe du Vide",
    [273327]="Garde-bras de qualité de chevalier-capitaine lumineux",
    [273328]="Ceinture de qualité de chevalier-capitaine lumineuse",
    [273329]="Gants de qualité de lieutenant-commandant lumineux",
    [273330]="Bottes de qualité de chevalier-champion lumineuses",
    [273331]="Pansière de qualité de grand maréchal lumineuse",
    [273332]="Ventaille de qualité de grand maréchal lumineuse",
    [273333]="Cuissards de qualité de maréchal lumineux",
    [273334]="Espauliers de qualité de maréchal lumineux",
    [273901]="Gantelets de traqueur sauvage",
    [273914]="Épaulettes de la justice",
    [273928]="Pantalon sombrepoint",
    [273946]="Épaulières de gloire",
    [274648]="The Desert Rose",
    [275971]="Chevalière de vigilance d’initiation",
    [276073]="Band of the Damned",
    [276396]="Ezra's Seal of Authenticity",
    [276741]="Defias Enforcer's Shoulderpads",
    [278203]="Moonwoven Leggings",
    [278213]="Stormroot Bindings",
    [278215]="Drape of the Black Thorn",
    [278217]="Wyr'raendor, the Rotcleaver",
    [278227]="Dreadmire Hatchet",
    [278228]="Halberd of Regret",
    [278237]="Mask of Festering Madness",
    [278278]="Libram of the Wild Sky",
    [278298]="Skywarden Pendant",
    [278302]="Crown of the Crescent Hunt",
    [278303]="Shattering Star Girdle",
    [278312]="Frozen Shoulderpads",
    [278316]="Froststride Sabatons",
    [278321]="Snowdrift Bindings",
    [278323]="Great Bear's Mark",
    [278389]="Wildweave Pants",
    [278390]="Godhunter Grips",
    [278407]="Gloves of Flourishing Grace",
    [278413]="Mirewoven Mitts",
    [278414]="Miststalker Leggings",
    [278419]="Old Gloomlurker Eye",
    [278420]="Robe of Unseen Whispers",
    [278433]="Loop of Lingering Echoes",
    [278474]="Legplates of Mourning",
    [278476]="Bark of the Scale",
    [278478]="Temerabor, Greatsword of Reckoning",
    [278480]="Foreststalker Treads",
    [278486]="Mortal King Legguards",
    [278488]="Thaloruun, Crown of the Wild King",
    [278541]="Vest of Unshackled Beasts",
    [278546]="Shockseed Amulet",
    [278553]="Prestor's Stride",
    [278660]="Twin Fang Mantle",
    [278930]="Stillwater Striders",
    [278932]="Undertow Legplates",
    [278934]="Dreadspun Legwraps",
    [278935]="Scarletfang Vest",
    [278938]="Venomclasp Gauntlets",
    [278941]="Songwood Grasps",
    [278965]="Lover's Guile",
    [278966]="Footpads of Secret Trysts",
    [278969]="Idol of Primal Attraction",
    [278976]="Footpads of Final Judgment",
    [278977]="Nightwarden Bindings",
    [278992]="Barrow Bastion",
    [279257]="Garde-mains endeuillés",
    [279273]="Carabine de précision hyper luxe Mod. XVII",
    [279499]="Paradox Band",
    [279518]="Nordrassil's Ward",
    [279833]="Courier's Clasp",
    [280066]="Trousers of the Ebon Giant",
    [280208]="Bracers of the Unmade King",
    [280573]="Right Tusk of Umbrinoth",
    [280875]="Grimstitch Gloves",
    [280883]="Demonheart Robes",
    [280886]="Demonheart Leggings",
    [280888]="Demonheart Gloves",
    [280889]="Demonheart Boots",
    [280928]="Justice Breastplate",
    [280937]="Justice Greathelm",
    [280938]="Justice Handguards",
    [280939]="Justice Sabatons",
    [280940]="Justice Legguards",
}
P.encounters={"Froidhurle","Ancien Griffe-nouée","Khalith la Tisseffroi","Puits du chagrin","Améthrax","Del’lynar Chantebois","Ravus et Darlissa","Sonya Sanctombre","Umbrinoth","Bandalar, gardien du sommet","Vieux Sombrerôdeur","Gharalis l’Abyssal","Kathris la Hantée","Ancien de la putréfaction","Bataillon perdu dans le temps","Sylvestris Chandelaube","Anara Noroît","Ancien Minderel","Pisteur Mortebrise","Conseil des Épines","Nythus le Ligerêve","Le roi sauvage","Onyxia"}
P.boards={
    {
        {0,1,1073.54,12,{280924,19426,226955,272411,280919,226953,226958,18405,22342,226959,12543,22433,272438,270276,228166,278667},{{1,927.8,100},{2,1014.7,99},{3,1033.1,100},{4,1073.7,99},{5,901.8,99},{6,739.1,99},{7,1005.9,100},{8,662.2,99},{9,1034.2,100}},60,{2544,8218,2488,1888,8492,7665,8492,0,8492,8737,0,0,0,0,7662,0}},
        {4,2,1069.82,9,{252605,18404,280897,278962,252483,278435,280893,272397,280895,280894,272408,19325,13965,278975,279910,278219},{{1,1004.5,99},{2,1119.5,100},{3,1129.7,99},{4,1446.0,100},{5,879.6,99},{6,841.8,99},{7,1214.3,100},{8,781.4,100},{9,1242.1,100}},60,{1508,904,2483,7667,1891,7656,8206,0,1508,1887,0,0,0,0,2646,8720}},
        {2,3,1069.10,2,{12640,278933,272789,278412,252484,12936,272793,272403,280901,280900,19325,272408,19289,22321,278478,19107},{{1,1231.8,100},{2,1131.3,100},{3,1270.4,100},{4,1670.2,100},{5,1075.0,100},{6,857.3,100},{7,1177.7,100},{8,765.9,100},{9,1199.1,100}},60,{2543,856,0,7667,1891,1885,8206,0,2543,1887,0,0,0,0,1900,0}},
        {1,4,1065.86,1,{280887,278495,19050,272411,14153,18497,226911,18405,273940,11822,278395,272406,18467,272438,22383,19315,13938},{{1,1019.7,100},{2,983.7,100},{3,912.5,100},{4,1459.1,99},{5,1012.9,100},{6,794.9,100},{7,854.2,100},{8,605.5,98},{9,976.2,100}},60,{2544,8218,2483,1888,8492,7665,8492,0,2544,8737,0,0,0,0,8217,0,0}},
        {8,5,1063.35,3,{226792,19491,226790,278412,252484,278948,280209,272396,15065,278480,19325,272408,13965,280065,278614,278969},{{1,1070.8,99},{2,1078.0,99},{3,1043.0,99},{4,2000.5,100},{5,1001.8,99},{6,864.3,99},{7,1096.7,99},{8,676.8,97},{9,1060.0,98}},60,{1508,904,0,7667,928,7656,2563,0,1508,1887,0,0,0,0,1896,0}},
        {11,6,1062.36,17,{280877,15411,226826,278962,280879,226830,280875,226832,226827,280878,272408,19325,22321,18465,278218,12590,2100},{{1,1241.3,99},{2,1309.7,99},{3,1187.7,99},{4,1806.7,99},{5,1278.8,100},{6,959.3,99},{7,1066.3,99},{8,754.5,95},{9,1275.7,100}},60,{1508,904,2486,7667,1891,7656,8206,0,1508,1887,0,0,0,0,1900,2564,664}},
        {5,7,1058.87,1,{226829,22150,226826,13340,252483,226830,15063,272395,15062,226831,272408,19325,22321,19289,278461,12590,12651},{{1,1112.6,99},{2,1127.6,99},{3,1115.8,100},{4,1616.1,97},{5,1025.6,99},{6,837.4,99},{7,1119.3,100},{8,766.8,97},{9,1053.3,94}},60,{2543,904,2486,7667,1891,7656,8206,0,2543,8737,0,0,0,0,1900,1900,0}},
        {3,10,1056.42,1,{226829,279498,226826,278962,226825,226830,226828,272395,15062,226831,19325,272408,19289,280573,278218,18202,12651},{{1,1035.6,100},{2,961.8,99},{3,816.0,98},{4,1748.4,99},{5,884.7,99},{6,800.7,99},{7,1046.7,100},{8,793.8,99},{9,1138.6,100}},60,{1508,904,0,7667,928,7656,8206,0,2543,8737,0,0,0,0,1900,1900,0}},
        {6,12,1055.84,18,{22267,278495,10142,272411,278541,10213,18407,18405,22342,10137,22433,278981,272438,270225,278229,13938},{{1,976.7,99},{2,1035.5,99},{3,1061.2,100},{4,1143.4,99},{5,999.2,99},{6,857.6,99},{7,933.7,99},{8,683.3,99},{9,987.7,97}},60,{2544,8218,2486,0,8492,7665,8492,0,2544,8492,0,0,0,0,7662,0}},
        {7,15,1054.47,4,{227021,22403,227019,272411,227024,227017,227006,227018,252486,280953,272406,19325,19289,22321,278669,272432},{{1,1100.9,99},{2,1443.8,99},{3,965.8,99},{4,1455.4,99},{5,1064.3,99},{6,873.4,100},{7,935.4,99},{8,714.7,99},{9,1331.3,98}},60,{2543,856,2486,7667,1891,7665,931,0,2543,8737,0,0,0,0,7662,0}},
        {14,17,1053.96,3,{252605,18404,278660,278962,252483,226885,15063,272397,15062,278480,278433,19325,13965,4397,6622,18392,12651},{{1,1073.4,99},{2,993.9,99},{3,1033.9,99},{4,1204.4,99},{5,943.6,99},{6,797.7,99},{7,1059.4,99},{8,670.3,99},{9,1131.7,100}},60,{2543,904,0,7667,1891,7656,931,0,2543,1887,0,0,0,0,1900,2564,8720}},
        {10,22,1050.04,3,{280455,278495,278441,272411,14152,226929,278971,18405,278520,280452,278395,272406,291869,270225,944,22408},{{1,963.4,99},{2,860.2,99},{3,911.7,99},{4,1104.3,99},{5,1008.9,100},{6,682.9,99},{7,768.7,99},{8,642.6,99},{9,1160.5,100}},60,{2544,8218,2486,1888,8492,7665,8492,0,2544,8492,0,0,0,0,7662,0}},
        {13,26,1048.46,6,{280455,22403,280454,278539,14152,280208,280451,18405,278389,280452,278395,279499,278419,291869,278229,13938},{{1,1009.9,99},{2,901.1,98},{3,993.5,100},{4,1220.6,99},{5,982.8,99},{6,762.5,99},{7,850.8,99},{8,688.2,100},{9,1165.7,99}},60,{2544,8218,2483,1888,1893,7665,7647,0,2544,8737,0,0,0,0,7662,0}},
        {9,28,1048.03,3,{252605,15411,280897,278215,252483,278977,15063,272397,15062,280894,278945,19325,22321,13965,278669,278957},{{1,954.9,99},{2,1077.1,100},{3,1157.9,100},{4,1245.2,99},{5,1002.3,100},{6,801.5,99},{7,985.0,99},{8,622.4,98},{9,918.8,83}},60,{2543,904,0,7667,928,7656,8206,0,2543,1887,0,0,0,0,2646,8720}},
        {12,30,1047.23,2,{280963,22403,278959,272411,278307,227001,280958,279489,252486,227007,272406,22339,272438,18471,278454,278658,23199},{{1,860.8,99},{2,888.3,99},{3,1122.2,100},{4,1168.8,97},{5,822.5,99},{6,629.1,100},{7,1010.4,100},{8,606.6,99},{9,1197.9,97}},60,{2544,8218,0,1888,8492,7665,8213,0,8492,8737,0,0,0,0,8217,7664,0}},
        {17,52,1040.42,4,{12640,278933,280903,272414,252484,12936,280899,278965,280901,278919,19325,272408,19289,22321,278227,278220,19107},{{1,1035.7,99},{2,1174.0,99},{3,1257.0,100},{4,1705.5,100},{5,878.9,99},{6,633.1,98},{7,1021.4,99},{8,714.5,99},{9,1132.3,100}},60,{2543,856,0,7667,1891,1885,8207,0,2543,8737,0,0,0,0,1900,1900,0}},
        {15,55,1039.56,4,{226773,22149,226778,272411,278307,226782,226777,226772,252486,17728,272406,22339,11122,274648,278209,17067,272430},{{1,826.0,99},{2,745.8,99},{3,906.3,99},{4,1033.1,98},{5,864.6,99},{6,625.3,99},{7,839.9,99},{8,629.2,100},{9,918.3,89}},60,{2544,8218,0,0,8492,7665,7647,0,8492,464,0,0,0,0,2504,7661,0}},
        {16,71,1037.05,7,{12640,15411,226969,272411,226973,278322,226975,278424,252606,278459,19325,279512,22321,13965,278661,272435},{{1,923.4,99},{2,1143.3,100},{3,1009.2,99},{4,979.1,96},{5,794.2,98},{6,598.7,98},{7,772.1,99},{8,676.2,99},{9,1232.1,100}},60,{2543,856,2483,7667,928,7665,931,0,2543,1887,0,0,0,0,1900,0}},
        {18,0,999.80,0,{280455,22403,280454,272411,14152,226929,226930,18405,278934,226931,272406,22339,272438,278304,228166,22408},{{1,606.9,97},{2,588.4,95},{3,649.1,98},{4,926.3,99},{5,651.8,99},{6,423.6,94},{7,476.3,96},{8,458.2,87},{9,751.3,71}},60,{2544,8218,2488,1888,8492,7665,8492,0,8492,8492,0,0,0,0,7662,0}},
        {19,0,926.33,0,{280887,22403,278441,272411,14153,18497,14146,18405,280886,13369,22339,12545,22268,272438,22335,13938},{{1,945.2,100},{2,678.6,99},{3,847.2,100},{4,1247.0,97},{5,886.9,100},{6,753.7,100},{7,759.7,98},{8,625.6,98}},60,{2544,8218,0,0,8492,7665,8492,0,8492,8492,0,0,0,0,7662,0}},
    },
    {
        {14,1,1549.31,1,{280898,22340,278410,13340,280896,16681,273901,278951,16678,16675,272408,19325,260205,22321,278614,278957},{{10,1302.1,99},{11,1405.1,100},{12,902.3,100},{13,1171.1,100},{14,1134.0,100},{15,824.9,99},{16,1178.4,100},{17,1256.4,100},{18,1238.9,100},{19,1027.9,99},{20,1432.2,99},{21,1237.3,99},{22,1213.0,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,2646,8720}},
        {0,2,1545.88,12,{280924,19426,226955,272411,280919,226953,226958,18405,22342,226959,12543,22433,272438,270276,228166,278667},{{10,1217.4,100},{11,1032.7,99},{12,816.3,99},{13,876.5,99},{14,980.6,99},{15,809.2,99},{16,1004.9,100},{17,844.3,99},{18,869.0,99},{19,913.0,99},{20,1218.6,100},{21,1005.5,100},{22,955.4,100}},60,{2544,8218,2488,1888,8492,7665,8492,0,8492,8737,0,0,0,0,7662,0}},
        {2,3,1545.49,1,{12640,278933,272789,278412,252484,12936,272793,272403,280901,280900,19325,272408,19289,22321,278478,19107},{{10,1710.9,100},{11,1474.9,100},{12,902.4,100},{13,1140.9,99},{14,1206.2,100},{15,1003.8,100},{16,1400.7,100},{17,1371.4,100},{18,941.3,100},{19,990.1,100},{20,1168.5,100},{21,1425.7,100},{22,1215.0,100}},60,{2543,856,0,7667,1891,1885,8206,0,2543,1887,0,0,0,0,1900,0}},
        {8,4,1544.84,20,{278237,19491,226798,13397,226804,278948,278390,226797,226799,278409,275975,276396,13965,22321,278228,23198},{{10,1152.1,99},{11,1111.5,99},{12,1039.7,100},{13,1117.5,100},{14,1178.5,99},{15,842.4,99},{16,1050.1,99},{17,1225.5,99},{18,844.3,99},{19,1049.3,100},{20,980.0,99},{21,1362.2,100},{22,1195.2,99}},60,{0,904,0,884,908,7656,2563,0,8490,8490,0,0,0,0,8721,0}},
        {9,6,1541.08,5,{280898,18404,278410,13340,252483,226885,18368,272397,16678,280894,260217,272408,280065,13965,279910,278666},{{10,1318.8,100},{11,966.2,99},{12,836.7,99},{13,976.0,99},{14,1164.3,99},{15,973.1,100},{16,1032.0,100},{17,1111.7,100},{18,1052.1,99},{19,994.0,100},{20,1158.4,100},{21,1187.2,100},{22,1160.7,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,2646,8720}},
        {18,10,1538.34,1,{280455,22403,280454,280205,14152,226929,280451,18405,280453,273907,272406,22339,272438,278975,944,19108},{{10,1176.1,99},{11,929.4,100},{12,645.9,99},{13,814.3,100},{14,813.2,99},{15,666.6,99},{16,751.9,100},{17,825.6,100},{18,734.5,99},{19,694.6,99},{20,2453.2,99},{21,809.7,99},{22,794.1,100}},60,{2544,8218,0,1888,8492,7665,931,0,2544,8492,0,0,0,0,7662,0}},
        {10,11,1537.88,3,{280455,278495,278441,272411,14152,226929,278971,18405,278520,280452,278395,272406,291869,270225,944,22408},{{10,1175.2,100},{11,934.0,99},{12,904.2,100},{13,972.3,100},{14,1033.1,99},{15,860.3,99},{16,969.1,99},{17,1090.4,100},{18,919.0,100},{19,1010.9,100},{20,1806.4,100},{21,1082.8,99},{22,1036.8,100}},60,{2544,8218,2486,1888,8492,7665,8492,0,2544,8492,0,0,0,0,7662,0}},
        {4,13,1536.29,8,{278302,278298,280897,13340,252483,278435,279257,278951,278553,280894,260217,272408,13965,22321,279910,279273},{{10,1224.6,99},{11,1048.1,99},{12,869.1,99},{13,1025.5,99},{14,1008.5,99},{15,849.4,99},{16,1099.9,99},{17,1277.1,99},{18,999.7,99},{19,1012.3,99},{20,1286.0,99},{21,1142.0,99},{22,1235.0,100}},60,{1508,904,2486,7667,1891,7656,8206,0,1508,1887,0,0,0,0,2646,8720}},
        {5,16,1535.24,4,{278488,18404,280876,272414,280879,226830,273929,272395,280872,280878,278945,278426,19289,22321,278461,12590,280020},{{10,1210.0,99},{11,1149.8,99},{12,1011.6,99},{13,1031.0,99},{14,1193.7,99},{15,823.9,95},{16,1203.1,100},{17,1120.1,99},{18,923.8,99},{19,1104.7,99},{20,1096.3,100},{21,1293.8,99},{22,1196.8,99}},60,{1508,904,2486,7667,1891,7656,8206,0,1508,8737,0,0,0,0,1900,1900,0}},
        {11,18,1534.13,23,{280877,18205,280876,278215,252483,278977,280875,272395,273928,280878,19325,272408,18465,19289,6622,871,278666},{{10,1220.1,99},{11,1172.9,99},{12,991.6,99},{13,1148.6,99},{14,1315.7,99},{15,910.0,98},{16,1251.0,99},{17,1416.2,100},{18,996.5,99},{19,1189.2,99},{20,1122.6,99},{21,1440.4,99},{22,1307.0,99}},60,{1508,904,0,7667,1891,7656,8206,0,1508,1887,0,0,0,0,1900,1900,0}},
        {13,26,1530.91,5,{226935,278495,226936,272411,14152,226929,226930,18405,226933,226931,278981,272406,270276,22268,228166,13938},{{10,1431.1,99},{11,1181.3,99},{12,944.3,99},{13,1073.7,99},{14,1208.2,100},{15,955.0,99},{16,1004.0,99},{17,996.7,99},{18,948.7,100},{19,993.6,99},{20,1448.6,96},{21,1214.1,99},{22,978.5,100}},60,{2544,8218,0,1888,1893,7665,8492,0,2544,8737,0,0,0,0,7662,0}},
        {7,28,1530.67,2,{252605,18404,280956,272411,280955,278213,280952,227008,280954,280953,19325,272406,10725,19289,278217,272432},{{10,1431.5,99},{11,1344.7,99},{12,992.5,99},{13,1058.8,99},{14,1059.2,99},{15,1025.5,100},{16,1133.3,100},{17,1011.4,99},{18,990.9,99},{19,937.0,99},{20,1797.4,99},{21,1462.3,99},{22,1118.8,99}},60,{2543,856,0,849,1891,0,0,0,2543,8737,0,0,0,0,7662,0}},
        {6,45,1526.13,4,{22267,19426,19050,272411,14153,254067,18407,18405,22342,278976,22433,272406,270225,272438,278229,13938},{{10,1308.1,99},{11,1137.5,99},{12,860.7,99},{13,990.2,99},{14,1127.1,99},{15,906.2,99},{16,1041.2,99},{17,935.2,99},{18,943.7,99},{19,1039.6,99},{20,1659.3,99},{21,1090.7,99},{22,914.9,99}},60,{2544,8218,2486,1888,8492,7665,8492,0,2544,8737,0,0,0,0,7662,0}},
        {3,50,1525.71,2,{226829,18404,226826,272414,278935,278977,15063,226832,15062,226831,19325,272408,22321,19289,278218,278461,12651},{{10,1174.0,99},{11,981.5,99},{12,960.4,100},{13,840.0,99},{14,985.0,99},{15,890.7,99},{16,1185.8,100},{17,1190.8,99},{18,1035.0,100},{19,971.1,99},{20,1151.9,99},{21,1092.5,95},{22,1147.2,99}},60,{1508,0,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,1900,2564,0}},
        {12,54,1524.85,4,{22267,22403,278959,278270,278307,278213,278941,18721,278414,278966,12543,22433,18471,272438,278209,278658,23199},{{10,1346.3,99},{11,1116.2,99},{12,813.5,99},{13,901.9,99},{14,991.3,99},{15,776.9,99},{16,1020.9,99},{17,819.3,99},{18,941.8,99},{19,804.4,99},{20,1618.2,99},{21,1156.7,100},{22,887.2,99}},60,{2543,8218,0,0,8492,7665,931,0,2543,8492,0,0,0,0,8217,7664,0}},
        {17,78,1520.73,3,{12640,15411,280903,278412,252484,12936,15063,272403,15062,280900,19325,17713,13965,22321,278218,278220,19107},{{10,1389.6,99},{11,1434.0,99},{12,809.7,99},{13,1237.6,99},{14,1304.3,100},{15,967.5,99},{16,1306.9,99},{17,1173.9,99},{18,969.0,99},{19,991.3,99},{20,1358.1,99},{21,1279.4,99},{22,1105.1,99}},60,{2543,856,0,7667,1891,1885,8207,0,2543,1887,0,0,0,0,1900,1900,0}},
        {15,84,1520.12,1,{226773,19426,226778,272411,226776,226775,226777,226772,252486,226774,22339,12543,12930,13968,22335,272430},{{10,1117.8,99},{11,1047.3,99},{12,833.7,99},{13,872.1,99},{14,1053.4,100},{15,768.7,100},{16,869.4,99},{17,826.7,99},{18,707.5,97},{19,847.6,99},{20,1916.8,98},{21,969.5,100},{22,791.2,97}},60,{2544,8218,0,0,8489,7665,931,0,2544,8489,0,0,0,0,7662,0}},
        {1,89,1519.53,1,{22267,22403,16701,272411,13314,16703,272553,16702,16699,278976,272001,22433,10455,272438,278229,22408},{{10,1238.0,99},{11,918.4,99},{12,807.0,99},{13,889.8,98},{14,1199.6,100},{15,736.1,99},{16,879.3,99},{17,873.0,100},{18,802.0,99},{19,881.1,99},{20,1337.3,97},{21,1071.4,100},{22,880.4,100}},60,{2544,8218,0,2463,8489,66,8490,0,8489,8737,0,0,0,0,7662,0}},
        {16,0,1514.67,0,{12640,278475,226969,272411,226973,226970,226975,226971,278932,226974,272406,278921,272437,22321,278217,272435},{{10,1097.3,98},{11,1151.3,99},{12,971.7,99},{13,924.8,99},{14,1010.5,99},{15,995.5,100},{16,1056.8,99},{17,939.9,99},{18,840.5,99},{19,950.9,99},{20,1197.2,96},{21,1127.4,99},{22,1009.6,99}},60,{2543,0,0,0,1891,1885,8207,0,2543,1887,0,0,0,0,1900,0}},
        {19,0,1502.83,0,{280887,22403,19050,272411,14153,254123,226911,18405,278934,280889,278981,22339,18467,272438,280023,13938},{{10,1053.0,89},{11,925.7,99},{12,764.9,99},{13,829.0,99},{14,914.3,98},{15,788.3,100},{16,785.8,95},{17,843.3,99},{18,786.7,99},{19,900.6,100},{20,1359.3,93},{21,1052.5,100},{22,975.7,100}},60,{2544,8218,0,903,8492,7665,931,0,8492,8492,0,0,0,0,7662,0}},
    },
    {
        {18,1,120.00,1,{226935,278546,278312,272411,14152,226929,14146,18405,278520,226931,22433,19325,13968,22268,944,19108},{{23,1193.1,100}},60,{2543,8218,0,1888,1893,7665,931,0,2543,8492,0,0,0,0,7662,0}},
        {14,2,120.00,2,{252605,278271,272777,13340,252483,226885,280893,278308,22748,272771,19325,272408,277844,274445,279910,19107},{{23,1140.7,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,2646,8720}},
        {11,3,120.00,24,{226829,15411,226826,13340,252483,226830,15063,272395,15062,226831,272408,19325,22321,19289,278555,278218,278260},{{23,1014.1,100}},60,{2543,904,0,7667,1891,7656,8206,0,2543,8737,0,0,0,0,1900,1900,0}},
        {19,4,120.00,1,{280887,22403,19050,272411,280883,18497,226911,272393,278389,11822,22339,272406,18467,272438,22383,18316,13938},{{23,1082.2,100}},60,{2544,8218,0,0,8492,7665,8492,0,0,8492,0,0,0,0,8217,7661,0}},
        {1,5,120.00,2,{22267,19426,18681,272411,14153,272555,280888,18405,272630,272552,22433,272406,272438,270225,228166,22408},{{23,1182.2,100}},60,{2544,8218,0,2463,8492,7665,8492,0,2544,8737,0,0,0,0,7662,0}},
        {10,6,120.00,1,{226935,22403,280454,272411,14152,226929,226930,226934,226933,226931,22339,272406,272438,11122,276632,22253,278226},{{23,1245.8,100}},60,{2544,8218,0,2463,913,7665,931,0,8492,8737,0,0,0,0,8217,7661,0}},
        {4,7,120.00,5,{252605,18404,280897,13340,252483,13211,13963,18393,18524,278930,260217,272408,22321,13965,278669,278666},{{23,1068.9,100}},60,{1508,904,2486,7667,928,7656,8206,0,1508,1887,0,0,0,0,2646,8720}},
        {0,8,120.00,6,{22267,278546,272817,272411,14136,10248,278413,18405,22342,272810,278395,21563,270276,272438,13937,13396},{{23,970.6,100}},60,{2544,8218,2486,1888,8492,7665,8492,0,2544,8737,0,0,0,0,7662,0}},
        {17,9,120.00,9,{12640,18404,273946,278412,280902,278322,280899,278303,280901,226857,12548,19325,22321,19287,17075,279259,19107},{{23,1076.5,100}},60,{2543,856,2484,7667,1891,1885,8207,0,2543,8737,0,0,0,0,1900,1900,0}},
        {6,10,120.00,4,{22267,22403,18681,272411,14153,18497,18407,11662,22342,11822,22433,12545,18467,272438,13937,13938},{{23,1056.8,100}},60,{2544,8218,0,1888,8492,7665,8489,0,2544,8737,0,0,0,0,7662,0}},
        {13,11,120.00,1,{280455,22403,273906,272411,280450,226929,280451,272393,16687,18102,272406,12543,272438,22268,22383,18316,13938},{{23,1891.0,100}},60,{2544,8218,0,903,1893,7665,8492,0,8489,8492,0,0,0,0,8217,7661,0}},
        {3,12,120.00,7,{280877,15411,226826,272414,252483,226830,226828,272395,280872,226831,19325,278945,19289,22321,12940,12939,280020},{{23,901.8,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,1900,1900,0}},
        {9,13,120.00,1,{252605,15411,280897,278215,252483,278977,15063,272397,15062,280894,278945,19325,22321,13965,278669,278957},{{23,1176.4,100}},60,{2543,904,0,7667,928,7656,8206,0,2543,1887,0,0,0,0,2646,8720}},
        {5,14,120.00,8,{226829,15411,280876,272414,280879,226830,226828,272395,280872,226831,275972,19325,19289,18537,12590,280021,280020},{{23,939.3,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,1900,1900,0}},
        {2,15,120.00,4,{12640,18404,272741,18204,252484,12936,226861,278303,278486,272716,278311,19325,22321,11815,647,278260},{{23,1032.9,100}},60,{1506,856,0,7667,1891,1885,8207,0,1506,8737,0,0,0,0,1900,0}},
        {16,16,120.00,12,{250599,15411,226969,272411,226973,226970,278277,278308,252606,226974,19325,279512,272437,22321,280206,23203},{{23,1026.2,100}},60,{2543,8218,0,849,928,7665,8207,0,2543,8489,0,0,0,0,1900,0}},
        {7,17,120.00,2,{280957,22150,280956,272411,280955,278458,227022,227018,280954,14616,272406,272408,22321,260205,13285,272432},{{23,1197.6,100}},60,{2543,856,0,7667,1891,7665,931,0,2543,8737,0,0,0,0,1900,0}},
        {8,18,120.00,1,{270117,278933,276741,18734,22274,10256,15063,278616,15062,15861,17713,275971,13965,19120,18725,23198},{{23,1095.8,100}},60,{0,0,0,0,8491,0,8491,0,8491,0,0,0,0,0,0,0}},
        {15,19,120.00,3,{226773,22403,226778,278270,226776,226775,226777,278204,252486,226774,272406,12545,13968,272438,280023,272430},{{23,1362.7,100}},60,{2544,8218,0,0,8492,7665,931,0,2544,8737,0,0,0,0,8217,0}},
        {12,20,120.00,6,{227002,22403,227003,278270,278931,227001,227006,227008,227005,278274,22433,272406,22268,18471,2243,22336,23199},{{23,1001.6,100}},60,{2544,8218,0,0,8492,7665,8489,0,2544,8737,0,0,0,0,8217,1886,0}},
    },
    {
        {20,1,1068.01,44,{250599,22403,274241,272411,226992,278458,274236,278393,274240,274237,278921,19325,19287,10455,280207,278216,279247},{{1,712.3,100},{2,1111.6,99},{3,814.9,100},{4,876.1,99},{5,638.4,100},{6,424.1,100},{7,998.8,100},{8,409.9,100},{9,902,100}},60,{1507,8218,2483,2463,1892,7665,7646,0,8719,8719,0,0,0,0,1900,1704,0}},
        {21,2,1056.86,38,{280904,18404,280903,278550,280902,12936,278537,278616,13498,278961,12548,19325,272437,18466,11684,19321,18323},{{1,812.4,100},{2,1053.2,100},{3,789.4,100},{4,974.2,99},{5,617,99},{6,429.7,99},{7,567.7,100},{8,425.6,99},{9,647.9,100}},60,{1506,856,2483,7667,1891,1885,2563,0,1506,8737,0,0,0,0,1900,1704,0}},
        {22,7,1034.93,18,{226792,278475,280993,278514,278429,12966,278464,272396,15065,280996,278945,19325,13965,270275,278477,22397},{{1,754.1,99},{2,806.3,99},{3,773,100},{4,827.9,99},{5,682.5,99},{6,427.8,99},{7,780.4,99},{8,385.1,97},{9,742,96}},60,{1508,0,2486,7667,928,0,927,0,8491,904,0,0,0,0,0,0}},
    },
    {
        {20,1,1549.06,41,{250599,22403,274241,272411,226992,278458,274236,278393,274240,274237,278921,19325,19287,10455,280207,278216,279247},{{10,864.3,99},{11,843,99},{12,632.5,100},{13,705.1,100},{14,649,100},{15,638.2,100},{16,694.9,100},{17,687.7,100},{18,619.3,100},{19,644.3,100},{20,1272.2,99},{21,633.3,100},{22,666.2,100}},60,{1507,8218,2483,2463,1892,7665,7646,0,8719,8719,0,0,0,0,1900,1704,0}},
        {21,2,1527.99,46,{280904,18404,278297,278550,12895,12936,280899,13142,13498,278961,272408,19325,18466,272437,278555,278216,18323},{{10,964.9,100},{11,828.1,99},{12,588.7,99},{13,479.7,99},{14,548.1,99},{15,552.3,99},{16,800.2,100},{17,592.4,99},{18,528.9,99},{19,627.3,99},{20,851.1,99},{21,700.6,100},{22,540.1,99}},60,{2543,856,2486,7667,1892,1885,8719,0,1503,8719,0,0,0,0,1900,1704,0}},
        {22,5,1510.62,13,{226786,18723,226785,10224,226783,13208,226784,226780,226787,226781,13178,22334,272439,13209,13360,15805,272429},{{10,917.6,99},{11,827.4,99},{12,605.9,99},{13,633.7,99},{14,737.3,100},{15,602.4,99},{16,827.5,99},{17,823.8,99},{18,638.9,100},{19,739.1,99},{20,995.4,99},{21,672.7,96},{22,738.4,99}},60,{0,0,0,0,8490,0,8490,0,8490,8737,0,0,0,0,8216,0,0}},
    },
    {
        {21,1,120.00,46,{280904,18404,280903,278550,280902,278322,278537,278616,13498,278961,272408,19325,272437,18466,11684,19321,18323},{{23,649.6,100}},60,{1506,856,2483,7667,1891,1885,2563,0,1506,8737,0,0,0,0,1900,1704,0}},
        {22,2,120.00,52,{226792,19491,272516,278514,226795,278300,278464,278616,272517,272519,19325,275975,272437,274444,278477,23198},{{23,649.1,100}},60,{2543,856,2488,7667,1891,1885,8207,0,8719,8737,0,0,0,0,1896,0}},
        {20,3,120.00,2,{280937,278323,278526,272411,280928,226985,280938,272404,280940,280939,279518,275975,278476,272437,22383,278992,278278},{{23,1129.5,100}},60,{1507,8218,2488,7667,1891,1886,8719,0,8719,8719,0,0,0,0,2504,1704,0}},
    },
    {
        {25,1,1051.00,48,{18727,279833,18720,14331,11924,226949,21318,10771,280066,18735,276073,12543,17774,272439,280023,13938},{{1,1266.1,100},{2,898.4,99},{3,1006.7,99},{4,1476.8,99},{5,937.2,99},{6,1031.7,100},{7,1095.5,99},{8,860.4,99},{9,916.9,94}},60,{0,0,0,0,0,2566,0,0,0,8737,0,0,0,0,0,0}},
        {24,5,1025.39,26,{252561,1443,226785,18510,12462,226782,226784,14553,279254,226781,272407,22334,19288,272439,13360,15805,279250},{{1,1184.2,99},{2,1143.9,100},{3,962.8,99},{4,1516.6,99},{5,900.5,99},{6,610.5,90},{7,932.1,97},{8,875.7,99},{9,1265.0,100}},60,{1510,8219,2486,1888,1891,2566,8492,0,1510,8737,0,0,0,0,8216,7661,0}},
        {23,8,1020.14,11,{273332,1443,273334,278917,273331,273327,273329,273328,273333,273330,280213,22334,18371,274445,22315,279262,279248},{{1,723.7,98},{2,758.7,99},{3,753.1,99},{4,1022.4,90},{5,734.6,99},{6,576.8,97},{7,974.7,99},{8,783.0,100},{9,948.4,100}},60,{1503,8219,2488,1888,1892,1886,8719,0,8719,8719,0,0,0,0,8217,7664,0}},
        {27,11,1007.97,1,{278940,18723,279487,18510,226945,226949,278407,278272,226946,226952,272407,16058,272439,11832,13360,19312,279246},{{1,955.1,100},{2,763.4,99},{3,741.2,99},{4,948.0,89},{5,801.4,99},{6,548.7,91},{7,739.5,96},{8,603.1,93},{9,757.6,100}},60,{2544,8219,2486,903,913,2566,931,0,2544,8737,0,0,0,0,8216,7661,0}},
        {26,26,987.64,14,{252561,18317,278442,18510,278420,13969,18527,19047,11841,18507,16058,272407,272439,19288,18491,15805,249398},{{1,584.7,95},{2,794.3,99},{3,471.3,87},{4,1184.0,98},{5,623.9,99},{6,469.8,90},{7,898.2,99},{8,626.7,95},{9,876.8,99}},60,{2544,8219,0,1888,1893,2566,8489,0,8489,8737,0,0,0,0,8216,7661,0}},
    },
    {
        {25,1,1539.72,24,{280918,18723,272678,18510,14154,226949,226950,226948,278203,273443,272407,278519,18469,272439,278223,15805,22408},{{10,1548.6,100},{11,1414.3,100},{12,1316.1,99},{13,1117.5,100},{14,784.5,99},{15,983.7,99},{16,1053.5,100},{17,1113.1,100},{18,952.1,99},{19,1255.8,100},{20,1086.6,100},{21,1415.9,100},{22,1413.3,100}},60,{2544,8219,0,0,8492,2566,8492,0,0,8737,0,0,0,0,2505,7661,0}},
        {26,3,1528.51,27,{252561,18723,278263,18510,278420,278321,278438,14553,278970,13282,22334,16058,272439,270225,278551,19312,249398},{{10,985.6,99},{11,1071.4,99},{12,695.8,99},{13,842.6,99},{14,890.2,99},{15,581.5,97},{16,1066.3,100},{17,1001.4,99},{18,1158.5,100},{19,1078.5,100},{20,901.7,99},{21,1092.2,100},{22,952.4,100}},60,{2543,8219,0,1888,1893,2566,931,0,2543,8492,0,0,0,0,2505,7661,0}},
        {24,4,1523.12,24,{252561,1443,15061,18510,280974,278505,278430,14553,278448,280967,16058,278519,272439,19288,13360,15805,249396},{{10,1448.7,99},{11,1420.8,99},{12,1340.3,99},{13,1003.0,99},{14,1200.8,100},{15,1038.0,100},{16,1120.3,100},{17,1157.3,99},{18,911.7,99},{19,1176.4,99},{20,1077.2,99},{21,1284.3,99},{22,1065.8,99}},60,{1510,8219,0,0,8492,2566,931,0,8492,8737,0,0,0,0,8216,7661,0}},
        {27,6,1514.98,15,{280918,18723,272650,18510,14154,13958,20717,272394,278448,272611,278498,16058,18469,19288,13360,19312,15281},{{10,745.3,99},{11,962.9,99},{12,803.5,99},{13,701.6,99},{14,661.5,99},{15,725.4,99},{16,712.6,99},{17,819.2,99},{18,1000.0,100},{19,764.8,99},{20,697.4,96},{21,889.5,99},{22,741.9,98}},60,{1510,8219,2486,1888,1891,2566,931,0,2543,8737,0,0,0,0,8216,7661,0}},
        {23,11,1503.26,10,{252561,278453,273914,18510,278931,278978,278938,278295,278474,278316,16058,272407,18472,11819,278551,279262,279248},{{10,574.6,97},{11,926.7,99},{12,880.3,99},{13,739.5,99},{14,609.8,99},{15,645.8,99},{16,642.5,99},{17,855.5,99},{18,1075.3,99},{19,939.3,99},{20,718.0,98},{21,753.9,99},{22,647.0,99}},60,{0,8219,0,0,1893,2566,0,0,0,8492,0,0,0,0,2505,7664,0}},
    },
    {
        {25,1,120,3,{226947,1443,226951,278317,14154,226949,226950,272394,226946,226952,272407,16058,11819,18371,13360,15805,13938},{{23,682.0,100}},60,{1510,8219,0,1888,1893,2566,8492,0,1510,8737,0,0,0,0,8216,7661,0}},
        {27,2,120,5,{280918,278453,226951,272413,226945,226949,278508,226948,226946,226952,22334,272407,274444,272439,278551,279246},{{23,550.7,100}},60,{2544,8219,0,0,8492,2566,8492,0,8492,8737,0,0,0,0,8216,0}},
        {24,3,120,17,{252561,1443,226785,18510,13346,278505,226784,14553,226787,226781,280213,278519,19288,272439,278223,15805,279250},{{23,757.0,100}},60,{1510,8219,0,1888,1891,2566,8492,0,1510,851,0,0,0,0,8216,7661,0}},
        {26,4,120,47,{278417,18723,278481,11623,13346,13958,20133,13387,278443,11822,22433,280213,272439,11122,13360,19312,249398},{{23,541.1,100}},60,{0,8219,0,0,1891,2566,0,0,0,0,0,0,0,0,8216,7661,0}},
        {23,5,120,28,{252561,278913,274247,18510,278296,279494,274256,278268,250600,280932,278519,16058,274444,272439,276404,19312,22400},{{23,562.8,100}},60,{1509,8219,0,0,1893,2566,8492,0,1509,8492,0,0,0,0,8217,7661,0}},
    },
}

-- Rates in tenths per second, decoded on selection. Individual report links stay local.
P.starSources={}
P.starSources["1-0-1"]={dps=927.8,level=64,duration=85,packed="18807=3914;10894=1807;10947=1765;19280=1084;1309636=648;23063=60"}
P.starSources["1-0-2"]={dps=1014.7,level=64,duration=89,packed="18807=4270;10947=2085;10894=1689;19280=1144;1309636=679;23063=280"}
P.starSources["1-0-3"]={dps=1033.1,level=65,duration=113,packed="18807=3646;10894=3143;10947=1391;19280=1059;1309636=1053;23063=39"}
P.starSources["1-0-4"]={dps=1073.7,level=63,duration=119,packed="18807=4008;10894=2904;10947=1787;19280=1002;1309636=893;23063=90;13241=52"}
P.starSources["1-0-5"]={dps=901.8,level=65,duration=108,packed="18807=4019;10947=1628;10894=1606;19280=1047;1309636=718"}
P.starSources["1-0-6"]={dps=739.1,level=65,duration=113,packed="18807=2756;10894=1652;10947=1324;19280=1064;1309636=553;23063=42"}
P.starSources["1-0-7"]={dps=1005.9,level=65,duration=95,packed="18807=3569;10894=2920;10947=1526;19280=1164;1309636=650;13241=145;23063=86"}
P.starSources["1-0-8"]={dps=662.2,level=65,duration=222,packed="18807=2400;10894=1232;10947=1150;1309636=1002;19280=796;13241=24;23063=19"}
P.starSources["1-0-9"]={dps=1034.2,level=64,duration=459,packed="10894=3609;18807=3037;10947=1542;19280=1049;1309636=786;13241=197;23063=122"}
P.starSources["1-4-1"]={dps=1004.5,level=66,duration=78,packed="75=4128;20904=1883;14287=1470;13555=1387;1310786=1025;1306765=152"}
P.starSources["1-4-2"]={dps=1119.5,level=63,duration=100,packed="75=3395;1279715=1764;13555=1381;20904=1190;14287=795;2643=739;1310786=608;13241=496;14315=330;1334709=186;27655=147;1=107;1306765=59"}
P.starSources["1-4-3"]={dps=1129.7,level=64,duration=120,packed="75=4269;2643=2555;13555=2084;14287=1093;1310786=868;20904=230;1306765=197"}
P.starSources["1-4-4"]={dps=1446.0,level=65,duration=104,packed="75=7338;2643=2063;14287=1253;13555=1167;20904=1152;1310786=1141;27655=238;1306765=107"}
P.starSources["1-4-5"]={dps=879.6,level=65,duration=115,packed="75=3371;20904=1780;13555=1467;14287=1023;1310786=956;1306765=113;27655=87"}
P.starSources["1-4-6"]={dps=841.8,level=65,duration=109,packed="75=3749;20904=1921;13555=1148;14287=878;1310786=512;27655=115;1306765=96"}
P.starSources["1-4-7"]={dps=1214.3,level=65,duration=97,packed="75=4193;2643=3064;13555=2819;14287=970;1310786=677;27655=159;1306765=153;13241=59;14315=50"}
P.starSources["1-4-8"]={dps=781.4,level=63,duration=242,packed="75=3203;20904=1499;13555=931;14287=881;1310786=693;14266=241;27655=125;14301=120;1306765=84;10610=25;1=13"}
P.starSources["1-4-9"]={dps=1242.1,level=65,duration=405,packed="75=3694;2643=1786;13555=1545;1279715=1353;14287=1143;20904=982;1310786=906;14315=378;13241=296;1334709=185;1306765=135;1=17"}
P.starSources["1-2-1"]={dps=1231.8,level=64,duration=75,packed="21553=2268;10610=1864;1=1846;20647=1618;11567=1570;1310200=695;412613=607;11585=428;11574=381;1310222=302;23687=268;1680=179;27655=173;7373=110;15851=8"}
P.starSources["1-2-2"]={dps=1131.3,level=65,duration=106,packed="21553=1814;20569=1575;1=1558;10610=1346;12723=845;1680=826;20240=641;11585=527;1310200=438;20647=308;1310222=303;412613=284;11574=201;26654=151;11567=141;10301=124;27655=120;23687=40;7373=36;402927=36"}
P.starSources["1-2-3"]={dps=1270.4,level=65,duration=105,packed="1=1933;10610=1625;1680=1380;12723=1367;20569=1167;21553=1143;11585=970;20647=839;412613=624;11574=504;1310200=344;1310222=289;26654=231;11567=180;13241=103;7373=6"}
P.starSources["1-2-4"]={dps=1670.2,level=64,duration=112,packed="11567=3409;10610=2212;21553=2101;20569=1865;11585=1183;1680=1165;12723=950;20647=805;1310200=731;412613=540;1=490;11574=330;27655=281;23687=278;10301=125;1310222=118;7373=69;26654=40;15851=6"}
P.starSources["1-2-5"]={dps=1075,level=63,duration=111,packed="21553=1551;20647=1401;1=1398;11567=1349;10610=1231;11585=1146;1310222=772;412613=569;23687=429;1310200=412;11574=282;27655=130;7373=72;15851=6"}
P.starSources["1-2-6"]={dps=857.3,level=64,duration=134,packed="21553=1630;1=1535;10610=1408;20647=912;11567=745;1310200=673;412613=443;11585=364;1310222=297;11574=202;27655=153;23687=115;7373=89;15851=5"}
P.starSources["1-2-7"]={dps=1177.7,level=64,duration=100,packed="12723=1786;1=1576;10610=1397;21553=1370;20647=1198;20569=756;1680=720;11585=673;11574=608;1310200=521;412613=392;1310222=360;27655=122;15851=81;23687=71;13241=66;11567=65;7373=11;20615=4"}
P.starSources["1-2-8"]={dps=765.9,level=63,duration=253,packed="21553=1515;1=1254;10610=1073;11567=912;11585=843;20647=552;1310200=436;412613=284;1310222=279;11574=218;27655=156;7373=67;23687=50;15851=20"}
P.starSources["1-2-9"]={dps=1199.1,level=65,duration=467,packed="21553=2064;10610=1601;1=1531;1680=964;11567=901;11585=869;12723=583;20569=543;20647=520;412613=517;1310200=497;11574=332;1310222=318;27655=171;26654=128;23063=112;23687=101;13241=99;9910=66;7373=58;402927=13;20615=2;6554=0"}
P.starSources["1-1-1"]={dps=1019.7,level=63,duration=67,packed="11661=5237;-712=1487;603=1388;11672=1100;17923=743;17926=241"}
P.starSources["1-1-2"]={dps=983.7,level=62,duration=102,packed="11661=5717;-712=1417;11672=976;603=812;17923=633;11713=281"}
P.starSources["1-1-3"]={dps=912.5,level=62,duration=125,packed="11661=3731;11672=1436;11713=1392;-712=1187;603=887;17923=492"}
P.starSources["1-1-4"]={dps=1459.1,level=63,duration=95,packed="11661=8617;-712=2255;11672=1363;603=1061;17923=827;11713=419;1269282=51"}
P.starSources["1-1-5"]={dps=1012.9,level=63,duration=92,packed="11661=4547;-712=1547;11672=1176;603=1004;17923=625;695=581;11713=383;-17490=266"}
P.starSources["1-1-6"]={dps=794.9,level=63,duration=112,packed="11661=3954;-712=1412;11672=1017;603=660;17923=465;11713=441"}
P.starSources["1-1-7"]={dps=854.2,level=62,duration=118,packed="11661=3064;11672=1771;11713=1461;-712=1147;603=639;17923=460"}
P.starSources["1-1-8"]={dps=605.5,level=63,duration=226,packed="11661=2674;11713=1014;-712=951;11672=838;17923=489;695=90"}
P.starSources["1-1-9"]={dps=976.2,level=63,duration=445,packed="11661=3356;-712=1442;11713=1234;603=1126;11672=1117;695=803;17923=570;1282385=88;1269282=22;11700=4"}
P.starSources["1-8-1"]={dps=1070.8,level=63,duration=76,packed="1=2922;9830=2610;9896=2129;9904=1517;10610=706;22829=632;13241=103;1269282=61;15851=28"}
P.starSources["1-8-2"]={dps=1078.0,level=63,duration=85,packed="1=2671;9830=2627;9896=2115;9904=1500;10610=816;22829=422;1269282=360;15851=187;13241=82"}
P.starSources["1-8-3"]={dps=1043.0,level=64,duration=118,packed="1=2663;9896=2409;9830=2325;9904=1823;10610=723;22829=210;9850=104;13241=98;1269282=40;15851=36"}
P.starSources["1-8-4"]={dps=2000.5,level=64,duration=100,packed="9830=7885;1=4147;22829=3085;9896=1989;9904=1287;10610=1182;9867=229;1269282=74;13241=68;9850=59"}
P.starSources["1-8-5"]={dps=1001.8,level=64,duration=108,packed="9830=2495;1=2346;9896=1821;9904=1542;10610=792;22829=726;9850=169;13241=73;1269282=37;15851=17"}
P.starSources["1-8-6"]={dps=864.3,level=64,duration=124,packed="1=2292;9830=1926;9896=1632;9904=1308;10610=621;22829=583;9850=171;13241=43;1269282=37;15851=31"}
P.starSources["1-8-7"]={dps=1096.7,level=64,duration=80,packed="9830=3297;1=2645;9896=2032;9904=1266;10610=671;22829=606;13241=170;1269282=145;9867=108;15851=27"}
P.starSources["1-8-8"]={dps=676.8,level=64,duration=239,packed="9830=1997;1=1691;9896=1361;9904=895;10610=427;22829=261;1269282=46;9867=36;15851=27;13241=24;10301=3;9910=1"}
P.starSources["1-8-9"]={dps=1060.0,level=63,duration=470,packed="9830=2655;1=2380;9896=2219;9904=1435;10610=610;22829=403;13241=293;9850=248;1300240=211;1269282=67;15851=62;9867=17"}
P.starSources["1-11-1"]={dps=1241.3,level=66,duration=69,packed="1325758=3518;1=2371;16511=1955;11290=1268;11275=1153;11354=791;10610=616;1306683=193;11300=191;11337=138;13241=109;1329549=94;15851=16"}
P.starSources["1-11-2"]={dps=1309.7,level=65,duration=94,packed="1325758=3338;1=2314;16511=2161;10610=1146;11275=1124;11290=1083;11354=775;11300=489;13241=335;11337=102;14278=92;1329549=69;23063=47;15851=15;10301=6"}
P.starSources["1-11-3"]={dps=1187.7,level=66,duration=113,packed="1325758=2575;1=2229;16511=2209;11275=1223;11290=1194;11354=719;10610=594;14278=225;1306683=183;11337=174;11300=138;27655=134;13241=125;1329549=96;23063=34;15851=24"}
P.starSources["1-11-4"]={dps=1806.7,level=65,duration=97,packed="16511=4943;1=3483;1325758=3373;10610=1681;11290=1162;11275=875;11354=850;11300=477;27655=257;11337=245;23687=242;1306683=222;13241=68;15851=64;14278=46;23063=43;1329549=37"}
P.starSources["1-11-5"]={dps=1278.8,level=65,duration=99,packed="1325758=3588;16511=2358;1=2089;11275=1180;11290=1116;10610=819;11354=717;23687=164;27655=158;11300=121;11337=105;1329549=100;14278=95;13241=79;23063=48;1306683=31;15851=22"}
P.starSources["1-11-6"]={dps=959.3,level=65,duration=109,packed="1325758=2756;16511=1672;1=1243;11290=1057;11275=946;10610=614;11354=584;27655=187;11337=162;1306683=133;1329549=75;13241=73;14278=44;23063=34;15851=13"}
P.starSources["1-11-7"]={dps=1066.3,level=65,duration=81,packed="1325758=2745;16511=2227;1=1525;11275=1034;11290=935;11354=572;10610=351;13241=166;14278=162;11337=157;23687=150;11300=131;1306683=125;1329549=110;23063=109;27655=103;15851=61"}
P.starSources["1-11-8"]={dps=754.5,level=65,duration=221,packed="16511=1698;1325758=1526;1=1500;11290=618;11275=588;11354=503;11300=322;10610=206;11337=128;1306683=128;27655=94;14278=92;1329549=58;23063=39;13241=26;15851=18;10301=2"}
P.starSources["1-11-9"]={dps=1275.7,level=65,duration=421,packed="1325758=3176;16511=2007;1=1903;11275=1291;11290=1052;10610=961;11354=801;13241=447;23063=202;27655=160;23687=159;11337=139;14278=122;1252554=101;1306683=94;1329549=78;15851=44;11300=22"}
P.starSources["1-5-1"]={dps=1112.6,level=62,duration=73,packed="1=2955;11300=2484;1241586=1439;11354=1034;1241590=902;11337=871;10610=716;11290=249;27655=140;23687=105;13241=86;1329549=78;1307696=67"}
P.starSources["1-5-2"]={dps=1127.6,level=62,duration=87,packed="1=2409;11300=2240;1241586=1481;1241590=1109;11337=1067;11354=949;10610=902;13241=396;27655=227;11290=161;15851=130;1329549=88;1307696=85;11351=31"}
P.starSources["1-5-3"]={dps=1115.8,level=61,duration=115,packed="1=2816;11300=2299;11354=1384;1241586=1384;1241590=1095;11337=1072;10610=518;27655=239;13241=116;23687=109;1329549=64;15851=31;23063=31"}
P.starSources["1-5-4"]={dps=1616.1,level=61,duration=105,packed="11300=4674;1241586=3137;1=3068;1241590=1943;11354=926;11337=776;10610=752;23687=331;13241=266;27655=220;1329549=40;15851=28"}
P.starSources["1-5-5"]={dps=1025.6,level=61,duration=107,packed="11300=2797;1=2101;1241586=1728;1241590=991;11354=958;11337=682;10610=529;23687=244;27655=129;1329549=49;13241=48"}
P.starSources["1-5-6"]={dps=837.4,level=62,duration=132,packed="11300=1905;1=1745;1241586=1351;11354=878;1241590=716;11337=714;10610=420;27655=207;11290=156;23687=97;1329549=59;13241=44;15851=42;1307696=40"}
P.starSources["1-5-7"]={dps=1119.3,level=62,duration=87,packed="11300=2502;1=2277;11354=1420;1241586=1313;11337=995;1241590=917;10610=646;1307696=256;27655=242;11290=216;13241=143;15851=110;23687=88;1329549=69"}
P.starSources["1-5-8"]={dps=766.8,level=62,duration=222,packed="11300=1811;1=1749;1241586=1160;1241590=724;11337=594;11354=568;10610=551;27655=146;11290=140;1329549=66;1307696=60;13241=45;-26067=33;15851=19"}
P.starSources["1-5-9"]={dps=1053.3,level=62,duration=461,packed="1=2388;11300=2291;1241586=1307;11354=1017;1241590=887;11337=815;10610=515;13241=367;27655=220;1307696=186;23687=168;11351=123;1329549=71;23063=57;15851=48;1252554=46;-26067=26"}
P.starSources["1-3-1"]={dps=1035.6,level=62,duration=91,packed="1=3436;11294=2081;11300=1192;10610=1096;11354=1079;11337=692;23687=215;11290=139;27655=138;1329549=125;23063=72;13241=68;15851=23"}
P.starSources["1-3-2"]={dps=961.8,level=62,duration=97,packed="1=3035;11294=1714;1230700=1156;11354=698;11300=634;13241=499;11337=481;10610=477;27655=229;15851=168;11351=151;23687=143;11290=107;1329549=72;10301=53"}
P.starSources["1-3-3"]={dps=816,level=62,duration=141,packed="1=2427;11294=1967;11354=816;10610=700;1230700=589;11337=557;11300=413;23687=210;27655=193;13241=117;1329549=101;15851=40;23063=30"}
P.starSources["1-3-4"]={dps=1748.4,level=62,duration=108,packed="11294=4918;1=4816;11300=2694;10610=1468;11354=908;11337=656;1230700=637;23687=629;27655=368;11290=135;23063=106;13241=105;1329549=26;15851=14;10301=5"}
P.starSources["1-3-5"]={dps=884.7,level=62,duration=122,packed="1=3107;11294=1767;11354=949;11300=929;10610=801;11337=559;23687=262;27655=178;1329549=106;11290=87;13241=64;15851=38"}
P.starSources["1-3-6"]={dps=800.7,level=62,duration=127,packed="1=2831;11294=1632;11300=1250;11354=829;11337=469;10610=420;27655=160;1329549=134;23687=110;11290=94;13241=56;11351=24"}
P.starSources["1-3-7"]={dps=1046.7,level=63,duration=93,packed="1=2438;11294=2115;1230700=1613;11354=982;10610=827;11300=798;11337=624;1309323=569;23687=170;13241=156;1329549=133;11351=41"}
P.starSources["1-3-8"]={dps=793.8,level=62,duration=266,packed="1=2552;11294=2039;11300=1202;10610=579;11354=562;11337=480;27655=212;1329549=112;23687=105;11290=35;13241=22;23063=16;11351=11;1230700=5;22639=5"}
P.starSources["1-3-9"]={dps=1138.6,level=64,duration=466,packed="1=3604;11294=2079;11300=1130;11354=997;10610=721;11337=637;1309323=637;13241=454;1230700=434;1300240=258;1329549=164;1252543=100;1306683=61;11351=42;23063=41;11290=24;22639=3"}
P.starSources["1-6-1"]={dps=976.7,level=65,duration=69,packed="1316697=3257;11713=2721;11672=2404;18881=746;11661=639"}
P.starSources["1-6-2"]={dps=1035.5,level=64,duration=59,packed="1316697=3365;11713=2920;11672=2542;18881=802;11661=705;1307288=21"}
P.starSources["1-6-3"]={dps=1061.2,level=65,duration=98,packed="11672=3199;1316697=2562;11713=2454;18881=844;603=838;11661=646;1307288=69"}
P.starSources["1-6-4"]={dps=1143.4,level=64,duration=96,packed="1316697=3995;11713=2718;11672=2708;11661=1159;18881=828;1307288=27"}
P.starSources["1-6-5"]={dps=999.2,level=64,duration=86,packed="1316697=3356;11713=2823;11672=2318;11661=742;18881=732;1307288=22"}
P.starSources["1-6-6"]={dps=857.6,level=64,duration=106,packed="1316697=2722;11713=2446;11672=2135;18881=626;11661=616;1307288=32"}
P.starSources["1-6-7"]={dps=933.7,level=64,duration=85,packed="11672=2473;11713=2427;1316697=2203;11661=827;603=813;18881=578;1307288=16"}
P.starSources["1-6-8"]={dps=683.3,level=64,duration=236,packed="1316697=2200;11713=2028;11672=1664;18881=527;11661=373;17926=38;1=3;1307288=0"}
P.starSources["1-6-9"]={dps=987.7,level=64,duration=410,packed="11713=3210;1316697=3006;11672=2222;11661=720;18881=710;1307288=10"}
P.starSources["1-7-1"]={dps=1100.9,level=63,duration=69,packed="1=2197;439440=1672;15208=1656;10414=1269;10610=818;408428=788;10448=731;17364=625;10581=525;27655=269;23687=127;10473=115;26363=112;23063=65;15851=40"}
P.starSources["1-7-2"]={dps=1443.8,level=62,duration=81,packed="408428=3961;10581=2406;1=2165;10414=1181;15208=973;439440=886;10610=831;17364=679;10448=596;13241=539;27655=136;15851=86"}
P.starSources["1-7-3"]={dps=965.8,level=62,duration=113,packed="1=1744;439440=1211;15208=1157;408428=1027;10581=996;17364=720;10448=637;10610=511;10473=422;10414=335;350026=210;15851=197;27655=170;23063=150;23687=126;8042=25;-10438=19"}
P.starSources["1-7-4"]={dps=1455.4,level=62,duration=99,packed="1=2716;15208=1995;439440=1758;10414=1727;408428=1511;10610=1060;10581=960;17364=659;10448=616;350026=438;23687=352;13241=340;27655=245;15851=135;26363=43"}
P.starSources["1-7-5"]={dps=1064.3,level=62,duration=100,packed="15208=2039;1=1982;439440=1690;10448=689;408428=627;17364=627;10610=565;10473=486;10414=430;10581=420;350026=274;15851=216;23687=203;27655=166;26363=112;23063=111;10301=5"}
P.starSources["1-7-6"]={dps=873.4,level=63,duration=106,packed="1=1696;439440=1341;15208=1306;10414=1013;10448=643;408428=589;10610=585;17364=520;10581=450;27655=188;23687=154;26363=109;13241=71;23063=39;15851=30"}
P.starSources["1-7-7"]={dps=935.4,level=63,duration=89,packed="1=1534;439440=1355;408428=1225;15208=1157;10581=996;10448=942;10414=685;17364=524;10610=478;26363=131;23687=103;27655=93;13241=74;15851=57"}
P.starSources["1-7-8"]={dps=714.7,level=62,duration=249,packed="1=1498;15208=1223;439440=753;10414=708;17364=602;10448=491;10581=394;408428=375;10610=280;350026=217;15851=170;27655=129;23687=124;10473=79;23063=64;13241=40"}
P.starSources["1-7-9"]={dps=1331.3,level=63,duration=422,packed="408428=4283;10581=2418;1=1861;15208=1236;10414=691;10448=587;439440=536;17364=529;10610=476;13241=205;27655=138;23063=134;23687=108;15851=41;-10438=35;26363=28;8042=6"}
P.starSources["1-14-1"]={dps=1073.4,level=62,duration=72,packed="1=3238;-883=2075;10610=1011;14266=827;14271=726;-1293248=706;1317257=641;14301=410;1293527=273;13555=220;14268=194;20904=158;27655=156;75=52;15851=47"}
P.starSources["1-14-2"]={dps=993.9,level=62,duration=83,packed="1=2758;-883=1904;14266=1096;10610=860;-1293248=601;14271=553;1317257=536;14301=533;27655=268;14268=193;1293527=180;13555=174;13241=132;20904=64;15851=48;75=40"}
P.starSources["1-14-3"]={dps=1033.9,level=62,duration=105,packed="1=2749;-883=1981;14266=766;10610=690;-1293248=617;1317257=550;13555=539;14271=477;14315=413;1334709=307;27655=278;1293527=272;75=167;2643=126;13241=123;20904=113;14268=101;23063=41;15851=28"}
P.starSources["1-14-4"]={dps=1204.4,level=62,duration=108,packed="1=3429;-883=2411;14266=1088;10610=996;14271=696;-1293248=674;14315=515;1317257=484;1334709=316;27655=263;13555=249;13241=237;1293527=228;14268=183;14301=143;75=84;15851=48"}
P.starSources["1-14-5"]={dps=943.6,level=62,duration=102,packed="-883=2023;1=2015;14266=866;10610=784;-1293248=690;1317257=666;14271=639;14301=409;13555=396;1293527=264;27655=209;75=137;14268=135;13241=71;23063=51;20904=51;15851=29"}
P.starSources["1-14-6"]={dps=797.7,level=62,duration=120,packed="1=2277;-883=1673;-1293248=672;14266=624;1317257=542;14301=488;10610=386;14271=336;1293527=239;27655=209;13555=177;14268=130;75=101;13241=61;20904=52;15851=10"}
P.starSources["1-14-7"]={dps=1059.4,level=62,duration=75,packed="1=3075;-883=2074;10610=966;14266=858;-1293248=634;14315=533;14271=500;1317257=411;1334709=383;27655=278;1293527=182;13555=177;13241=175;14268=159;20904=73;15851=66;75=50"}
P.starSources["1-14-8"]={dps=670.3,level=62,duration=202,packed="1=1486;-883=1345;10610=575;14266=553;-1293248=532;1317257=472;14271=337;13555=273;1293527=205;75=195;14301=178;27655=137;14315=102;14268=95;1334709=82;23063=55;13241=32;20904=28;15851=19"}
P.starSources["1-14-9"]={dps=1131.7,level=62,duration=415,packed="1=2481;-883=1989;14315=937;14266=805;1334709=709;-1293248=683;10610=559;1317257=555;1279715=545;14271=528;12562=310;14301=280;1293527=218;27655=172;1265634=167;14268=160;13241=107;13555=64;15851=49"}
P.starSources["1-10-1"]={dps=963.4,level=64,duration=84,packed="18809=2392;10199=1998;10151=1930;412545=947;10274=840;10207=732;1239700=720;10202=56;1449=19"}
P.starSources["1-10-2"]={dps=860.2,level=64,duration=87,packed="10151=2027;18809=1884;10199=1475;10274=1154;412545=728;10207=715;1239700=620"}
P.starSources["1-10-3"]={dps=911.7,level=65,duration=118,packed="18809=2362;10199=1917;10274=1222;10207=1008;10151=938;412545=908;1239700=463;13021=298"}
P.starSources["1-10-4"]={dps=1104.3,level=64,duration=118,packed="10207=2919;18809=2368;10199=1903;10274=1217;1239700=1113;412545=873;13021=460;10151=190"}
P.starSources["1-10-5"]={dps=1008.9,level=64,duration=100,packed="18809=2554;10199=1923;10274=1755;10151=1567;412545=983;10207=762;1239700=546"}
P.starSources["1-10-6"]={dps=682.9,level=64,duration=139,packed="18809=2217;10207=1652;10199=1571;412545=651;10274=420;1239700=318"}
P.starSources["1-10-7"]={dps=768.7,level=64,duration=98,packed="18809=1748;10151=1743;10199=1537;10274=896;412545=677;10207=525;1239700=496;13021=64"}
P.starSources["1-10-8"]={dps=642.6,level=64,duration=287,packed="18809=1981;10199=1686;10207=1410;412545=644;10274=362;1239700=316;13021=24;5019=4"}
P.starSources["1-10-9"]={dps=1160.5,level=64,duration=420,packed="10216=1928;18809=1856;10199=1561;10151=1520;1279990=1143;412545=1064;10274=628;13021=492;10207=470;1239700=360;13241=223;2120=129;10202=114;1279983=105;5019=12"}
P.starSources["1-13-1"]={dps=1009.9,level=66,duration=84,packed="10274=2520;1326082=1990;10199=1830;18809=1569;1239700=1479;412545=359;133=301;1307288=51"}
P.starSources["1-13-2"]={dps=901.1,level=64,duration=103,packed="1326082=2097;10199=1832;1239700=1652;18809=1566;10274=1213;10202=316;412545=221;133=84;1307288=29"}
P.starSources["1-13-3"]={dps=993.5,level=67,duration=118,packed="10274=2354;1239700=2139;18809=1724;10199=1548;1326082=1488;412545=498;133=138;1307288=45"}
P.starSources["1-13-4"]={dps=1220.6,level=66,duration=105,packed="1239700=3559;18809=2183;10274=2043;1326082=1900;10199=1881;412545=503;133=97;1307288=39"}
P.starSources["1-13-5"]={dps=982.8,level=66,duration=105,packed="1239700=2080;1326082=2050;10274=2013;10199=1639;18809=1544;412545=403;133=41;1307288=34;27860=23"}
P.starSources["1-13-6"]={dps=762.5,level=65,duration=134,packed="1326082=1574;10274=1525;10199=1454;18809=1334;1239700=1270;412545=331;133=72;10207=50;1307288=15"}
P.starSources["1-13-7"]={dps=850.8,level=67,duration=105,packed="1326082=2049;10199=1615;1239700=1467;18809=1413;10274=867;412545=543;1302309=157;10202=156;133=92;1307288=66;10161=65;122=17"}
P.starSources["1-13-8"]={dps=688.2,level=67,duration=235,packed="10199=1424;10274=1323;1239700=1218;18809=1172;1326082=1064;412545=295;10202=141;133=109;1302309=44;10216=31;1307288=27;2136=23;1279990=10"}
P.starSources["1-13-9"]={dps=1165.7,level=67,duration=435,packed="10202=2765;10274=2278;18809=1439;1326082=1270;10199=1245;1239700=1218;412545=275;1449=254;133=251;10216=181;1302309=142;1279990=126;2136=109;1307288=56;27860=26;116=21;1=0"}
P.starSources["1-9-1"]={dps=954.9,level=63,duration=82,packed="75=2972;-883=2871;20904=1253;13555=964;-1293248=840;14287=235;1293527=220;27655=73;23063=69;1309005=52"}
P.starSources["1-9-2"]={dps=1077.1,level=62,duration=102,packed="-883=2718;75=2169;1279715=1513;2643=1151;13555=836;-1293248=653;13241=373;20904=338;14315=283;1334709=159;14287=157;1293527=146;1309005=134;1=78;10610=64"}
P.starSources["1-9-3"]={dps=1157.9,level=63,duration=110,packed="75=3195;-883=2683;13555=1749;2643=1695;-1293248=796;1309005=252;1293527=220;20904=210;23063=199;14287=166;10610=95;27655=94;1=86;14315=81;1334709=60"}
P.starSources["1-9-4"]={dps=1245.2,level=63,duration=114,packed="75=4162;-883=3577;20904=1594;13555=942;-1293248=896;2643=331;1293527=271;14287=236;1309005=226;27655=119;23063=100"}
P.starSources["1-9-5"]={dps=1002.3,level=63,duration=103,packed="75=3422;-883=2860;20904=1304;13555=979;-1293248=740;14287=231;1293527=192;27655=113;23063=102;1309005=79"}
P.starSources["1-9-6"]={dps=801.5,level=63,duration=134,packed="75=2246;-883=2184;20904=1260;13555=1004;-1293248=657;1293527=210;14287=166;14301=79;27655=76;23063=72;1309005=61"}
P.starSources["1-9-7"]={dps=985.0,level=63,duration=104,packed="75=2758;-883=2484;13555=1842;20904=1164;-1293248=601;14287=376;2643=147;1293527=139;27655=134;14315=62;13241=51;1309005=45;23063=45;1334709=3"}
P.starSources["1-9-8"]={dps=622.4,level=63,duration=243,packed="75=2002;-883=1577;20904=996;13555=713;-1293248=444;1293527=151;14287=92;27655=79;14301=75;23063=53;1309005=41"}
P.starSources["1-9-9"]={dps=918.8,level=64,duration=507,packed="75=2496;-883=2175;13555=972;20904=835;-1293248=831;1279715=445;2643=386;1293527=204;14315=146;1309005=137;23063=131;14287=106;1334709=103;27655=87;13241=46;1=35;10610=22;14271=19;14266=11"}
P.starSources["1-12-1"]={dps=860.8,level=65,duration=78,packed="15208=5087;10605=1213;10448=856;408477=595;10414=375;408484=255;-10438=111;23063=60;26363=55"}
P.starSources["1-12-2"]={dps=888.3,level=62,duration=144,packed="10605=2788;15208=2457;408428=1325;10581=791;10448=750;10414=322;408477=310;408484=111;26363=29"}
P.starSources["1-12-3"]={dps=1122.2,level=65,duration=113,packed="10605=4172;15208=2995;10448=1718;408477=715;408484=644;10581=627;10414=177;13241=121;408428=53"}
P.starSources["1-12-4"]={dps=1168.8,level=65,duration=113,packed="15208=5657;10605=3256;10448=933;10581=798;408428=465;10414=194;408484=191;408477=153;26363=40"}
P.starSources["1-12-5"]={dps=822.5,level=64,duration=109,packed="15208=4008;10605=1741;10448=851;408477=556;10414=529;10581=356;26363=114;-10438=49;10444=11;1=9"}
P.starSources["1-12-6"]={dps=629.1,level=62,duration=191,packed="15208=3157;10605=929;10448=850;408477=589;10414=347;10581=177;408484=95;-10438=66;26363=64;10444=12;1=5"}
P.starSources["1-12-7"]={dps=1010.4,level=65,duration=97,packed="10605=3031;15208=2214;10448=1762;10581=1302;408484=837;10414=388;408477=285;26363=130;408428=116;10444=25;1=14"}
P.starSources["1-12-8"]={dps=606.6,level=65,duration=244,packed="15208=2977;10605=981;10448=827;10414=517;408477=383;-10438=164;408484=50;408428=48;10581=46;10444=40;1=20;10610=13"}
P.starSources["1-12-9"]={dps=1197.9,level=65,duration=446,packed="15208=5378;10581=1643;10605=1607;408428=885;10448=885;408477=782;13241=377;408484=157;10414=136;-10438=65;26363=32;10444=20;1=7;10610=5"}
P.starSources["1-17-1"]={dps=1035.7,level=63,duration=93,packed="1=2414;11567=2131;23894=1181;20647=1039;10610=958;1680=843;412613=493;462891=289;1310222=270;11574=249;27655=210;23687=162;7373=70;15851=49"}
P.starSources["1-17-2"]={dps=1174.0,level=63,duration=124,packed="1=2115;20569=2071;1680=1177;10610=1145;23894=964;20240=828;20647=585;462891=583;13241=487;27655=319;11567=318;412613=227;23687=199;10301=198;1310222=190;11574=108;15851=107;11585=73;402927=45;7373=4"}
P.starSources["1-17-3"]={dps=1257.0,level=63,duration=118,packed="20569=3473;1=2416;10610=1292;1680=1263;23894=1016;462891=945;412613=587;20647=346;11574=324;27655=253;23687=205;1310222=193;11585=112;13241=88;15851=46;7373=10"}
P.starSources["1-17-4"]={dps=1705.5,level=63,duration=112,packed="20569=3514;1=2481;11567=2188;20647=1852;10610=1713;1680=1095;23894=1089;462891=936;23687=858;412613=572;27655=199;1310222=167;7373=134;11574=114;9910=46;15851=37;11585=37;402927=25"}
P.starSources["1-17-5"]={dps=878.9,level=63,duration=127,packed="1=2408;11567=1346;20647=1090;10610=746;23894=696;1680=531;1310222=401;412613=370;462891=254;23687=248;11574=214;11585=203;27655=176;7373=67;15851=38"}
P.starSources["1-17-6"]={dps=633.1,level=63,duration=150,packed="1=1834;11567=785;23894=660;20647=567;1680=507;10610=487;412613=323;11585=280;462891=226;11574=188;1310222=182;23687=142;27655=86;15851=36;7373=29"}
P.starSources["1-17-7"]={dps=1021.4,level=63,duration=109,packed="20569=2850;1=2230;1680=1181;10610=1135;23894=810;462891=643;412613=439;27655=234;1310222=195;23687=127;11585=110;20647=100;11574=70;15851=47;23063=37;20615=5;7373=3"}
P.starSources["1-17-8"]={dps=714.5,level=63,duration=304,packed="1=2168;11567=1007;20647=968;23894=747;1680=608;462891=329;412613=280;11585=197;1310222=180;11574=175;27655=160;23687=145;10610=105;15851=38;7373=30;402927=7"}
P.starSources["1-17-9"]={dps=1132.3,level=63,duration=500,packed="1=2294;1680=1356;10610=1086;20647=1040;23894=963;11567=869;20569=836;462891=828;412613=513;27655=257;23687=236;11585=235;13241=171;20240=158;1310222=150;11574=132;23063=112;15851=36;402927=27;7373=15;10301=4;11581=4;20615=2"}
P.starSources["1-15-1"]={dps=826,level=64,duration=109,packed="9876=4437;9835=1285;9912=1198;24977=1157;-17490=182"}
P.starSources["1-15-2"]={dps=745.8,level=63,duration=143,packed="9876=3888;9912=1246;9835=1125;24977=1075;-17490=93;1278759=31"}
P.starSources["1-15-3"]={dps=906.3,level=63,duration=152,packed="9876=3311;9835=2416;24977=2097;9912=1238"}
P.starSources["1-15-4"]={dps=1033.1,level=63,duration=163,packed="9876=5540;9912=1426;9835=1206;1278759=1112;24977=1047"}
P.starSources["1-15-5"]={dps=864.6,level=63,duration=143,packed="9876=4714;9835=1300;24977=1257;9912=1226;-17490=150"}
P.starSources["1-15-6"]={dps=625.3,level=62,duration=159,packed="9876=2994;24977=1198;9835=1104;9912=957"}
P.starSources["1-15-7"]={dps=839.9,level=62,duration=131,packed="9876=2612;9835=2499;24977=2120;9912=1168"}
P.starSources["1-15-8"]={dps=629.2,level=63,duration=306,packed="9876=3225;9835=1086;24977=1028;9912=891;-17490=60;9910=3"}
P.starSources["1-15-9"]={dps=918.3,level=63,duration=512,packed="9876=3704;1278759=1487;24977=1372;9835=1372;9912=1188;-17490=42;10610=8;9881=4;9908=4;1=2"}
P.starSources["1-16-1"]={dps=923.4,level=62,duration=98,packed="1=1949;20424=1570;10610=1217;10333=1032;20966=751;1280349=713;25713=552;24239=457;20286=250;350026=248;27655=218;15851=148;13241=71;1260198=59"}
P.starSources["1-16-2"]={dps=1143.3,level=63,duration=87,packed="1280349=3254;20424=1784;1=1676;10610=936;10333=907;20966=724;25713=555;24239=466;13241=400;20286=328;27655=212;15851=104;1260198=87"}
P.starSources["1-16-3"]={dps=1009.2,level=63,duration=106,packed="1=2212;20424=1848;1280349=1375;10333=1105;20966=800;10610=684;25713=670;24239=620;20286=353;13241=188;27655=148;1260198=89"}
P.starSources["1-16-4"]={dps=979.1,level=63,duration=101,packed="20424=2336;1=1939;10610=1108;10333=1029;20966=1026;1280349=909;25713=627;24239=439;13241=156;27655=142;20286=80"}
P.starSources["1-16-5"]={dps=794.2,level=63,duration=105,packed="20424=2058;1=1708;10333=929;20966=913;10610=848;25713=562;24239=325;20286=227;27655=213;1260198=91;1280349=68"}
P.starSources["1-16-6"]={dps=598.7,level=63,duration=135,packed="1=1514;20424=1261;20966=755;10610=744;10333=719;24239=395;25713=274;27655=128;1280349=113;1260198=84"}
P.starSources["1-16-7"]={dps=772.1,level=63,duration=96,packed="1=1364;1280349=1247;20966=1087;20424=991;10333=694;10314=528;24239=457;25713=434;10610=431;20286=240;1260198=127;27655=100;15851=22"}
P.starSources["1-16-8"]={dps=676.2,level=63,duration=211,packed="1=1705;20424=1277;10333=811;20966=772;10610=668;25713=499;1280349=477;24239=221;20286=152;27655=135;1260198=46"}
P.starSources["1-16-9"]={dps=1232.1,level=63,duration=430,packed="1280349=2814;20424=1910;1=1852;20966=908;10333=826;10314=771;10610=726;25713=650;10318=486;13241=459;24239=364;20286=294;27655=134;1260198=85;15851=29;9910=12"}
P.starSources["1-18-1"]={dps=606.9,level=63,duration=102,packed="10181=3126;10274=1895;1239700=780;1240047=267"}
P.starSources["1-18-2"]={dps=588.4,level=63,duration=149,packed="10181=3590;10274=1409;1239700=498;1240047=387"}
P.starSources["1-18-3"]={dps=649.1,level=63,duration=140,packed="10181=4724;10274=628;1240047=561;10161=347;1239700=223;10230=10"}
P.starSources["1-18-4"]={dps=926.3,level=63,duration=131,packed="10181=5665;10274=1524;1239700=1029;1279949=655;1240047=389"}
P.starSources["1-18-5"]={dps=651.8,level=63,duration=146,packed="10181=3447;10274=1485;1239700=1054;1240047=533"}
P.starSources["1-18-6"]={dps=423.6,level=63,duration=178,packed="10181=2912;10274=701;1239700=396;1240047=226"}
P.starSources["1-18-7"]={dps=476.3,level=63,duration=138,packed="10181=3250;10274=771;1240047=431;1239700=200;10161=111"}
P.starSources["1-18-8"]={dps=458.2,level=63,duration=298,packed="10181=2962;10274=763;1240047=540;1239700=318"}
P.starSources["1-18-9"]={dps=751.3,level=63,duration=511,packed="10181=4179;1279949=1742;10274=794;1240047=588;1239700=115;10161=94"}
P.starSources["1-19-1"]={dps=945.2,level=64,duration=86,packed="1293813=3325;18932=1313;11668=1289;11713=911;11672=863;-712=664;18871=607;17924=331;17923=150"}
P.starSources["1-19-2"]={dps=678.6,level=62,duration=162,packed="1293813=1516;11682=1020;11668=939;603=607;18932=596;11672=488;18871=486;-712=396;11713=375;17924=166;1243339=83;17926=75;17923=39"}
P.starSources["1-19-3"]={dps=847.2,level=62,duration=170,packed="11668=1750;1293813=1672;11672=1397;18932=932;1243339=784;18871=494;11713=470;-712=449;603=363;17924=81;17926=49;17923=32"}
P.starSources["1-19-4"]={dps=1247.0,level=64,duration=109,packed="1293813=6244;11672=1219;11668=1217;18932=985;-712=777;11713=647;18871=642;603=607;17924=134"}
P.starSources["1-19-5"]={dps=886.9,level=64,duration=107,packed="1293813=3051;11668=1261;18932=1154;11672=965;18871=708;-712=669;603=568;11713=370;17924=124"}
P.starSources["1-19-6"]={dps=753.7,level=64,duration=138,packed="1293813=2031;11668=1011;18932=958;603=881;11672=844;18871=597;-712=530;11713=504;17924=93;17926=88"}
P.starSources["1-19-7"]={dps=759.7,level=64,duration=93,packed="11668=1729;11672=1253;1293813=920;18932=826;1243339=699;603=663;-712=654;18871=463;11713=235;17924=153"}
P.starSources["1-19-8"]={dps=625.6,level=64,duration=241,packed="1293813=1960;603=1015;11672=837;11668=802;18932=602;18871=427;11713=262;-712=177;17923=79;17924=60;17926=34"}
P.starSources["2-14-1"]={dps=1302.1,level=64,duration=98,packed="75=2264;2643=1459;13555=1286;1279715=1165;14315=985;14266=917;10610=777;20904=717;1=677;14287=637;14271=588;13241=416;1334709=342;1310536=232;14301=176;27655=172;29639=105;14268=89;15851=16"}
P.starSources["2-14-2"]={dps=1405.1,level=64,duration=97,packed="2643=2518;75=2217;13555=1305;14266=1285;14315=1251;14287=1148;1=1029;14271=756;1334709=661;10610=608;23063=307;27655=210;1265634=177;14301=176;29639=172;1310536=143;14268=88"}
P.starSources["2-14-3"]={dps=902.3,level=64,duration=80,packed="75=1988;14266=1352;13555=1208;1=805;14287=729;14271=635;20904=635;14301=490;2643=416;10610=277;1310536=206;27655=136;14268=86;29639=59"}
P.starSources["2-14-4"]={dps=1171.1,level=64,duration=96,packed="75=2078;10610=1422;14266=1359;13555=1299;14271=1097;1=1033;14287=946;2643=642;20904=595;14301=394;27655=324;1310536=148;29639=101;23063=87;14315=85;14268=79;15851=14;1334709=9"}
P.starSources["2-14-5"]={dps=1134.0,level=64,duration=62,packed="75=2525;13555=1395;14266=1376;20904=1306;14287=858;10610=853;14271=763;1=599;2643=475;14301=429;27655=246;1310536=157;13241=133;14268=118;29639=91;15851=13"}
P.starSources["2-14-6"]={dps=824.9,level=61,duration=223,packed="75=1652;13555=1001;14266=880;2643=853;14287=835;20904=469;10610=466;1=443;14271=427;14315=285;27655=237;14301=221;13241=166;1334709=116;17407=105;1310536=56;14268=37"}
P.starSources["2-14-7"]={dps=1178.4,level=64,duration=129,packed="75=2666;13555=1661;2643=1442;14266=1158;1=947;14287=873;10610=620;14271=534;14315=371;20904=328;14301=319;27655=226;1334709=170;13241=149;1310536=144;29639=124;14268=53"}
P.starSources["2-14-8"]={dps=1256.4,level=64,duration=68,packed="75=2698;14266=1974;13555=1314;14271=1312;1=979;2643=895;14301=799;14287=780;10610=501;20904=440;27655=347;1310536=298;29639=118;14268=91;15851=18"}
P.starSources["2-14-9"]={dps=1238.9,level=64,duration=120,packed="75=2063;2643=1996;13555=1252;14266=1250;14315=1012;1=972;14287=909;14271=743;10610=651;1334709=430;27655=239;13241=238;1310536=226;14301=142;29639=105;23063=99;14268=35;15851=28"}
P.starSources["2-14-10"]={dps=1027.9,level=64,duration=116,packed="75=2499;13555=1289;14266=1063;14287=939;20904=859;14301=678;10610=626;14271=621;1=574;2643=427;1265634=169;1310536=155;27655=115;29639=94;13241=85;23063=42;14268=36;15851=8"}
P.starSources["2-14-11"]={dps=1432.2,level=64,duration=118,packed="2643=2658;75=1960;14315=1712;13555=1295;14266=1250;1279715=1207;1334709=947;14287=658;1=554;10610=546;14271=426;13241=326;27655=222;23063=185;29639=156;1310536=139;14268=59;15851=21"}
P.starSources["2-14-12"]={dps=1237.3,level=62,duration=163,packed="75=2955;13555=1493;14266=1396;20904=1268;14287=953;14271=862;14315=590;10610=537;2643=482;1=441;13241=338;1279715=330;27655=229;1310536=200;1334709=148;17407=92;14268=59"}
P.starSources["2-14-13"]={dps=1213.0,level=64,duration=171,packed="75=2488;14266=1338;14271=1285;20904=1212;13555=1193;14287=1063;1=830;10610=603;2643=576;14301=535;1310536=256;14315=231;27655=137;1334709=129;29639=89;14268=77;13241=66;15851=21"}
P.starSources["2-0-1"]={dps=1217.4,level=63,duration=112,packed="10894=5296;18807=3019;10947=1682;1309636=786;19280=647;13241=415;23063=328"}
P.starSources["2-0-2"]={dps=1032.7,level=64,duration=109,packed="18807=3767;10894=2968;10947=1798;19280=1078;1309636=615;13241=62;23063=38"}
P.starSources["2-0-3"]={dps=816.3,level=64,duration=84,packed="18807=3379;10894=1694;10947=1315;19280=942;1309636=787;23063=46"}
P.starSources["2-0-4"]={dps=876.5,level=61,duration=139,packed="18807=3106;10894=1704;10947=1634;19280=1102;1309636=830;13241=313;23063=76"}
P.starSources["2-0-5"]={dps=980.6,level=64,duration=69,packed="18807=4440;10947=1617;10894=1607;19280=1129;1309636=923;23063=88"}
P.starSources["2-0-6"]={dps=809.2,level=64,duration=140,packed="18807=2799;10894=2087;10947=1539;1309636=702;19280=658;13241=210;23063=97"}
P.starSources["2-0-7"]={dps=1004.9,level=64,duration=141,packed="18807=3904;10894=2472;10947=1778;19280=991;1309636=826;23063=77"}
P.starSources["2-0-8"]={dps=844.3,level=64,duration=86,packed="18807=3547;10894=1625;10947=1471;19280=999;1309636=727;13241=75"}
P.starSources["2-0-9"]={dps=869.0,level=64,duration=183,packed="10894=3136;18807=2817;10947=1099;19280=788;1309636=655;13241=172;23063=24;5019=0"}
P.starSources["2-0-10"]={dps=913.0,level=64,duration=126,packed="18807=3540;10947=1784;10894=1652;19280=1032;1309636=1009;23063=114"}
P.starSources["2-0-11"]={dps=1218.6,level=63,duration=183,packed="10894=7498;18807=1873;10947=896;19280=527;1300240=472;23063=355;1309636=325;13241=240"}
P.starSources["2-0-12"]={dps=1005.5,level=61,duration=190,packed="18807=4117;10947=1968;10894=1838;19280=1133;1309636=746;23063=252"}
P.starSources["2-0-13"]={dps=955.4,level=63,duration=211,packed="18807=3272;10894=2683;10947=1569;19280=960;1309636=851;13241=180;23063=38"}
P.starSources["2-2-1"]={dps=1710.9,level=65,duration=96,packed="1=2253;21553=2204;20569=1897;10610=1631;1680=1525;20240=1230;20647=876;11567=823;1310200=790;11585=775;412613=722;12723=508;1310222=357;11574=341;13241=328;27655=228;23687=186;10301=121;26654=89;402927=69;9910=69;7373=52;15851=36"}
P.starSources["2-2-2"]={dps=1474.9,level=65,duration=92,packed="10610=2227;1=2092;21553=1865;20569=1475;1680=1211;11585=1182;12723=1094;412613=661;1310200=621;11574=581;20647=515;26654=336;27655=299;1310222=257;23687=178;15851=79;23063=56;10301=19"}
P.starSources["2-2-3"]={dps=902.4,level=65,duration=73,packed="11567=1764;21553=1559;10610=1314;11585=1142;1=1105;20647=576;1310200=529;412613=458;11574=191;23687=175;1310222=170;7373=42"}
P.starSources["2-2-4"]={dps=1140.9,level=64,duration=95,packed="20647=2508;1=1991;10610=1786;11567=910;21553=903;11585=745;412613=625;1310200=580;1680=413;1310222=301;11574=248;13241=186;12723=133;26654=44;7373=36"}
P.starSources["2-2-5"]={dps=1206.2,level=64,duration=68,packed="21553=1968;10610=1773;1=1717;11567=1379;20647=1190;11585=1171;412613=649;1310200=588;1310222=482;11574=363;1680=336;27655=199;23687=136;7373=84;15851=26"}
P.starSources["2-2-6"]={dps=1003.8,level=63,duration=215,packed="21553=2047;1=1468;10610=1340;11585=713;11567=683;20647=563;1310222=448;1680=430;412613=402;12723=372;1310200=294;20569=285;11574=273;26654=214;23687=191;27655=135;1269282=64;7373=61;402927=33;15851=23"}
P.starSources["2-2-7"]={dps=1400.7,level=65,duration=118,packed="21553=2179;10610=1863;1=1631;20569=1383;12723=1139;11585=892;20647=882;1680=744;1310200=690;412613=634;11567=505;11574=475;1310222=420;27655=219;13241=120;23687=95;7373=60;15851=55;10301=21"}
P.starSources["2-2-8"]={dps=1371.4,level=64,duration=74,packed="11567=2771;10610=2474;21553=2339;1=1323;11585=1296;20647=927;1310200=867;412613=623;1310222=403;11574=304;27655=176;23687=114;7373=60;15851=38"}
P.starSources["2-2-9"]={dps=941.3,level=63,duration=257,packed="21553=1336;1=1203;10610=1124;20647=973;1680=862;12723=673;11567=531;20569=513;11585=501;1310222=398;412613=302;11574=265;27655=174;1310200=168;26654=145;23687=138;1269282=54;15851=22;402927=20;7373=9;20615=2"}
P.starSources["2-2-10"]={dps=990.1,level=63,duration=197,packed="21553=1747;10610=1552;1=1391;11567=1206;20647=1097;11585=934;412613=495;1310200=472;1310222=375;11574=305;23687=124;27655=121;7373=81"}
P.starSources["2-2-11"]={dps=1168.5,level=64,duration=165,packed="1680=1793;1=1747;21553=1401;20569=1304;10610=1280;12723=771;412613=599;1310200=540;11585=509;11574=434;1300240=285;1310222=257;26654=191;23063=178;20647=146;23687=119;15851=104;9910=13;7373=5;402927=3;6554=3"}
P.starSources["2-2-12"]={dps=1425.7,level=64,duration=150,packed="21553=2771;10610=1924;1=1555;11567=1353;1310222=938;11585=933;1310200=840;1680=681;412613=623;12723=567;20569=485;11574=363;23687=359;23063=195;13241=190;26654=131;20647=119;27655=110;7373=85;15851=35"}
P.starSources["2-2-13"]={dps=1215.0,level=64,duration=160,packed="1=2545;21553=1782;10610=1466;11585=1041;20647=838;11567=781;1680=752;1310200=621;412613=541;12723=490;11574=296;1310222=296;23063=207;23687=197;26654=138;20569=106;7373=54"}
P.starSources["2-8-1"]={dps=1152.1,level=61,duration=106,packed="9830=3046;1=2539;9896=1875;9904=1383;22829=1367;10610=645;13241=530;9867=86;15851=51"}
P.starSources["2-8-2"]={dps=1111.5,level=60,duration=99,packed="9830=2959;1=2820;9896=2035;9904=1171;22829=1096;10610=807;13241=148;15851=79"}
P.starSources["2-8-3"]={dps=1039.7,level=62,duration=77,packed="9830=2759;1=2083;9896=1678;22829=1646;9904=1014;10610=650;1325229=271;9867=260;15851=36"}
P.starSources["2-8-4"]={dps=1117.5,level=62,duration=97,packed="9830=2913;1=2539;9896=1729;9904=1590;22829=1105;10610=614;1325229=252;9867=214;13241=119;15851=50;1269282=49"}
P.starSources["2-8-5"]={dps=1178.5,level=61,duration=71,packed="9830=2882;1=2640;9896=2265;9904=1452;22829=1349;10610=974;9867=115;13241=89;15851=17"}
P.starSources["2-8-6"]={dps=842.4,level=61,duration=240,packed="9830=2204;9896=1932;1=1918;9904=1277;10610=516;22829=507;15851=45;9850=25"}
P.starSources["2-8-7"]={dps=1050.1,level=63,duration=130,packed="1=2657;9830=2541;9896=1956;9904=1534;10610=719;22829=700;9867=149;13241=88;1269282=65;15851=49;9850=44"}
P.starSources["2-8-8"]={dps=1225.5,level=63,duration=77,packed="9830=2886;1=2810;9896=1912;9904=1817;22829=1649;10610=810;9867=269;13241=92;15851=10"}
P.starSources["2-8-9"]={dps=844.3,level=63,duration=133,packed="9830=2179;1=1872;9896=1840;9904=1428;10610=661;22829=310;9850=57;13241=55;15851=41;9867=1"}
P.starSources["2-8-10"]={dps=1049.3,level=63,duration=111,packed="1=2627;9830=2484;9896=1836;9904=1563;22829=991;10610=820;13241=80;9867=79;15851=14"}
P.starSources["2-8-11"]={dps=980.0,level=63,duration=163,packed="1=2457;9830=2243;9896=1885;9904=1260;22829=836;10610=493;1269282=322;13241=185;9867=53;15851=43;9850=23"}
P.starSources["2-8-12"]={dps=1362.2,level=63,duration=137,packed="9830=3964;1=3569;9896=2339;9904=1620;10610=1033;22829=779;13241=273;9850=46"}
P.starSources["2-8-13"]={dps=1195.2,level=64,duration=164,packed="1=3297;9830=2887;9896=1888;9904=1688;22829=1070;10610=853;13241=76;9867=66;9658=64;8873=36;1269282=27"}
P.starSources["2-9-1"]={dps=1318.8,level=64,duration=112,packed="-883=3349;75=2281;1279715=1666;13555=1377;2643=1240;-1293248=724;14315=571;13241=460;20904=451;1978=246;1334709=218;14287=173;1293527=171;1=116;14301=97;10610=48"}
P.starSources["2-9-2"]={dps=966.2,level=64,duration=139,packed="-883=3329;75=2620;13555=1258;20904=888;-1293248=720;14287=210;2643=189;1293527=177;1=128;1334709=77;14315=67"}
P.starSources["2-9-3"]={dps=836.7,level=64,duration=97,packed="75=2582;1=2454;13555=1007;20904=745;-1293248=597;3009=406;1293527=195;14287=143;2643=120;17261=63;10610=55"}
P.starSources["2-9-4"]={dps=976,level=64,duration=127,packed="1=2800;75=2200;13555=1092;-1293248=761;3009=549;14315=454;20904=408;1279715=290;14287=271;2643=189;19434=188;1293527=173;13241=102;17261=92;14301=86;1334709=53;2973=52"}
P.starSources["2-9-5"]={dps=1164.3,level=64,duration=87,packed="-883=4344;75=3293;20904=1271;13555=1000;-1293248=764;14287=323;1293527=205;2643=123;14301=123;1=85;10610=59;23063=52"}
P.starSources["2-9-6"]={dps=973.1,level=64,duration=143,packed="-883=3485;75=2340;13555=1158;2643=598;-1293248=574;20904=531;1279715=202;13241=173;14287=165;1293527=165;14315=140;14301=76;1334709=47;1978=41;19434=36"}
P.starSources["2-9-7"]={dps=1032,level=64,duration=164,packed="-883=2829;75=2584;13555=1653;2643=1054;-1293248=682;20904=367;14287=305;1293527=250;1=227;14315=100;1334709=72;14301=72;23063=61;19434=34;10610=29"}
P.starSources["2-9-8"]={dps=1111.7,level=64,duration=94,packed="-883=3677;75=3240;13555=906;-1293248=886;20904=808;14287=363;2643=344;14301=262;1293527=244;1=232;19434=127;10373=27"}
P.starSources["2-9-9"]={dps=1052.1,level=64,duration=178,packed="-883=3601;75=2614;2643=1262;13555=990;-1293248=772;1279715=328;1978=303;20904=243;1293527=175;23063=93;14287=73;14315=24;10610=23;1=18;1334709=2"}
P.starSources["2-9-10"]={dps=994,level=64,duration=130,packed="75=2901;1=2698;13555=1040;20904=851;-1293248=817;3009=539;14287=331;14301=183;1293527=183;2643=173;17261=135;23063=68;10373=22"}
P.starSources["2-9-11"]={dps=1158.4,level=62,duration=296,packed="75=2167;-883=2079;1279715=1533;13555=1110;2643=1060;14315=910;1978=857;-1293248=481;1334709=453;23063=413;13241=178;1293527=124;20904=114;1=49;14287=46;11771=8;2973=4"}
P.starSources["2-9-12"]={dps=1187.2,level=64,duration=170,packed="75=3812;1=2068;20904=1547;1279715=1334;13555=1019;-1293248=921;3009=622;14287=262;1293527=253;17261=32"}
P.starSources["2-9-13"]={dps=1160.7,level=64,duration=209,packed="1=3120;75=3046;13555=1195;2643=1093;-1293248=921;3009=652;20904=645;14287=271;1293527=198;1978=195;14301=188;17261=43;10610=27;10373=12"}
P.starSources["2-18-1"]={dps=1176.1,level=62,duration=227,packed="1279949=5474;10181=2434;10161=2067;1240047=1005;10274=306;13241=237;1302309=144;10230=95;1=0"}
P.starSources["2-18-2"]={dps=929.4,level=63,duration=116,packed="10181=5908;10161=2887;1240047=323;13241=92;10199=84"}
P.starSources["2-18-3"]={dps=645.9,level=62,duration=173,packed="10181=4285;10161=1455;1240047=619;10199=58;13241=42"}
P.starSources["2-18-4"]={dps=814.3,level=61,duration=274,packed="10181=2741;1279949=2058;10161=1147;10274=782;1240047=618;10202=225;1239700=165;10216=164;13241=142;1279990=101"}
P.starSources["2-18-5"]={dps=813.2,level=63,duration=96,packed="10181=5329;10161=2186;10199=281;1240047=268;13241=68"}
P.starSources["2-18-6"]={dps=666.6,level=62,duration=173,packed="10181=3699;10161=1311;1240047=1123;1279949=499;10230=33"}
P.starSources["2-18-7"]={dps=751.9,level=62,duration=176,packed="10181=4618;10161=1952;1240047=862;13241=88"}
P.starSources["2-18-8"]={dps=825.6,level=63,duration=123,packed="10181=5250;10161=1988;1240047=1018"}
P.starSources["2-18-9"]={dps=734.5,level=63,duration=185,packed="10181=2565;1279949=2343;10161=1589;1240047=768;13241=67;10230=13"}
P.starSources["2-18-10"]={dps=694.6,level=63,duration=147,packed="10181=4419;10161=1756;1240047=771"}
P.starSources["2-18-11"]={dps=2453.2,level=63,duration=227,packed="1279949=17074;10161=5509;1240047=801;10181=357;10202=310;1302309=225;10230=214;10199=41"}
P.starSources["2-18-12"]={dps=809.7,level=63,duration=202,packed="10181=5259;1279949=1375;10161=693;1240047=587;10202=130;10199=54"}
P.starSources["2-18-13"]={dps=794.1,level=63,duration=236,packed="10181=5673;10161=2015;1240047=218;10199=35"}
P.starSources["2-10-1"]={dps=1175.2,level=64,duration=114,packed="18809=2404;10199=1998;10151=1154;13021=984;10274=969;412545=919;1239700=755;10202=723;10207=536;13241=521;10161=488;10216=203;1279990=97"}
P.starSources["2-10-2"]={dps=934,level=62,duration=101,packed="18809=2368;10199=2187;10207=1746;10274=1233;412545=789;1239700=548;13021=232;13241=128;10202=109"}
P.starSources["2-10-3"]={dps=904.2,level=64,duration=85,packed="18809=2588;10199=2072;10274=1174;10207=977;412545=861;10151=713;1239700=655"}
P.starSources["2-10-4"]={dps=972.3,level=62,duration=107,packed="18809=2628;10207=2189;10199=2163;412545=892;1239700=565;10274=415;10202=385;13021=316;13241=169"}
P.starSources["2-10-5"]={dps=1033.1,level=64,duration=70,packed="10151=2584;18809=2408;10199=1833;10274=1157;412545=973;10207=754;1239700=622"}
P.starSources["2-10-6"]={dps=860.3,level=64,duration=136,packed="10151=1986;10199=1854;18809=1713;412545=840;1239700=583;13021=573;10274=561;10207=369;13241=96;10202=28"}
P.starSources["2-10-7"]={dps=969.1,level=65,duration=153,packed="18809=2444;10199=2157;10151=1854;412545=908;1239700=765;10274=723;10207=613;13021=137;13241=90"}
P.starSources["2-10-8"]={dps=1090.4,level=64,duration=86,packed="18809=2604;10151=2377;10199=2345;412545=1276;10207=938;1239700=758;10274=607"}
P.starSources["2-10-9"]={dps=919,level=64,duration=139,packed="18809=2017;10151=1819;10199=1808;412545=794;13021=589;10207=567;1239700=518;10274=492;13241=313;10161=169;10202=103"}
P.starSources["2-10-10"]={dps=1010.9,level=64,duration=118,packed="18809=2749;10151=2170;10199=2117;412545=1120;10274=694;10207=666;1239700=470;13021=73;1302309=51"}
P.starSources["2-10-11"]={dps=1806.4,level=62,duration=159,packed="10216=4840;1279990=2892;10202=1750;10161=1658;412545=1252;10199=1240;13021=1240;18809=1208;10207=495;17283=357;13241=324;1302309=303;1279949=303;1239700=150;10274=50"}
P.starSources["2-10-12"]={dps=1082.8,level=62,duration=162,packed="10207=2407;18809=2266;10199=2175;412545=839;13021=821;1239700=629;10274=543;10202=317;10216=274;1302309=224;10161=159;13241=102;1279990=71"}
P.starSources["2-10-13"]={dps=1036.8,level=64,duration=187,packed="10199=2198;18809=2165;10151=2098;10274=965;412545=845;1239700=665;10207=519;13021=502;1302309=201;10161=124;13241=86"}
P.starSources["2-4-1"]={dps=1224.6,level=63,duration=106,packed="75=3645;1279715=1828;14287=1650;13555=1215;20904=1065;2643=830;14315=659;1310786=582;1334709=383;27655=159;10610=116;14266=112"}
P.starSources["2-4-2"]={dps=1048.1,level=65,duration=85,packed="75=3710;-883=1837;20904=1229;13555=1025;1310786=679;-1312637=630;14287=509;27655=255;2643=170;14301=151;1293527=133;1269282=78;1=74"}
P.starSources["2-4-3"]={dps=869.1,level=65,duration=74,packed="75=3052;-883=1435;13555=1119;20904=981;1310786=756;14287=608;-1312637=513;2643=84;1293527=75;1269282=67"}
P.starSources["2-4-4"]={dps=1025.5,level=65,duration=83,packed="75=4049;-883=1836;13555=1179;20904=1165;14287=662;-1312637=577;1310786=370;2643=239;1293527=94;1269282=85"}
P.starSources["2-4-5"]={dps=1008.5,level=65,duration=55,packed="75=3730;-883=1767;20904=1386;13555=928;-1312637=807;1310786=530;14287=504;27655=179;1293527=171;1269282=83"}
P.starSources["2-4-6"]={dps=849.4,level=66,duration=108,packed="75=2657;-883=1566;20904=1155;13555=1143;14287=574;2643=549;-1312637=392;1269282=148;1293527=103;1310786=80;27655=61;14266=33;1=30;14268=3"}
P.starSources["2-4-7"]={dps=1099.9,level=65,duration=116,packed="75=4095;-883=1792;13555=1768;2643=1066;-1312637=697;20904=672;14287=362;1310786=260;1293527=160;27655=85;1269282=43"}
P.starSources["2-4-8"]={dps=1277.1,level=65,duration=61,packed="75=5103;-883=2085;20904=2029;13555=1164;-1312637=946;1310786=780;14287=328;1293527=201;1269282=112;27655=23"}
P.starSources["2-4-9"]={dps=999.7,level=65,duration=107,packed="75=2984;-883=1808;13555=1471;2643=1464;-1312637=614;14287=489;20904=397;1334709=184;1269282=169;14315=146;1293527=138;27655=134"}
P.starSources["2-4-10"]={dps=1012.3,level=65,duration=104,packed="75=3316;-883=1793;20904=1661;13555=1220;-1312637=641;14287=571;1310786=479;2643=133;1293527=119;1269282=112;27655=78"}
P.starSources["2-4-11"]={dps=1286.0,level=66,duration=155,packed="13555=3421;75=2440;1279715=2232;2643=1871;14315=1279;1269282=603;1334709=401;14287=315;1310786=136;14266=112;27655=50"}
P.starSources["2-4-12"]={dps=1142.0,level=65,duration=145,packed="75=4876;20904=1937;14287=1686;13555=1324;1279715=827;1310786=500;2643=159;27655=111"}
P.starSources["2-4-13"]={dps=1235.0,level=65,duration=157,packed="75=4496;-883=2062;20904=1503;13555=1232;-1312637=810;2643=684;14287=664;1310786=449;1293527=224;27655=140;1269282=86"}
P.starSources["2-5-1"]={dps=1210.0,level=66,duration=99,packed="1=2722;11300=2618;1241586=1580;11337=1170;1241590=1018;11354=1017;10610=805;13241=500;1260198=187;27655=186;18833=101;15851=67;1329549=66;23687=65"}
P.starSources["2-5-2"]={dps=1149.8,level=66,duration=108,packed="11300=2728;1=2577;1241586=1593;1241590=1126;11337=1048;11354=915;10610=549;23687=306;13241=184;27655=158;23063=109;1329549=78;15851=55;18833=54;10301=16"}
P.starSources["2-5-3"]={dps=1011.6,level=66,duration=85,packed="11300=2580;1=2028;1241586=1414;11337=989;1241590=941;11354=908;10610=722;27655=165;1260198=146;1329549=84;13241=78;18833=47;15851=12"}
P.starSources["2-5-4"]={dps=1031.0,level=62,duration=112,packed="1=2262;11300=2251;1241586=1455;11337=1228;1241590=1099;11354=901;10610=448;27655=203;1260198=124;13241=100;1329549=75;18980=52;15851=46;23063=34;18833=30"}
P.starSources["2-5-5"]={dps=1193.7,level=65,duration=64,packed="11300=3164;1=2538;1241586=1713;11337=1180;1241590=997;11354=910;10610=766;1260198=193;13241=175;27655=141;1329549=63;15851=54;18833=43"}
P.starSources["2-5-6"]={dps=823.9,level=60,duration=360,packed="1=1994;11300=1821;1241586=1124;11337=833;11354=767;1241590=740;10610=228;1260198=160;27655=136;15851=83;13241=82;18833=72;1329549=62;23063=57;18980=48;1252554=24;10301=7"}
P.starSources["2-5-7"]={dps=1203.1,level=62,duration=138,packed="11300=3576;1=2219;1241586=1592;1241590=1253;11337=943;11354=897;10610=681;1260198=180;27655=155;23687=112;18833=108;1329549=91;13241=82;15851=59;18980=55;23063=30"}
P.starSources["2-5-8"]={dps=1120.1,level=66,duration=90,packed="1=2657;11300=2380;1241586=1551;11337=1070;1241590=946;11354=873;10610=650;23687=310;27655=244;1260198=173;18833=98;1329549=84;13241=78;23063=51;15851=36"}
P.starSources["2-5-9"]={dps=923.8,level=66,duration=156,packed="1=2356;11300=1956;1241586=1321;1241590=843;11337=816;11354=724;10610=608;1260198=178;27655=138;13241=90;18833=86;1329549=66;23063=36;15851=20"}
P.starSources["2-5-10"]={dps=1104.7,level=66,duration=117,packed="1=2628;11300=2626;1241586=1451;11337=1111;1241590=1052;11354=964;10610=604;1260198=186;27655=107;13241=95;1329549=91;15851=58;18833=39;23063=32"}
P.starSources["2-5-11"]={dps=1096.3,level=61,duration=259,packed="11300=2520;1=2390;1241586=1276;11337=1004;11354=974;1241590=841;10610=612;13241=424;27655=261;1260198=161;15851=157;23063=154;1329549=68;18980=60;18833=54;1769=9"}
P.starSources["2-5-12"]={dps=1293.8,level=65,duration=165,packed="11300=3362;1=3233;1241586=1772;11337=1134;11354=1077;1241590=1070;10610=703;13241=216;27655=144;23063=96;1329549=85;18833=44"}
P.starSources["2-5-13"]={dps=1196.8,level=66,duration=176,packed="1=2956;11300=2797;1241586=1571;1241590=1149;11337=983;11354=960;10610=811;1260198=194;27655=173;18833=144;1329549=102;23063=73;15851=54"}
P.starSources["2-11-1"]={dps=1220.1,level=65,duration=105,packed="1325758=3077;1=2206;16511=1964;11275=1247;11290=1076;10610=676;11354=578;1300240=436;11300=395;13241=152;11337=139;14278=121;1329549=80;15851=54"}
P.starSources["2-11-2"]={dps=1172.9,level=66,duration=94,packed="1325758=2727;1=2070;16511=2053;11275=1025;11290=1018;10610=801;11354=760;23687=402;11337=255;27655=204;13241=149;11300=127;14278=88;1329549=50"}
P.starSources["2-11-3"]={dps=991.6,level=65,duration=76,packed="1325758=2417;16511=1736;1=1709;11290=1024;11275=946;10610=567;11354=565;11300=270;14278=195;27655=188;11337=169;13241=74;1329549=57"}
P.starSources["2-11-4"]={dps=1148.6,level=65,duration=101,packed="1325758=3000;1=2115;16511=1924;11275=1175;11290=1035;11354=680;10610=536;11300=311;11337=236;27655=218;14278=115;1329549=72;13241=68"}
P.starSources["2-11-5"]={dps=1315.7,level=66,duration=62,packed="1325758=3636;1=2289;16511=2198;11290=1232;11275=1215;10610=1096;11354=695;11300=192;27655=128;11337=125;13241=105;23687=101;14278=65;1329549=60;15851=22"}
P.starSources["2-11-6"]={dps=910.0,level=61,duration=222,packed="1325758=2202;1=1802;16511=1438;11275=873;11290=819;10610=670;11354=513;11300=318;14278=149;11337=126;1329549=60;23063=51;15851=48;13241=31"}
P.starSources["2-11-7"]={dps=1251.0,level=65,duration=111,packed="1325758=3031;1=2351;16511=2281;11275=1187;11290=1124;10610=945;11354=742;11337=297;23687=196;14278=93;1329549=81;23063=77;13241=68;15851=35"}
P.starSources["2-11-8"]={dps=1416.2,level=65,duration=64,packed="1325758=3629;1=3126;16511=2613;11275=1429;10610=1067;11290=1031;11354=740;11337=210;11300=131;13241=95;1329549=92"}
P.starSources["2-11-9"]={dps=996.5,level=65,duration=167,packed="1325758=2243;1=1992;16511=1407;11275=1058;11290=1024;10610=909;11354=601;11337=168;14278=158;23063=156;11300=147;1329549=61;13241=40"}
P.starSources["2-11-10"]={dps=1189.2,level=65,duration=102,packed="1325758=3167;1=2077;16511=1909;11290=1277;11275=1270;10610=821;11354=748;11337=201;14278=121;11300=106;1329549=66;13241=59;23063=38;15851=31"}
P.starSources["2-11-11"]={dps=1122.6,level=65,duration=125,packed="1325758=2588;1=2404;16511=1657;11275=1111;11290=995;10610=923;11354=774;14278=203;13241=165;23063=133;11337=116;11300=95;1329549=59;1766=3"}
P.starSources["2-11-12"]={dps=1440.4,level=65,duration=124,packed="1325758=3448;1=3038;16511=2193;11275=1581;11290=1132;10610=1105;11354=861;11300=289;11337=257;13241=252;14278=137;1329549=70;23063=40"}
P.starSources["2-11-13"]={dps=1307.0,level=65,duration=162,packed="1325758=3532;1=2484;16511=2069;11275=1233;11290=1148;10610=1037;11354=734;11337=257;14278=186;11300=163;1329549=83;23063=73;15851=40;13241=32"}
P.starSources["2-13-1"]={dps=1431.1,level=63,duration=100,packed="10202=6186;1239700=2099;1326082=1740;10274=1625;10199=743;13241=656;18809=534;10216=477;1279990=142;412545=110"}
P.starSources["2-13-2"]={dps=1181.3,level=63,duration=82,packed="1239700=3350;10274=2556;1326082=2462;10199=1477;18809=1317;412545=342;13241=157;1302309=152"}
P.starSources["2-13-3"]={dps=944.3,level=63,duration=80,packed="1239700=3009;1326082=2244;10274=1965;10199=1066;18809=918;412545=240"}
P.starSources["2-13-4"]={dps=1073.7,level=63,duration=107,packed="10274=2446;1239700=2215;10202=1860;1326082=1804;10199=1127;18809=794;13241=359;412545=131"}
P.starSources["2-13-5"]={dps=1208.2,level=63,duration=61,packed="10274=4050;1326082=2973;1239700=2400;10199=1544;18809=841;412545=276"}
P.starSources["2-13-6"]={dps=955.0,level=63,duration=110,packed="1239700=2098;1326082=2065;10274=1677;10199=1304;18809=988;10202=951;13241=263;412545=205"}
P.starSources["2-13-7"]={dps=1004.0,level=63,duration=120,packed="10274=2964;1239700=2224;1326082=1967;10199=1350;18809=1100;412545=303;1302309=132"}
P.starSources["2-13-8"]={dps=996.7,level=63,duration=67,packed="1239700=2845;10274=2681;1326082=1875;10199=1423;18809=826;412545=199;1302309=118"}
P.starSources["2-13-9"]={dps=948.7,level=63,duration=162,packed="10202=2119;10274=1918;1326082=1719;10199=1145;1239700=1085;18809=842;10207=267;412545=197;13241=195"}
P.starSources["2-13-10"]={dps=993.6,level=63,duration=109,packed="10274=3005;1239700=2388;1326082=2359;10199=1157;18809=759;412545=127;13241=82;10207=60"}
P.starSources["2-13-11"]={dps=1448.6,level=63,duration=173,packed="10202=6802;10274=1389;1326082=1097;1239700=1057;10216=946;10199=863;18809=763;1279990=591;1302309=331;13241=274;412545=204;10207=94;133=74"}
P.starSources["2-13-12"]={dps=1214.1,level=65,duration=144,packed="1239700=2965;10274=2919;10202=2891;1326082=1474;10199=904;18809=660;13241=241;412545=87"}
P.starSources["2-13-13"]={dps=978.5,level=63,duration=166,packed="10274=2278;1239700=1868;1326082=1680;10199=1531;18809=1186;10202=633;13241=297;412545=197;1302309=115"}
P.starSources["2-7-1"]={dps=1431.5,level=65,duration=88,packed="408428=3423;10581=2092;1=1578;439440=1511;10414=1417;15208=1281;10610=700;13241=663;10448=554;17364=495;1306622=245;23687=86;26367=78;27655=58;350026=58;15851=45;10301=31"}
P.starSources["2-7-2"]={dps=1344.7,level=64,duration=94,packed="1=2253;408428=2037;439440=1419;15208=1384;10581=1328;10414=1166;10448=1078;17364=812;1306622=743;10610=574;23687=226;13241=126;27655=109;23063=101;350026=35;10301=31;15851=26"}
P.starSources["2-7-3"]={dps=992.5,level=65,duration=69,packed="1=2142;439440=2128;15208=1658;10414=1176;17364=551;10448=523;408428=461;10610=406;10581=395;1306622=317;13241=78;350026=43;26367=36;15851=11"}
P.starSources["2-7-4"]={dps=1058.8,level=64,duration=104,packed="1=1734;10414=1371;439440=1338;15208=1093;408428=1070;10610=788;1306622=715;10581=666;17364=661;10448=642;13241=346;23687=109;350026=35;15851=21"}
P.starSources["2-7-5"]={dps=1059.2,level=64,duration=58,packed="1=2429;15208=1602;10414=1580;439440=1162;17364=813;1306622=685;10448=620;408428=601;10581=547;10610=431;26367=90;350026=31"}
P.starSources["2-7-6"]={dps=1025.5,level=63,duration=215,packed="1=1860;439440=1663;15208=1384;10414=1129;10448=785;17364=734;10610=712;408428=663;10581=361;1306622=200;350026=192;27655=125;23687=115;-10438=104;23063=104;15851=64;26367=31;13241=29"}
P.starSources["2-7-7"]={dps=1133.3,level=63,duration=204,packed="439440=1946;1=1875;15208=1537;10414=1096;10448=1021;408428=931;10581=633;17364=631;10610=344;15851=297;1306622=243;350026=231;27655=152;-10438=87;13241=86;23687=86;26367=71;23063=58;10301=8"}
P.starSources["2-7-8"]={dps=1011.4,level=65,duration=71,packed="439440=2001;1=1677;10414=1244;15208=1169;17364=822;10610=783;10448=628;408428=610;10581=549;27655=251;1306622=192;13241=109;350026=71;15851=9"}
P.starSources["2-7-9"]={dps=990.9,level=65,duration=135,packed="1=1748;408428=1410;439440=1209;15208=1196;10581=1010;10414=791;10448=771;17364=596;10610=464;13241=195;1306622=188;27655=125;23687=49;26367=47;15851=47;-10438=26;350026=24;10301=12"}
P.starSources["2-7-10"]={dps=937.0,level=64,duration=118,packed="1=1939;439440=1557;15208=1353;10414=1156;17364=697;10448=673;10610=520;408428=442;10581=262;23687=228;27655=158;1306622=158;-10438=103;13241=47;15851=42;350026=38"}
P.starSources["2-7-11"]={dps=1797.4,level=64,duration=146,packed="408428=4733;10581=3705;1=1980;10448=1595;439440=1538;15208=1280;17364=760;10610=739;23063=365;1306622=288;10414=245;13241=239;27655=224;23687=138;15851=82;350026=53;10301=12"}
P.starSources["2-7-12"]={dps=1462.3,level=65,duration=144,packed="1=2820;439440=2515;10414=1601;15208=1524;408428=1369;10610=1040;10581=916;17364=901;10448=683;1306622=511;27655=285;13241=217;23687=196;26367=46"}
P.starSources["2-7-13"]={dps=1118.8,level=65,duration=169,packed="1=2389;439440=1786;15208=1498;10414=1411;17364=863;10610=720;10448=676;408428=565;10581=459;-26067=262;27655=228;1306622=185;350026=46;26367=39;13241=35;15851=26"}
P.starSources["2-6-1"]={dps=1308.1,level=63,duration=134,packed="11713=3142;11682=2645;1316697=2645;11672=1982;-1122=1124;18881=591;22699=477;11661=358;1260198=118"}
P.starSources["2-6-2"]={dps=1137.5,level=62,duration=135,packed="11713=3690;11672=3546;1316697=2634;18881=1091;11661=396;1307288=9;10301=9"}
P.starSources["2-6-3"]={dps=860.7,level=63,duration=94,packed="1316697=2869;11713=2261;11672=2082;11661=640;18881=586;1260198=136;1307288=33"}
P.starSources["2-6-4"]={dps=990.2,level=62,duration=143,packed="1316697=3706;11713=2651;11672=2290;18881=751;11661=284;1307288=101;17926=63;1260198=55"}
P.starSources["2-6-5"]={dps=1127.1,level=62,duration=77,packed="1316697=3986;11713=2857;11672=2353;11661=1244;18881=770;1260198=60"}
P.starSources["2-6-6"]={dps=906.2,level=63,duration=173,packed="11672=3056;11713=2535;1316697=2164;18881=595;11661=547;1260198=124;1307288=40"}
P.starSources["2-6-7"]={dps=1041.2,level=63,duration=153,packed="11672=2868;11713=2760;1316697=2712;18881=885;11661=595;603=473;1260198=85;1307288=35"}
P.starSources["2-6-8"]={dps=935.2,level=63,duration=101,packed="1316697=3097;11713=2409;11672=2061;11661=966;18881=653;17926=90;1260198=53;1307288=23"}
P.starSources["2-6-9"]={dps=943.7,level=63,duration=167,packed="11672=3366;11713=2782;1316697=1361;11682=601;18881=484;603=448;11661=255;1260198=113;1307288=28"}
P.starSources["2-6-10"]={dps=1039.6,level=63,duration=134,packed="1316697=3142;11713=2521;11672=2191;-1122=1130;18881=674;11661=607;1260198=121;1307288=10"}
P.starSources["2-6-11"]={dps=1659.3,level=62,duration=256,packed="11682=11830;11713=3364;11672=759;1269282=340;603=230;1260198=62;1307288=8"}
P.starSources["2-6-12"]={dps=1090.7,level=63,duration=186,packed="1316697=3549;11713=3078;11672=2423;18881=753;11682=597;11661=484;10610=13;1307288=7;1=2"}
P.starSources["2-6-13"]={dps=914.9,level=62,duration=247,packed="11713=2952;11672=2626;1316697=2020;18881=601;11661=485;11682=200;1260198=116;1269282=105;1307288=44"}
P.starSources["2-3-1"]={dps=1174.0,level=62,duration=119,packed="1=3619;11294=2060;11300=1104;11354=1002;10610=974;1230700=799;11337=675;1300240=399;13241=321;1329549=235;1252554=171;11290=108;23063=101;15851=94;1306684=57;11351=23"}
P.starSources["2-3-2"]={dps=981.5,level=62,duration=140,packed="1=3067;11294=2049;11354=995;11300=945;1230700=782;11337=765;10610=577;27655=203;1329549=132;1306683=122;11290=92;15851=45;1307696=41"}
P.starSources["2-3-3"]={dps=960.4,level=62,duration=138,packed="1=3246;11294=2165;11300=1278;10610=1244;11354=718;11337=587;1329549=191;11290=69;17291=44;1307696=40;15851=21"}
P.starSources["2-3-4"]={dps=840.0,level=63,duration=124,packed="1=2652;11294=1931;11354=922;11300=898;11337=591;10610=573;13241=195;27655=193;11290=131;1329549=107;1306683=94;1307696=42;17291=40;15851=25;1769=5"}
P.starSources["2-3-5"]={dps=985.0,level=63,duration=74,packed="1=3497;11294=2433;11354=1037;11300=1016;11337=770;10610=433;1329549=200;11290=127;1306683=91;23063=88;13241=71;11351=37;1307696=25;15851=24"}
P.starSources["2-3-6"]={dps=890.7,level=62,duration=164,packed="1=2803;11294=1985;11300=1134;10610=818;11337=751;11354=722;27655=212;1329549=159;1230700=124;11290=78;1307696=54;1306683=42;15851=26"}
P.starSources["2-3-7"]={dps=1185.8,level=63,duration=155,packed="1=3889;11294=2423;11300=1091;11354=1063;10610=937;1230700=826;11337=767;1329549=180;1307696=172;27655=153;23063=91;11290=82;13241=74;1306683=67;15851=45"}
P.starSources["2-3-8"]={dps=1190.8,level=63,duration=88,packed="1=4346;11294=2783;11300=1369;10610=1287;11354=906;11337=636;1329549=268;11290=130;13241=85;23063=72;15851=25"}
P.starSources["2-3-9"]={dps=1035.0,level=63,duration=149,packed="1=3357;11294=2196;11300=965;11354=850;10610=841;1230700=600;11337=529;13241=248;1329549=225;23063=170;1306684=144;11290=89;15851=77;11351=60"}
P.starSources["2-3-10"]={dps=971.1,level=62,duration=145,packed="1=3203;11294=2242;11300=1117;11354=1007;10610=964;11337=913;1329549=166;15851=58;1306683=20;1307696=20"}
P.starSources["2-3-11"]={dps=1151.9,level=64,duration=192,packed="1=3499;11294=1897;1230700=1116;11354=1091;10610=804;11300=769;11337=728;23063=468;11351=254;1329549=239;27655=204;15851=197;11290=144;1306684=80;1769=28"}
P.starSources["2-3-12"]={dps=1092.5,level=62,duration=193,packed="1=3845;11294=2455;10610=1000;11354=992;11300=938;11337=892;27655=230;1329549=193;1307696=147;1306683=127;1230700=90;15851=17"}
P.starSources["2-3-13"]={dps=1147.2,level=64,duration=210,packed="1=3974;11294=2712;11300=1284;11354=1021;10610=936;11337=742;1329549=237;27655=232;1306684=140;11290=52;23063=44;13241=38;15851=31;11351=28"}
P.starSources["2-12-1"]={dps=1346.3,level=64,duration=129,packed="10605=3916;15208=3221;408428=2451;10581=2121;10448=851;408484=560;408477=205;10414=73;26363=65"}
P.starSources["2-12-2"]={dps=1116.2,level=64,duration=125,packed="10605=4322;15208=3267;10581=1122;10448=905;408477=755;408484=371;10414=233;1269282=67;26363=65;10444=26;-10438=24;1=4"}
P.starSources["2-12-3"]={dps=813.5,level=64,duration=166,packed="15208=4195;10605=1416;408477=819;10448=813;408484=314;-10438=259;10414=238;26363=80"}
P.starSources["2-12-4"]={dps=901.9,level=64,duration=114,packed="15208=4259;10605=2517;408477=580;10448=506;408428=470;10581=327;10414=167;26363=110;-10438=83"}
P.starSources["2-12-5"]={dps=991.3,level=64,duration=74,packed="15208=6463;10605=1120;10448=965;408477=874;-10438=267;10414=134;408484=91"}
P.starSources["2-12-6"]={dps=776.9,level=63,duration=404,packed="15208=3011;10605=2526;10448=796;408477=326;408484=324;-10438=209;10414=208;408428=188;10581=154;26363=28"}
P.starSources["2-12-7"]={dps=1020.9,level=64,duration=172,packed="15208=4469;10605=2974;10448=1150;408477=539;408484=450;10581=246;-10438=203;10414=128;26363=50"}
P.starSources["2-12-8"]={dps=819.3,level=64,duration=121,packed="15208=5118;10605=1373;10448=713;408477=434;10414=306;-10438=145;408484=104"}
P.starSources["2-12-9"]={dps=941.8,level=64,duration=177,packed="15208=3702;10605=2349;10448=751;408477=714;10581=558;408484=550;408428=427;1269282=157;-10438=139;10414=49;26363=21;9910=1"}
P.starSources["2-12-10"]={dps=804.4,level=64,duration=151,packed="15208=5254;10605=950;408477=790;10448=647;-10438=235;10414=138;26363=30"}
P.starSources["2-12-11"]={dps=1618.2,level=64,duration=229,packed="408428=4552;10605=4444;10581=4256;15208=1685;408484=505;10448=331;408477=326;26363=46;10444=25;10610=8;1=2"}
P.starSources["2-12-12"]={dps=1156.7,level=64,duration=199,packed="15208=4085;10605=3170;408428=1209;10581=1159;10448=904;408477=583;408484=232;10414=206;26363=21"}
P.starSources["2-12-13"]={dps=887.2,level=64,duration=267,packed="15208=4949;10605=1384;10448=820;408477=738;10581=405;408428=220;-10438=207;10414=103;26363=45"}
P.starSources["2-17-1"]={dps=1389.6,level=61,duration=130,packed="20569=2402;1=2384;1680=1722;10610=1319;20647=1315;23894=1213;462891=937;11567=623;412613=575;13241=400;11585=333;27655=312;23063=125;11574=120;1310222=60;1306683=56"}
P.starSources["2-17-2"]={dps=1434.0,level=61,duration=103,packed="20569=3081;1=2939;1680=1686;10610=1410;23894=1223;20647=1013;462891=800;412613=636;27655=298;11574=280;1306683=270;11585=240;11567=170;1310222=134;23063=75;15851=64;9910=19"}
P.starSources["2-17-3"]={dps=809.7,level=60,duration=165,packed="1=2162;11567=1312;23894=1008;10610=827;20647=762;1680=598;11585=423;462891=284;412613=277;11574=144;27655=141;1310222=72;13241=48;15851=20;1306683=15;7373=3"}
P.starSources["2-17-4"]={dps=1237.6,level=62,duration=105,packed="20647=3314;1=3052;10610=1657;11567=1402;23894=615;412613=489;1680=399;27655=328;1306683=263;11585=236;462891=222;11574=158;1310222=110;13241=77;15851=40;7373=14"}
P.starSources["2-17-5"]={dps=1304.3,level=62,duration=67,packed="1=3012;11567=2393;20647=1629;23894=1336;10610=1328;1680=788;11585=695;412613=546;462891=390;11574=267;1306683=199;1310222=178;27655=123;13241=94;15851=37;7373=25"}
P.starSources["2-17-6"]={dps=967.5,level=61,duration=150,packed="1=1961;11567=1271;10610=1133;20647=1126;23894=1015;1680=708;20569=625;462891=392;412613=338;11585=297;27655=224;13241=206;1310222=128;1306683=112;11574=78;15851=52;7373=10"}
P.starSources["2-17-7"]={dps=1306.9,level=61,duration=142,packed="1=2950;20569=2101;10610=1307;23894=1271;1680=1234;11567=1081;20647=809;462891=594;412613=550;11585=296;27655=235;1310222=231;11574=229;23063=83;1306683=51;13241=46"}
P.starSources["2-17-8"]={dps=1173.9,level=62,duration=82,packed="1=3244;23894=1619;20647=1611;11567=1443;10610=1105;1680=871;412613=481;11585=349;462891=270;1306683=209;11574=198;27655=130;1310222=105;13241=62;7373=41"}
P.starSources["2-17-9"]={dps=969.0,level=61,duration=269,packed="1=2301;20647=1323;20569=1030;10610=1023;1680=993;23894=709;11567=691;462891=543;412613=366;27655=190;11574=176;11585=156;13241=119;402927=36;23063=34"}
P.starSources["2-17-10"]={dps=991.3,level=62,duration=123,packed="1=2578;11567=1417;20647=1320;23894=1260;10610=871;1680=559;11585=453;412613=422;462891=301;27655=255;11574=192;1310222=181;23063=52;15851=25;1306683=24;7373=3"}
P.starSources["2-17-11"]={dps=1358.1,level=62,duration=146,packed="20569=2982;1=2542;1680=1939;10610=1698;462891=1046;23894=862;412613=589;20647=521;11585=269;27655=231;1310222=185;13241=181;11574=163;23063=127;15851=125;1306683=121"}
P.starSources["2-17-12"]={dps=1279.4,level=61,duration=165,packed="1=3068;23894=1613;11567=1541;10610=1433;1680=935;20569=677;11585=579;20647=561;462891=493;412613=455;1310222=421;1306683=296;11574=260;27655=208;23063=205;13241=33;15851=18"}
P.starSources["2-17-13"]={dps=1105.1,level=62,duration=190,packed="1=2854;20647=1349;10610=1233;23894=1190;11567=1181;1680=695;11585=473;462891=467;412613=443;20569=297;27655=242;1310222=211;11574=161;1306683=131;15851=40;13241=39;23063=35;7373=12"}
P.starSources["2-15-1"]={dps=1117.8,level=62,duration=118,packed="1278759=4070;9876=2781;9835=2003;9912=1053;24977=920;1269282=352"}
P.starSources["2-15-2"]={dps=1047.3,level=62,duration=92,packed="9876=5361;9835=1986;24977=1700;9912=1426"}
P.starSources["2-15-3"]={dps=833.7,level=62,duration=90,packed="9876=4887;24977=1190;9912=1179;9835=1081"}
P.starSources["2-15-4"]={dps=872.1,level=62,duration=98,packed="9876=3803;1278759=1391;9835=1250;9912=1220;24977=1058"}
P.starSources["2-15-5"]={dps=1053.4,level=62,duration=63,packed="9876=6280;9835=1655;9912=1396;24977=1202"}
P.starSources["2-15-6"]={dps=768.7,level=61,duration=250,packed="9876=3248;9835=1953;9912=1191;24977=992;1278759=282;1269282=21"}
P.starSources["2-15-7"]={dps=869.4,level=62,duration=137,packed="9876=4114;9835=1828;24977=1788;9912=964"}
P.starSources["2-15-8"]={dps=826.7,level=62,duration=82,packed="9876=4524;9912=1439;9835=1249;24977=1056"}
P.starSources["2-15-9"]={dps=707.5,level=62,duration=213,packed="9835=2471;9876=1934;24977=1218;1278759=701;9912=651;1269282=67;9910=34"}
P.starSources["2-15-10"]={dps=847.6,level=62,duration=127,packed="9876=4864;9912=1330;24977=1190;9835=1092"}
P.starSources["2-15-11"]={dps=1916.8,level=61,duration=284,packed="1278759=17379;9835=747;24977=543;1269282=312;9912=173;9876=13"}
P.starSources["2-15-12"]={dps=969.5,level=62,duration=161,packed="9876=4912;24977=1253;9912=1223;9835=1177;1278759=1130"}
P.starSources["2-15-13"]={dps=791.2,level=62,duration=183,packed="9876=3465;9835=1768;24977=1498;9912=1182"}
P.starSources["2-1-1"]={dps=1238.0,level=61,duration=245,packed="11682=7358;17923=1314;-688=1134;11713=991;603=555;11668=530;11672=343;17924=150;10301=4"}
P.starSources["2-1-2"]={dps=918.4,level=63,duration=118,packed="17923=3621;-688=1739;11668=1161;17924=914;11672=755;603=536;11713=419;10301=27;1307288=10"}
P.starSources["2-1-3"]={dps=807.0,level=62,duration=146,packed="17923=3789;-688=1517;11668=923;11713=720;11672=684;17924=437"}
P.starSources["2-1-4"]={dps=889.8,level=63,duration=115,packed="17923=3022;-688=1798;11668=1028;11682=961;11672=768;603=534;11713=418;17924=337;1307288=31"}
P.starSources["2-1-5"]={dps=1199.6,level=63,duration=70,packed="17923=5953;-688=2024;11668=1362;17924=988;603=895;11672=760;1307288=15"}
P.starSources["2-1-6"]={dps=736.1,level=63,duration=155,packed="17923=2983;-688=1509;11668=905;11713=603;11672=585;17924=512;11682=210;6789=33;1307288=21"}
P.starSources["2-1-7"]={dps=879.3,level=63,duration=148,packed="17923=2879;-688=1548;11668=1362;11713=948;11672=923;17924=535;603=421;11661=159;1307288=14;10301=4"}
P.starSources["2-1-8"]={dps=873.0,level=63,duration=97,packed="17923=3821;-688=1789;11668=1204;11672=819;603=591;11713=257;17924=212;1307288=36"}
P.starSources["2-1-9"]={dps=802.0,level=63,duration=203,packed="17923=3906;-688=1449;11668=829;17924=684;11713=444;11672=367;603=314;1307288=27"}
P.starSources["2-1-10"]={dps=881.1,level=63,duration=137,packed="17923=3575;-688=1470;11668=1153;17924=893;11672=720;603=634;11713=339;1307288=28"}
P.starSources["2-1-11"]={dps=1337.3,level=63,duration=138,packed="11682=11385;-688=984;11713=492;603=397;11672=107;1307288=7"}
P.starSources["2-1-12"]={dps=1071.4,level=63,duration=183,packed="17923=3374;-688=2045;11682=1628;603=1271;11668=1214;11672=623;17924=316;11713=237;1307288=5"}
P.starSources["2-1-13"]={dps=880.4,level=61,duration=236,packed="17923=3506;-688=1591;11668=1360;17924=816;603=734;11672=617;11713=180"}
P.starSources["2-16-1"]={dps=1097.3,level=63,duration=117,packed="20424=1985;1=1879;1280349=1610;10610=1215;10333=1062;20966=966;25713=457;13241=428;15851=391;24239=370;350026=217;1306622=198;27655=97;1260198=85;1291099=13"}
P.starSources["2-16-2"]={dps=1151.3,level=63,duration=95,packed="20424=2233;1=1845;1280349=1423;1306622=1400;20966=1176;10333=1163;10610=922;25713=616;24239=349;27655=171;13241=149;1291099=27;10301=24;15851=15"}
P.starSources["2-16-3"]={dps=971.7,level=63,duration=135,packed="20424=2184;1=1593;20966=927;10333=894;10610=887;1280349=710;10314=535;1306622=484;25713=397;24239=279;350026=254;15851=148;20286=132;1260198=129;27655=107;13241=50;1291099=8"}
P.starSources["2-16-4"]={dps=924.8,level=63,duration=101,packed="1=1433;20424=1241;10610=999;20966=949;10333=898;10318=861;1280349=728;10314=601;24239=548;25713=307;1306622=204;13241=163;27655=119;1260198=100;20286=74;15851=22"}
P.starSources["2-16-5"]={dps=1010.5,level=63,duration=64,packed="20424=2337;1=1813;10610=1320;1280349=878;10333=773;20966=715;1306622=663;25713=580;24239=506;27655=163;1260198=119;20286=117;13241=82;15851=41"}
P.starSources["2-16-6"]={dps=995.5,level=63,duration=132,packed="20424=2059;1=1965;10610=1372;1280349=978;20966=922;10333=833;24239=478;25713=409;350026=237;1306622=219;13241=190;27655=112;1260198=94;15851=76;10301=11"}
P.starSources["2-16-7"]={dps=1056.8,level=63,duration=136,packed="20424=2520;1=1877;10610=1237;1280349=1137;10333=1070;20966=1047;24239=649;25713=419;1306622=290;27655=148;1260198=75;13241=48;15851=31;10301=21"}
P.starSources["2-16-8"]={dps=939.9,level=63,duration=81,packed="1=2019;20424=1939;10610=1221;20966=981;10333=846;1280349=695;24239=549;25713=545;1306622=250;1260198=125;27655=118;20286=96;15851=14"}
P.starSources["2-16-9"]={dps=840.5,level=63,duration=177,packed="20424=1760;1=1373;1280349=974;20966=843;10610=838;10333=734;24239=550;25713=413;1306622=267;350026=214;20286=162;27655=125;1260198=92;13241=56;10301=4"}
P.starSources["2-16-10"]={dps=950.9,level=63,duration=114,packed="20424=2076;1=2075;20966=1182;10333=1051;10610=868;1280349=781;25713=558;24239=378;1306622=175;27655=149;1260198=90;20286=69;13241=58"}
P.starSources["2-16-11"]={dps=1197.2,level=63,duration=227,packed="1280349=3455;1=1710;20424=1707;10610=1051;20966=1009;10333=781;25713=528;15851=475;1306622=384;24239=361;13241=166;27655=139;1260198=132;10301=43;20286=32"}
P.starSources["2-16-12"]={dps=1127.4,level=63,duration=169,packed="1=2349;20424=1991;1280349=1210;10610=1169;10333=1044;20966=1038;25713=802;1306622=671;24239=316;350026=297;20286=181;27655=155;13241=39;1291099=10"}
P.starSources["2-16-13"]={dps=1009.6,level=64,duration=185,packed="20424=2463;1=1697;10610=1681;20966=1097;10333=965;1280349=746;25713=447;24239=404;1306622=220;27655=178;1260198=114;20286=44;15851=40"}
P.starSources["2-19-1"]={dps=1053.0,level=62,duration=129,packed="11682=4255;1293813=2224;11668=1267;603=1228;18932=970;18871=521;17926=65"}
P.starSources["2-19-2"]={dps=925.7,level=62,duration=146,packed="1293813=4200;11668=1335;18932=1063;1243339=985;603=867;18871=715;11713=92"}
P.starSources["2-19-3"]={dps=764.9,level=62,duration=148,packed="1293813=3848;11668=1403;18932=1290;18871=524;11713=486;17924=97;603=0"}
P.starSources["2-19-4"]={dps=829.0,level=62,duration=151,packed="1293813=2876;11682=1707;11668=1152;18932=1073;603=869;18871=452;17924=106;17926=56"}
P.starSources["2-19-5"]={dps=914.3,level=62,duration=82,packed="1293813=5007;11668=1492;18932=949;603=763;18871=727;11713=205"}
P.starSources["2-19-6"]={dps=788.3,level=62,duration=171,packed="1293813=2655;11668=1232;11682=1120;-1122=1041;18932=846;11713=520;18871=469"}
P.starSources["2-19-7"]={dps=785.8,level=62,duration=172,packed="1293813=3475;11668=1378;603=865;18932=832;11713=477;18871=421;1243339=272;17924=92;17926=45"}
P.starSources["2-19-8"]={dps=843.3,level=62,duration=106,packed="1293813=4420;11668=1358;18932=1082;603=600;18871=499;11713=338;17924=136"}
P.starSources["2-19-9"]={dps=786.7,level=62,duration=188,packed="11682=2417;1293813=1953;11668=1333;18932=1043;18871=476;603=351;11713=140;1243339=118;17926=36"}
P.starSources["2-19-10"]={dps=900.6,level=62,duration=140,packed="1293813=4564;11668=1385;603=1135;18932=1079;18871=639;17924=139;11713=64"}
P.starSources["2-19-11"]={dps=1359.3,level=62,duration=144,packed="11682=10941;1243339=1287;603=787;18871=346;18932=117;11668=115"}
P.starSources["2-19-12"]={dps=1052.5,level=62,duration=200,packed="1293813=3747;11682=2409;11668=1510;603=1165;18932=1065;18871=628"}
P.starSources["2-19-13"]={dps=975.7,level=62,duration=249,packed="1293813=3878;11668=1487;18932=1304;-1122=1132;18871=516;11682=513;603=511;11713=364;22699=53"}
P.starSources["3-18-1"]={dps=1193.1,level=63,duration=427,packed="10202=4261;10161=3701;1279949=1598;10181=1292;10216=612;1279990=305;1260198=86;1240047=50;122=27"}
P.starSources["3-14-1"]={dps=1140.7,level=63,duration=620,packed="1279715=2671;14315=1659;75=1354;2643=1163;1334709=1140;13555=1054;14287=536;14266=459;20904=360;23063=281;1=198;10610=164;27655=125;13241=124;17407=45;14268=36;14271=26;1310536=11"}
P.starSources["3-11-1"]={dps=1014.1,level=63,duration=422,packed="1325758=2454;1=1880;16511=1489;11275=1068;11290=1014;10610=666;11354=594;14278=174;27655=169;11300=168;13241=134;11337=129;1252554=64;1329549=60;23063=47;11351=18;15851=11;10301=3"}
P.starSources["3-19-1"]={dps=1082.2,level=61,duration=336,packed="11682=6001;1293813=1981;11668=818;18932=667;18871=480;1243339=391;11713=258;603=179;17926=48"}
P.starSources["3-1-1"]={dps=1182.2,level=62,duration=662,packed="11682=7118;-688=1032;11668=855;17923=838;1282385=546;603=403;23063=319;11713=269;13241=234;17924=165;17926=27;11771=12;10610=3;1=1"}
P.starSources["3-10-1"]={dps=1245.8,level=63,duration=698,packed="10202=4613;18809=1359;10207=1296;10199=1003;412545=866;13021=855;1302309=657;1449=522;10216=490;1279990=354;120=253;1260198=79;122=78;133=34"}
P.starSources["3-4-1"]={dps=1068.9,level=63,duration=395,packed="1279715=2648;13555=2120;75=1685;14315=868;2643=759;14287=655;1334709=515;20904=512;1310786=299;13241=202;23063=157;27655=133;1=81;1978=20;9910=19;10610=13;14268=1"}
P.starSources["3-0-1"]={dps=970.6,level=63,duration=285,packed="10894=4227;18807=2287;10947=1393;19280=973;1309636=475;13241=290;23063=60"}
P.starSources["3-17-1"]={dps=1076.5,level=62,duration=292,packed="1=2241;1680=1383;20647=1374;10610=1115;23894=865;462891=752;11567=648;20569=628;412613=465;1305394=285;1310222=254;11585=234;27655=224;13241=123;23063=81;11574=48;402927=22;7373=11;11581=10;20615=2"}
P.starSources["3-6-1"]={dps=1056.8,level=62,duration=535,packed="11682=4392;11713=1812;11672=1551;1316697=1491;18881=571;13241=294;11661=293;603=129;17926=31;11700=5"}
P.starSources["3-13-1"]={dps=1891,level=63,duration=326,packed="10202=12918;1449=2474;1302309=1103;1239700=607;10199=529;1326082=500;18809=400;10274=163;412545=127;10230=45;133=42;1=0"}
P.starSources["3-3-1"]={dps=901.8,level=62,duration=328,packed="1=2948;11294=1996;11354=947;11300=894;10610=757;11337=651;1329549=157;1260198=135;27655=123;1230700=120;13241=84;11290=76;23063=69;11275=31;15851=30"}
P.starSources["3-9-1"]={dps=1176.4,level=64,duration=357,packed="1279715=3378;75=1608;1=1394;13555=947;2643=939;14315=765;1334709=720;-1293248=465;3009=342;23063=322;20904=204;1309005=168;1293527=151;13241=123;17261=97;27655=53;14266=52;14287=24;10610=11"}
P.starSources["3-5-1"]={dps=939.3,level=61,duration=374,packed="11300=2434;1=1952;1241586=1407;11354=876;1241590=814;11337=706;10610=561;27655=159;23687=129;11290=99;23063=84;1329549=55;18980=52;15851=34;13241=31"}
P.starSources["3-2-1"]={dps=1032.9,level=62,duration=465,packed="21553=1698;1=1592;10610=1233;1680=964;1310222=746;11585=704;12723=500;20569=499;1310200=468;11567=425;412613=418;20647=376;11574=277;27655=147;26654=102;13241=65;23063=57;15851=29;7373=24;402927=4;20615=2"}
P.starSources["3-16-1"]={dps=1026.2,level=63,duration=549,packed="1280349=3316;1=1477;20424=1271;10333=849;20966=765;24239=511;10610=434;25713=420;15851=285;13241=277;350026=234;20286=212;1307940=111;27655=100"}
P.starSources["3-7-1"]={dps=1197.6,level=61,duration=497,packed="408428=2780;10581=2445;1=1403;439440=1090;15208=1089;10448=619;10414=532;17364=495;10610=445;23063=353;10473=278;17407=123;27655=120;1265634=115;13241=45;-10438=18;26363=18;15851=9"}
P.starSources["3-8-1"]={dps=1095.8,level=62,duration=425,packed="1278759=7699;1=814;9830=796;9896=772;9904=574;10610=250;22829=53;10301=1;9910=0"}
P.starSources["3-15-1"]={dps=1362.7,level=61,duration=714,packed="1278759=10203;9876=1359;9835=799;24977=754;9912=512;1=0"}
P.starSources["3-12-1"]={dps=1001.6,level=62,duration=535,packed="15208=2995;10605=2074;408428=1672;10581=1614;408477=505;10448=341;1300240=237;408484=233;13241=159;23063=105;10414=70;-10438=11;1=2;9910=1"}
P.starSources["4-20-1"]={dps=712.3,level=65,duration=84,packed="1=1364;25902=909;20286=883;25713=832;1280349=659;10333=650;1239570=467;24239=215;1308463=213;1260198=175;10301=150;1306679=111;9910=91;11351=91;10610=80;23063=69;13241=67;16624=45;350026=35;15851=17"}
P.starSources["4-20-2"]={dps=1111.6,level=65,duration=92,packed="1280349=2332;1=1491;25713=1134;25902=836;1239570=815;20286=804;10301=776;11351=519;10333=400;13241=364;1306679=357;10610=309;23063=203;1260198=201;1308463=158;9910=147;16624=141;15851=89;350026=28;1291099=13"}
P.starSources["4-20-3"]={dps=814.9,level=65,duration=109,packed="1=1324;1280349=1135;1239570=838;25902=804;25713=738;10333=549;20286=467;10610=456;10301=268;1306679=204;11351=173;1260198=170;24239=165;9910=149;1308463=140;20418=131;13241=118;20414=88;23063=80;16624=80;350026=51;1291099=20"}
P.starSources["4-20-4"]={dps=876.1,level=65,duration=118,packed="1=1802;1280349=1299;25713=1298;25902=907;20286=894;1239570=589;10333=364;10301=252;1308463=235;11351=213;10610=202;13241=159;1306679=159;9910=137;24239=78;16624=61;350026=43;23063=36;15851=23;1291099=9"}
P.starSources["4-20-5"]={dps=638.4,level=65,duration=122,packed="1=1207;25902=855;1280349=596;1239570=488;10333=457;25713=456;20414=408;20418=346;20286=256;24239=236;1260198=182;1308463=172;10301=150;11351=128;10610=110;1306679=89;9910=84;350026=58;16624=49;23063=31;1291099=14;15851=11"}
P.starSources["4-20-6"]={dps=424.1,level=65,duration=137,packed="1=837;25902=621;25713=523;20286=481;10333=373;1239570=310;1280349=309;10301=109;1260198=109;10610=99;23063=77;1308463=72;11351=70;1306679=69;9910=58;20414=33;350026=32;16624=30;20418=15;15851=13"}
P.starSources["4-20-7"]={dps=998.8,level=65,duration=91,packed="1280349=1508;1=1139;25713=1031;1239570=966;25902=833;20286=815;10314=799;10301=600;10318=388;10333=364;1306679=304;9910=299;10610=187;11351=153;13241=130;16624=121;1260198=120;23063=103;15851=58;350026=44;1291099=25"}
P.starSources["4-20-8"]={dps=409.9,level=65,duration=235,packed="1=691;20286=545;25902=545;25713=501;1280349=491;10333=293;1239570=185;10610=146;10301=133;1260198=107;1308463=106;24239=73;9910=71;1306679=47;11351=41;350026=37;23063=25;13241=23;16624=18;15851=15;1291099=5"}
P.starSources["4-20-9"]={dps=902,level=65,duration=460,packed="1280349=1735;1=1221;20418=934;10333=728;20414=648;1239570=646;10314=487;10318=455;10301=292;10610=268;13241=239;1306679=217;11351=213;456544=193;1260198=167;9910=162;23063=144;16624=90;15851=58;350026=53;24239=39;1291099=33"}
P.starSources["4-21-1"]={dps=812.4,level=64,duration=75,packed="20647=1862;11567=1579;23925=1338;11601=1047;10610=874;1=732;11574=268;9910=140;13241=70;1308777=57;27655=54;16624=53;11581=27;15851=23"}
P.starSources["4-21-2"]={dps=1053.2,level=64,duration=84,packed="20647=1903;1=1132;11567=1110;20240=963;20569=944;11601=933;23925=896;10610=758;10301=548;11581=352;9910=238;23063=216;27655=167;11574=165;16624=98;1308777=98;1291099=12"}
P.starSources["4-21-3"]={dps=789.4,level=64,duration=125,packed="20647=1667;20569=1398;10610=1026;1=843;11601=729;23925=681;11567=322;9910=233;11574=203;11581=200;10301=179;27655=171;13241=92;1308777=66;16624=65;15851=11;1291099=8"}
P.starSources["4-21-4"]={dps=974.2,level=64,duration=108,packed="20647=1893;11601=1342;23925=1209;1=1086;11567=1022;10610=979;20569=823;9910=308;10301=235;13241=225;11574=175;11581=157;27655=88;1308777=59;20240=58;16624=57;15851=16;1291099=9"}
P.starSources["4-21-5"]={dps=617,level=63,duration=105,packed="11567=1639;11601=1051;23925=848;20647=825;1=590;10610=497;9910=212;11574=195;10301=169;1308777=70;16624=69;15851=7"}
P.starSources["4-21-6"]={dps=429.7,level=64,duration=141,packed="11567=996;11601=778;23925=722;10610=432;1=305;20647=280;11574=183;9910=159;10301=132;27655=89;13241=59;1308777=53;16624=51;11581=29;23063=29"}
P.starSources["4-21-7"]={dps=567.7,level=64,duration=137,packed="20647=1152;23925=1091;11567=860;1=679;11601=671;10610=551;9910=229;11574=143;20569=118;11581=93;16624=69;1291099=12;15851=9;72=0"}
P.starSources["4-21-8"]={dps=425.6,level=63,duration=231,packed="11567=1230;23925=743;1=546;10610=465;11601=449;20647=414;11574=131;9910=126;11581=44;13241=41;16624=28;1308777=26;15851=10;1291099=4"}
P.starSources["4-21-9"]={dps=647.9,level=65,duration=475,packed="23925=1316;20569=1181;11567=1022;11601=732;10610=526;11581=321;13241=317;1=257;11574=235;1308463=155;9910=141;11351=95;16624=82;15851=40;19769=31;1291099=26"}
P.starSources["4-22-1"]={dps=754.1,level=65,duration=76,packed="9881=2432;414647=2155;1238070=1236;10610=978;1235827=478;1=107;10301=101;9910=40;1291099=14"}
P.starSources["4-22-2"]={dps=806.3,level=65,duration=104,packed="9881=2618;414647=1442;10610=922;1238070=882;10301=790;9908=737;1235827=454;1=206;1291099=12"}
P.starSources["4-22-3"]={dps=773,level=65,duration=101,packed="9881=2772;414647=1400;10610=922;1238070=905;1235827=647;9908=568;10301=238;1=212;9910=66"}
P.starSources["4-22-4"]={dps=827.9,level=65,duration=110,packed="9881=3124;414647=1621;1238070=806;9908=804;10610=635;10301=442;1235827=433;1=281;9910=132"}
P.starSources["4-22-5"]={dps=682.5,level=65,duration=104,packed="9881=2435;414647=1981;1238070=935;10610=583;1235827=468;1=296;10301=121;9910=6"}
P.starSources["4-22-6"]={dps=427.8,level=65,duration=154,packed="9881=1277;414647=1113;1=569;1238070=469;1235827=342;10610=201;10301=196;9910=58;9904=53"}
P.starSources["4-22-7"]={dps=780.4,level=65,duration=93,packed="9881=2725;414647=1718;1238070=857;1235827=834;10610=801;10301=607;9910=122;1=114;1291099=27"}
P.starSources["4-22-8"]={dps=385.1,level=65,duration=254,packed="414647=1023;9881=1018;1238070=580;1=410;10610=371;1235827=304;10301=115;9910=30"}
P.starSources["4-22-9"]={dps=742,level=64,duration=452,packed="9881=2593;414647=1792;10610=966;1238070=865;1235827=425;9908=393;1300240=124;1=124;9910=64;15851=62;1291099=14"}
P.starSources["5-20-1"]={dps=864.3,level=65,duration=111,packed="1280349=1719;1=1186;25713=982;25902=830;20286=777;13241=451;1239570=446;10301=422;10333=421;10610=328;11351=271;24239=173;1260198=166;9910=153;1306679=133;1308463=108;16624=59;15851=18"}
P.starSources["5-20-2"]={dps=843,level=65,duration=119,packed="1280349=1872;1=1296;25902=762;1239570=694;25713=590;20414=406;10333=365;20418=336;20286=314;10610=279;10301=260;24239=239;1306679=173;11351=171;1308463=153;23063=139;9910=134;13241=112;16624=72;15851=39;1291099=23"}
P.starSources["5-20-3"]={dps=632.5,level=64,duration=135,packed="1=845;10333=824;20286=755;25713=692;10314=536;1239570=474;1280349=449;456544=273;350026=269;20418=134;10301=126;10610=123;1306679=121;20414=119;1260198=109;10318=82;23063=80;9910=76;24239=67;15851=49;16624=49;17291=43;11351=19;1291099=8"}
P.starSources["5-20-4"]={dps=705.1,level=64,duration=105,packed="1=1021;10314=822;20286=753;25902=742;25713=668;1280349=594;10318=480;10333=408;24239=353;13241=317;10610=225;1325229=190;1260198=167;11351=80;1308463=68;10301=37;23063=36;1239570=26;15851=21;9910=19;1291099=11;1306679=9;16624=2"}
P.starSources["5-20-5"]={dps=649,level=65,duration=68,packed="1=1140;25902=915;1280349=837;25713=822;20286=767;1239570=536;10333=360;10301=172;1260198=163;24239=139;1306679=128;11351=112;1308463=109;13241=78;9910=64;20414=57;16624=49;20418=26;1291099=17"}
P.starSources["5-20-6"]={dps=638.2,level=65,duration=138,packed="1=1189;1280349=776;1239570=709;25902=667;25713=558;20286=520;10333=418;10301=364;1306679=174;1308463=163;23063=149;9910=138;1260198=134;10610=110;20414=102;11351=80;16624=74;20418=46;1291099=8;15851=5"}
P.starSources["5-20-7"]={dps=694.9,level=65,duration=149,packed="1=1101;1280349=955;25902=853;20286=673;25713=638;1239570=605;10333=456;10610=219;11351=181;1260198=174;10301=168;1308463=160;1306679=140;24239=127;13241=95;23063=95;9910=80;20414=78;20418=77;16624=50;15851=17;1291099=7"}
P.starSources["5-20-8"]={dps=687.7,level=65,duration=86,packed="1=1323;20286=941;25902=844;25713=797;1280349=716;1239570=471;10333=439;10610=303;24239=222;1308463=219;10301=116;1306679=105;11351=104;1260198=86;13241=71;9910=65;16624=42;1291099=13"}
P.starSources["5-20-9"]={dps=619.3,level=64,duration=181,packed="1280349=1132;1=786;1239570=550;20286=534;25713=515;10333=509;24239=251;10301=210;350026=195;15851=179;1306679=177;456544=175;20414=149;10610=149;1260198=143;9910=119;20418=117;23063=116;13241=68;16624=60;11351=54;1291099=6"}
P.starSources["5-20-10"]={dps=644.3,level=64,duration=138,packed="1=946;10333=742;1280349=657;25713=651;20286=630;1239570=602;24239=326;456544=291;350026=229;20418=213;20414=182;10301=181;1306679=163;1260198=161;10610=132;9910=102;23063=83;16624=67;15851=43;11351=30;1291099=12"}
P.starSources["5-20-11"]={dps=1272.2,level=65,duration=192,packed="1280349=3075;15851=1802;1=1108;20418=1026;10301=823;1239570=745;10333=659;20414=613;9910=450;1306679=446;23063=307;350026=283;13241=275;11351=274;10610=247;1260198=209;16624=187;24239=138;456544=56"}
P.starSources["5-20-12"]={dps=633.3,level=66,duration=168,packed="1=1246;25902=897;25713=865;1280349=833;20286=806;10333=496;10610=282;1239570=179;1308463=134;11351=122;24239=114;10301=82;13241=66;23063=50;20414=50;9910=40;1306679=39;16624=17;1291099=8;20418=6"}
P.starSources["5-20-13"]={dps=666.2,level=65,duration=217,packed="1=1120;1280349=856;25713=787;10333=775;20286=702;1239570=328;456544=297;10610=256;24239=253;350026=244;1260198=219;15851=214;20418=150;10301=81;20414=78;13241=74;1306679=64;23063=62;9910=47;11351=29;16624=26"}
P.starSources["5-21-1"]={dps=964.9,level=65,duration=113,packed="20647=1607;10610=1532;20569=1354;11601=1118;23925=1009;1=790;11567=663;20240=555;11581=371;9910=243;10301=153;15851=102;1306679=95;16624=48;1291099=9"}
P.starSources["5-21-2"]={dps=828.1,level=65,duration=132,packed="20569=2040;20647=1527;23925=1045;11601=894;1=814;10610=799;11581=294;10301=258;11567=171;9910=170;1306679=137;16624=76;15851=49;1291099=8"}
P.starSources["5-21-3"]={dps=588.7,level=65,duration=87,packed="11567=1650;23925=913;10610=883;11601=832;20647=614;1=291;9910=181;10301=124;1306679=123;1680=104;11581=88;16624=65;1291099=11;15851=8"}
P.starSources["5-21-4"]={dps=479.7,level=65,duration=115,packed="20647=1241;1=1013;10610=749;23925=712;11567=611;11601=334;9910=39;15851=23;1306679=19;10301=17;11581=16;16624=14;1291099=9"}
P.starSources["5-21-5"]={dps=548.1,level=65,duration=104,packed="23925=1493;11567=1455;11601=810;10610=485;1=437;20647=293;9910=112;10301=100;1306679=95;1680=68;11581=58;16624=42;15851=20;1291099=14"}
P.starSources["5-21-6"]={dps=552.3,level=65,duration=153,packed="23925=1160;11567=952;11601=900;10610=675;20569=456;1=397;20647=336;10301=168;9910=152;11581=125;1306679=118;16624=60;15851=17;1291099=7"}
P.starSources["5-21-7"]={dps=800.2,level=65,duration=152,packed="20647=1675;20569=1242;23925=1206;11601=1194;10610=873;11567=652;1=402;11581=218;9910=172;1306679=137;10301=112;16624=40;15851=28;1680=26;2480=16;1291099=7"}
P.starSources["5-21-8"]={dps=592.4,level=65,duration=99,packed="20647=1261;23925=1233;1=1102;11601=831;11567=565;10610=446;9910=106;11581=96;10301=90;1680=81;1306679=68;16624=34;1291099=10"}
P.starSources["5-21-9"]={dps=528.9,level=65,duration=163,packed="23925=996;20569=779;11567=673;20647=628;1=626;11601=551;10610=324;11581=300;10301=140;9910=101;1306679=91;15851=37;16624=31;1291099=12"}
P.starSources["5-21-10"]={dps=627.3,level=65,duration=132,packed="11567=1405;23925=1247;20647=1185;11601=967;10610=512;1=404;9910=146;11581=133;10301=113;1306679=108;16624=56"}
P.starSources["5-21-11"]={dps=851.1,level=65,duration=147,packed="20569=2745;20647=1219;10610=1157;23925=1150;11601=879;11581=630;1=259;9910=139;10301=127;1306679=117;16624=69;1291099=17;1672=3"}
P.starSources["5-21-12"]={dps=700.6,level=65,duration=180,packed="20647=1304;23925=1274;11567=1221;1=1081;10610=1071;11601=835;11581=66;9910=61;1306679=56;16624=26;10301=6;1291099=5"}
P.starSources["5-21-13"]={dps=540.1,level=65,duration=206,packed="23925=1108;10610=915;20647=881;1=846;11567=768;11601=572;11581=64;1680=59;1306679=46;9910=44;10301=36;20569=27;16624=22;20560=10;1291099=5"}
P.starSources["5-22-1"]={dps=917.6,level=64,duration=103,packed="9881=2695;414647=1319;9908=1218;1238070=1006;10610=966;1235827=476;9910=331;10301=329;13241=263;1269282=176;1=118;27655=89;15851=85;11351=82;1291099=24"}
P.starSources["5-22-2"]={dps=827.4,level=64,duration=110,packed="9881=2743;9908=1581;414647=945;10610=808;1238070=805;1235827=417;13241=275;10301=225;1=131;27655=104;9910=77;11351=75;15851=55;1291099=32"}
P.starSources["5-22-3"]={dps=605.9,level=64,duration=81,packed="9881=2007;414647=1569;1238070=970;10610=690;1235827=362;9910=211;10301=208;11351=33;15851=10"}
P.starSources["5-22-4"]={dps=633.7,level=63,duration=114,packed="1=1187;9896=805;414647=790;9850=683;9881=677;9904=633;10610=512;1238070=349;22829=257;1235827=243;1269282=115;9910=34;11351=32;15851=20"}
P.starSources["5-22-5"]={dps=737.3,level=64,duration=69,packed="9881=2168;414647=1978;10610=996;1238070=942;1235827=418;1=358;27655=137;9910=134;10301=101;13241=92;11351=32;1291099=19"}
P.starSources["5-22-6"]={dps=602.4,level=64,duration=127,packed="9881=1873;414647=988;10610=777;1238070=633;9908=618;1235827=385;1=262;9910=200;10301=162;27655=50;13241=45;11351=23;1291099=9"}
P.starSources["5-22-7"]={dps=827.5,level=64,duration=140,packed="9881=2580;414647=1392;10610=1213;1238070=1048;9908=600;1235827=581;9910=165;10301=146;1=143;13241=138;27655=95;1269282=63;15851=53;11351=41;1291099=17"}
P.starSources["5-22-8"]={dps=823.8,level=64,duration=84,packed="9881=2631;414647=2260;1238070=1433;10610=677;1235827=388;1=386;9910=132;13241=104;27655=104;1269282=64;11351=36;1291099=13;15851=9"}
P.starSources["5-22-9"]={dps=638.9,level=64,duration=146,packed="9881=2029;414647=902;10610=743;1238070=723;9908=646;1235827=305;13241=231;9910=186;1=168;1269282=142;27655=99;10301=94;15851=58;11351=36;1291099=27"}
P.starSources["5-22-10"]={dps=739.1,level=63,duration=128,packed="9881=2536;414647=1799;1238070=1061;10610=978;1235827=424;9910=231;1=150;13241=64;27655=56;1269282=39;15851=27;11351=14;1291099=13"}
P.starSources["5-22-11"]={dps=995.4,level=64,duration=136,packed="9908=3609;9881=2801;10610=1502;27655=397;1238070=334;1269282=299;9910=299;10301=275;11351=139;13241=122;1=109;15851=43;1291099=26"}
P.starSources["5-22-12"]={dps=672.7,level=64,duration=171,packed="9881=1504;414647=1067;1=781;10610=766;1238070=703;9850=457;1235827=387;9896=360;9904=262;22829=204;27655=93;13241=92;9908=44;9910=8"}
P.starSources["5-22-13"]={dps=738.4,level=64,duration=212,packed="9850=1578;1=1470;9896=1230;9904=812;10610=529;9881=459;22829=368;414647=254;13241=212;1238070=160;1235827=133;27655=59;9910=55;1269282=41;9908=26"}
P.starSources["6-21-1"]={dps=649.6,level=65,duration=437,packed="20569=1441;23925=1147;11601=996;11567=653;9910=441;1=410;11581=371;10610=343;11574=166;22600=129;23063=119;16624=79;13241=72;10301=64;402927=30;15851=21;11351=13;1291099=2"}
P.starSources["6-22-1"]={dps=649.1,level=65,duration=385,packed="9881=2221;414647=2021;1238070=729;1235827=421;10610=413;1=260;9910=169;9908=159;27655=86;1291099=8;15851=4"}
P.starSources["6-20-1"]={dps=1129.5,level=66,duration=357,packed="1280349=3819;9910=1789;10301=1583;1=702;1317268=634;1239570=631;10333=340;25713=319;16624=254;20418=217;20286=210;1260198=179;20414=151;10610=145;11351=115;13241=90;15851=66;456544=53"}
P.starSources["7-25-1"]={dps=1266.1,level=63,duration=66,packed="10929=4305;1313381=3033;10901=2315;10961=2272;10965=736",healing=true,dispels=0,overheal="7.95%"}
P.starSources["7-25-2"]={dps=898.4,level=63,duration=80,packed="10929=3155;10901=2739;1313381=2108;10965=710;10917=166;1328570=55;2050=51",healing=true,dispels=0,overheal="15.90%"}
P.starSources["7-25-3"]={dps=1006.7,level=63,duration=103,packed="10929=4487;10965=2044;1313381=1598;10901=1283;10917=409;1328570=200;2050=46",healing=true,dispels=0,overheal="15.90%"}
P.starSources["7-25-4"]={dps=1476.8,level=63,duration=101,packed="10929=4367;10917=3447;1313381=2825;10965=1899;1328570=1033;10901=756;10961=231;1277378=201;2050=10",healing=true,dispels=0,overheal="16.26%"}
P.starSources["7-25-5"]={dps=937.2,level=63,duration=93,packed="1313381=2872;10929=2769;10901=2161;10965=1383;10917=141;1328570=35;2050=10",healing=true,dispels=0,overheal="21.03%"}
P.starSources["7-25-6"]={dps=1031.7,level=64,duration=111,packed="10929=3858;10901=3031;1313381=2583;10965=646;10917=120;1328570=60;2050=19",healing=true,dispels=0,overheal="7.71%"}
P.starSources["7-25-7"]={dps=1095.5,level=63,duration=89,packed="10929=3351;1313381=3232;10917=1137;10901=1062;10961=928;10965=645;1328570=441;6064=159",healing=true,dispels=0,overheal="17.46%"}
P.starSources["7-25-8"]={dps=860.4,level=64,duration=222,packed="10929=4105;1313381=3114;10901=762;10917=394;6064=148;1328570=61;2050=18",healing=true,dispels=0,overheal="26.09%"}
P.starSources["7-25-9"]={dps=916.9,level=64,duration=435,packed="1313381=4012;10929=3706;10901=1111;10961=119;10917=67;10965=64;1328570=34;6077=29;10927=16;2050=9;20343=1",healing=true,dispels=2,overheal="17.97%"}
P.starSources["7-24-1"]={dps=1184.2,level=61,duration=111,packed="9858=3478;9841=3231;1238215=1860;18562=1312;9889=888;1328622=879;9856=193",healing=true,dispels=0,overheal="26.37%"}
P.starSources["7-24-2"]={dps=1143.9,level=61,duration=86,packed="9858=3199;9841=2939;1238215=2767;1328622=1082;9889=769;18562=650;8936=34",healing=true,dispels=0,overheal="22.72%"}
P.starSources["7-24-3"]={dps=962.8,level=61,duration=127,packed="9841=3002;9858=2828;1238215=1788;18562=1066;1328622=944",healing=true,dispels=0,overheal="36.13%"}
P.starSources["7-24-4"]={dps=1516.6,level=62,duration=122,packed="9858=7899;9841=3117;1238215=1891;1328622=1298;18562=615;9889=234;17534=112",healing=true,dispels=0,overheal="31.70%"}
P.starSources["7-24-5"]={dps=900.5,level=61,duration=107,packed="9858=2492;1238215=2415;9841=2105;18562=756;9889=566;1328622=550;8910=122",healing=true,dispels=0,overheal="28.17%"}
P.starSources["7-24-6"]={dps=610.5,level=61,duration=120,packed="9858=1827;9841=1744;1238215=1331;18562=664;1328622=521;8936=17",healing=true,dispels=0,overheal="56.43%"}
P.starSources["7-24-7"]={dps=932.1,level=61,duration=100,packed="9858=3365;9841=2483;1238215=1223;18562=975;9889=674;1328622=601",healing=true,dispels=0,overheal="33.56%"}
P.starSources["7-24-8"]={dps=875.7,level=61,duration=276,packed="9858=3226;9841=3182;18562=1186;1328622=605;1238215=450;9889=108",healing=true,dispels=0,overheal="34.77%"}
P.starSources["7-24-9"]={dps=1265.0,level=61,duration=411,packed="9841=3698;9858=3398;1238215=2248;1328622=1788;18562=822;8910=686;8936=10",healing=true,dispels=10,overheal="21.70%"}
P.starSources["7-23-1"]={dps=723.7,level=65,duration=84,packed="10329=3016;19943=2554;1311596=931;25903=736",healing=true,dispels=0,overheal="13.89%"}
P.starSources["7-23-2"]={dps=758.7,level=65,duration=124,packed="10329=3350;19943=1688;1311596=1496;25903=1053",healing=true,dispels=0,overheal="31.10%"}
P.starSources["7-23-3"]={dps=753.1,level=65,duration=115,packed="1311596=2230;10329=2178;19943=1689;25903=1434",healing=true,dispels=0,overheal="32.66%"}
P.starSources["7-23-4"]={dps=1022.4,level=65,duration=109,packed="10329=4492;1311596=2701;19943=1860;25903=1170",healing=true,dispels=0,overheal="30.62%"}
P.starSources["7-23-5"]={dps=734.6,level=65,duration=111,packed="1311596=2996;10329=1893;25903=1256;19943=1201",healing=true,dispels=0,overheal="40.54%"}
P.starSources["7-23-6"]={dps=576.8,level=65,duration=159,packed="1311596=2617;19943=1605;25903=1080;10329=466",healing=true,dispels=0,overheal="27.74%"}
P.starSources["7-23-7"]={dps=974.7,level=65,duration=102,packed="10329=3291;1311596=2628;19943=2541;25903=1288",healing=true,dispels=1,overheal="15.06%"}
P.starSources["7-23-8"]={dps=783.0,level=65,duration=269,packed="10329=3964;19943=1638;1311596=1323;25903=638;10310=268",healing=true,dispels=0,overheal="16.79%"}
P.starSources["7-23-9"]={dps=948.4,level=65,duration=484,packed="19943=3695;1311596=3472;25903=1454;10329=863",healing=true,dispels=7,overheal="16.06%"}
P.starSources["7-27-1"]={dps=955.1,level=64,duration=78,packed="10901=5049;10961=2070;1316991=1444;10916=382;10929=288;1328570=229;431624=88",healing=true,dispels=0,overheal="6.40%"}
P.starSources["7-27-2"]={dps=763.4,level=64,duration=93,packed="10901=4532;1316991=1329;10916=884;10961=438;1328570=369;431624=81",healing=true,dispels=0,overheal="20.33%"}
P.starSources["7-27-3"]={dps=741.2,level=63,duration=134,packed="10901=4370;10929=1004;1316991=924;10961=676;10916=197;431624=121;1328570=120",healing=true,dispels=0,overheal="22.94%"}
P.starSources["7-27-4"]={dps=948.0,level=64,duration=117,packed="10901=4868;10916=1909;10961=1256;1316991=790;1328570=339;431624=186;10929=132",healing=true,dispels=0,overheal="17.24%"}
P.starSources["7-27-5"]={dps=801.4,level=64,duration=106,packed="10901=4341;10916=1607;1316991=713;10929=555;10961=354;1328570=231;431624=213",healing=true,dispels=0,overheal="23.29%"}
P.starSources["7-27-6"]={dps=548.7,level=63,duration=154,packed="10901=3761;1316991=437;10929=418;10961=397;10916=310;1328570=124;431624=40",healing=true,dispels=0,overheal="19.54%"}
P.starSources["7-27-7"]={dps=739.5,level=64,duration=90,packed="10901=4336;1316991=1164;10916=1099;10961=468;10929=247;1328570=54;431624=27",healing=true,dispels=0,overheal="16.54%"}
P.starSources["7-27-8"]={dps=603.1,level=64,duration=226,packed="10901=3579;10929=1065;1316991=876;10916=378;431624=94;1328570=39",healing=true,dispels=0,overheal="21.12%"}
P.starSources["7-27-9"]={dps=757.6,level=63,duration=498,packed="10901=3333;1316991=1974;10916=1292;1328570=613;431624=180;10929=111;10961=73",healing=true,dispels=3,overheal="5.48%"}
P.starSources["7-26-1"]={dps=584.7,level=62,duration=87,packed="10623=4122;1239243=980;-10463=517;10396=228",healing=true,dispels=0,overheal="36.39%"}
P.starSources["7-26-2"]={dps=794.3,level=62,duration=131,packed="10623=6724;1239243=906;10396=313",healing=true,dispels=0,overheal="27.35%"}
P.starSources["7-26-3"]={dps=471.3,level=62,duration=130,packed="10623=2800;1239243=1311;10396=602",healing=true,dispels=7,overheal="19.02%"}
P.starSources["7-26-4"]={dps=1184.0,level=61,duration=129,packed="10396=4978;10623=4543;1239243=1194;-10463=662;8005=256;11732=208",healing=true,dispels=0,overheal="35.82%"}
P.starSources["7-26-5"]={dps=623.9,level=60,duration=198,packed="10396=2744;10623=1646;10468=1430;1239243=419",healing=true,dispels=0,overheal="13.75%"}
P.starSources["7-26-6"]={dps=469.8,level=61,duration=165,packed="10623=2667;10396=1124;1239243=906",healing=true,dispels=0,overheal="33.97%"}
P.starSources["7-26-7"]={dps=898.2,level=62,duration=126,packed="10623=6571;1239243=1412;10396=606;8005=270;-10463=123",healing=true,dispels=0,overheal="11.62%"}
P.starSources["7-26-8"]={dps=626.7,level=61,duration=277,packed="10396=2576;10623=2128;1239243=1165;8005=232;-10463=167",healing=true,dispels=0,overheal="25.11%"}
P.starSources["7-26-9"]={dps=876.8,level=64,duration=483,packed="10623=4597;10622=2254;1239243=1916",healing=true,dispels=0,overheal="11.22%"}
P.starSources["8-25-1"]={dps=1548.6,level=63,duration=93,packed="10929=5623;1313381=3855;10901=2455;10961=2168;10917=1022;1328570=364",healing=true,dispels=1,overheal="11.82%"}
P.starSources["8-25-2"]={dps=1414.3,level=63,duration=91,packed="10929=5354;1313381=3257;10961=2664;10901=2509;1277378=360",healing=true,dispels=0,overheal="9.96%"}
P.starSources["8-25-3"]={dps=1316.1,level=63,duration=80,packed="10929=6954;1313381=2688;10961=1738;10901=1598;10927=183",healing=true,dispels=0,overheal="12.38%"}
P.starSources["8-25-4"]={dps=1117.5,level=63,duration=105,packed="10917=2800;10901=2596;10929=2447;10961=1283;1313381=1213;1328570=527;1277378=308",healing=true,dispels=0,overheal="18.20%"}
P.starSources["8-25-5"]={dps=784.5,level=63,duration=61,packed="10901=3349;10929=1940;1313381=1676;10917=880;1328570=0",healing=true,dispels=0,overheal="29.65%"}
P.starSources["8-25-6"]={dps=983.7,level=63,duration=133,packed="10901=2801;10929=2376;1313381=2190;10917=1114;10961=960;1328570=229;1277378=166",healing=true,dispels=2,overheal="22.47%"}
P.starSources["8-25-7"]={dps=1053.5,level=61,duration=243,packed="10929=5089;1313381=3049;10961=2065;10901=189;10927=61;10917=54;1328570=27",healing=true,dispels=0,overheal="20.45%"}
P.starSources["8-25-8"]={dps=1113.1,level=63,duration=93,packed="10901=4041;1313381=2712;10917=1467;10961=1373;10929=1268;1328570=269",healing=true,dispels=4,overheal="11.21%"}
P.starSources["8-25-9"]={dps=952.1,level=61,duration=261,packed="10929=4379;1313381=2469;10917=1269;10901=700;10965=384;1328570=225;6064=94",healing=true,dispels=1,overheal="24.01%"}
P.starSources["8-25-10"]={dps=1255.8,level=62,duration=221,packed="10929=4998;1313381=4382;10901=1566;10917=1216;10927=226;1328570=169",healing=true,dispels=0,overheal="17.96%"}
P.starSources["8-25-11"]={dps=1086.6,level=63,duration=187,packed="10929=3648;1313381=3402;10901=1965;10961=1138;10917=370;10927=324;1328570=20",healing=true,dispels=0,overheal="15.72%"}
P.starSources["8-25-12"]={dps=1415.9,level=63,duration=127,packed="10929=6851;1313381=3984;10901=2580;10917=565;1328570=179",healing=true,dispels=0,overheal="22.35%"}
P.starSources["8-25-13"]={dps=1413.3,level=62,duration=191,packed="10929=6054;1313381=3625;10961=1759;10917=1510;10901=762;1328570=367;1277378=57",healing=true,dispels=1,overheal="12.51%"}
P.starSources["8-26-1"]={dps=985.6,level=64,duration=90,packed="10623=5525;10622=2075;1239243=1244;10396=635;10468=378",healing=true,dispels=0,overheal="16.08%"}
P.starSources["8-26-2"]={dps=1071.4,level=63,duration=108,packed="10623=5608;10396=2066;1239243=1447;10622=1047;10468=546",healing=true,dispels=0,overheal="8.91%"}
P.starSources["8-26-3"]={dps=695.8,level=63,duration=79,packed="10623=4595;1239243=971;10622=693;10396=536;10468=163",healing=true,dispels=0,overheal="22.67%"}
P.starSources["8-26-4"]={dps=842.6,level=64,duration=97,packed="10623=6322;1239243=969;10622=627;10395=363;1260270=145",healing=true,dispels=0,overheal="16.97%"}
P.starSources["8-26-5"]={dps=890.2,level=64,duration=60,packed="10623=7780;1239243=881;10396=240",healing=true,dispels=0,overheal="31.63%"}
P.starSources["8-26-6"]={dps=581.5,level=64,duration=218,packed="10623=4968;1239243=601;10396=135;10622=111",healing=true,dispels=0,overheal="45.95%"}
P.starSources["8-26-7"]={dps=1066.3,level=64,duration=127,packed="10623=7803;1239243=1244;10622=1114;10396=477;10468=25",healing=true,dispels=0,overheal="14.91%"}
P.starSources["8-26-8"]={dps=1001.4,level=63,duration=77,packed="10623=7898;1239243=1218;10622=898",healing=true,dispels=0,overheal="15.72%"}
P.starSources["8-26-9"]={dps=1158.5,level=63,duration=174,packed="10396=8175;1239243=1688;10622=1375;10395=220;10623=126",healing=true,dispels=0,overheal="4.90%"}
P.starSources["8-26-10"]={dps=1078.5,level=63,duration=104,packed="10623=7955;1239243=1603;10396=867;10622=360",healing=true,dispels=0,overheal="9.15%"}
P.starSources["8-26-11"]={dps=901.7,level=63,duration=150,packed="10623=3795;10622=1802;1239243=1464;10396=1295;10395=661",healing=true,dispels=1,overheal="7.31%"}
P.starSources["8-26-12"]={dps=1092.2,level=63,duration=146,packed="10623=5240;10396=2337;1239243=1347;10468=1074;10395=665;10622=259",healing=true,dispels=0,overheal="14.88%"}
P.starSources["8-26-13"]={dps=952.4,level=63,duration=160,packed="10623=4160;10396=3350;10622=1094;1239243=920",healing=true,dispels=2,overheal="15.18%"}
P.starSources["8-24-1"]={dps=1448.7,level=62,duration=99,packed="9841=5050;1238215=4802;9856=2496;18562=1075;1328622=1063",healing=true,dispels=0,overheal="32.22%"}
P.starSources["8-24-2"]={dps=1420.8,level=62,duration=97,packed="9841=6429;1238215=4479;9856=1464;1328622=1392;18562=444",healing=true,dispels=0,overheal="28.71%"}
P.starSources["8-24-3"]={dps=1340.3,level=62,duration=80,packed="9841=5207;1238215=3668;9856=2693;1328622=1119;18562=716",healing=true,dispels=0,overheal="34.83%"}
P.starSources["8-24-4"]={dps=1003.0,level=61,duration=124,packed="9841=3033;9856=2714;1238215=2523;18562=1003;1328622=524;9889=233",healing=true,dispels=4,overheal="41.56%"}
P.starSources["8-24-5"]={dps=1200.8,level=62,duration=66,packed="9841=4381;9856=2628;1238215=2594;1328622=1426;18562=980",healing=true,dispels=0,overheal="26.16%"}
P.starSources["8-24-6"]={dps=1038.0,level=62,duration=137,packed="9841=4652;1238215=2679;9856=1358;1328622=898;18562=794",healing=true,dispels=4,overheal="46.07%"}
P.starSources["8-24-7"]={dps=1120.3,level=62,duration=134,packed="1238215=4148;9841=3454;9856=2171;1328622=727;18562=612;9839=91",healing=true,dispels=3,overheal="36.80%"}
P.starSources["8-24-8"]={dps=1157.3,level=62,duration=72,packed="9841=3961;1238215=2764;9856=1929;1328622=1502;18562=1417",healing=true,dispels=0,overheal="40.63%"}
P.starSources["8-24-9"]={dps=911.7,level=62,duration=162,packed="9889=2516;9841=2172;1238215=2052;18562=1045;9856=953;1328622=378",healing=true,dispels=2,overheal="37.74%"}
P.starSources["8-24-10"]={dps=1176.4,level=62,duration=121,packed="9841=3501;1238215=3448;9856=2919;18562=1245;1328622=651",healing=true,dispels=0,overheal="26.68%"}
P.starSources["8-24-11"]={dps=1077.2,level=62,duration=187,packed="9841=4163;9856=2772;1238215=1841;1328622=996;18562=846;9839=155",healing=true,dispels=0,overheal="40.28%"}
P.starSources["8-24-12"]={dps=1284.3,level=62,duration=176,packed="9841=5080;1238215=3141;9856=2526;18562=793;1328622=686;9839=613;20343=3",healing=true,dispels=0,overheal="31.85%"}
P.starSources["8-24-13"]={dps=1065.8,level=61,duration=439,packed="1238215=2979;9841=2628;9839=2303;1328622=874;408120=696;9856=634;18562=543",healing=true,dispels=0,overheal="20.52%"}
P.starSources["8-27-1"]={dps=745.3,level=61,duration=124,packed="10901=5256;1316991=990;10917=685;10961=295;431624=137;1328570=50;10929=40",healing=true,dispels=0,overheal="25.21%"}
P.starSources["8-27-2"]={dps=962.9,level=61,duration=96,packed="10901=5764;10961=1859;1316991=1540;996=269;431624=196",healing=true,dispels=0,overheal="10.90%"}
P.starSources["8-27-3"]={dps=803.5,level=61,duration=85,packed="10901=5561;1316991=1336;10917=468;10961=355;1328570=114;10915=100;431624=62;2061=38",healing=true,dispels=0,overheal="12.30%"}
P.starSources["8-27-4"]={dps=701.6,level=61,duration=119,packed="10901=4147;10917=1496;1316991=876;10915=152;1328570=149;10929=111;431624=45;2061=41",healing=true,dispels=0,overheal="24.28%"}
P.starSources["8-27-5"]={dps=661.5,level=60,duration=70,packed="10901=4592;1316991=906;10929=377;10965=355;10917=217;10915=100;431624=69;1328570=0",healing=true,dispels=0,overheal="18.11%"}
P.starSources["8-27-6"]={dps=725.4,level=61,duration=159,packed="10901=3987;1316991=1210;10961=1204;10917=291;1328570=175;10929=137;431624=129;10915=110;436432=11;1260198=0",healing=true,dispels=2,overheal="16.49%"}
P.starSources["8-27-7"]={dps=712.6,level=60,duration=144,packed="10901=3557;10961=1144;1316991=1122;10917=1061;431624=201;1328570=41",healing=true,dispels=0,overheal="24.45%"}
P.starSources["8-27-8"]={dps=819.2,level=61,duration=87,packed="10901=6235;10961=930;1316991=919;431624=66;10929=42",healing=true,dispels=6,overheal="13.69%"}
P.starSources["8-27-9"]={dps=1000.0,level=61,duration=175,packed="10965=3382;10901=3000;1316991=1987;10929=507;10917=451;10963=274;431624=225;1328570=101;10915=73",healing=true,dispels=1,overheal="8.81%"}
P.starSources["8-27-10"]={dps=764.8,level=61,duration=127,packed="10901=4176;1316991=1735;10917=963;10965=298;10961=161;431624=161;1328570=136;2061=18;1260198=0",healing=true,dispels=0,overheal="21.49%"}
P.starSources["8-27-11"]={dps=697.4,level=61,duration=231,packed="10901=3583;1316991=2111;10963=627;10917=326;431624=159;10961=85;10915=48;1328570=36;1260198=0",healing=true,dispels=12,overheal="14.59%"}
P.starSources["8-27-12"]={dps=889.5,level=61,duration=175,packed="10901=7022;1316991=1015;10917=397;10961=231;431624=121;1328570=109",healing=true,dispels=0,overheal="8.15%"}
P.starSources["8-27-13"]={dps=741.9,level=61,duration=196,packed="10901=6111;1316991=819;10961=230;10917=91;10929=89;431624=79;1328570=0",healing=true,dispels=3,overheal="11.10%"}
P.starSources["8-23-1"]={dps=574.6,level=65,duration=118,packed="19943=2078;10329=1791;1311596=1096;25903=781",healing=true,dispels=0,overheal="42.98%"}
P.starSources["8-23-2"]={dps=926.7,level=65,duration=116,packed="10329=2897;1311596=2604;19943=1937;25903=1597;10310=231",healing=true,dispels=0,overheal="16.46%"}
P.starSources["8-23-3"]={dps=880.3,level=64,duration=95,packed="10329=3553;1311596=2725;19943=1303;25903=1187;1260198=34",healing=true,dispels=0,overheal="18.03%"}
P.starSources["8-23-4"]={dps=739.5,level=64,duration=154,packed="10329=2632;19943=1691;25903=1605;1311596=1467",healing=true,dispels=0,overheal="17.57%"}
P.starSources["8-23-5"]={dps=609.8,level=65,duration=80,packed="10329=2138;19943=1911;25903=1224;1311596=825",healing=true,dispels=0,overheal="28.86%"}
P.starSources["8-23-6"]={dps=645.8,level=63,duration=149,packed="10329=3194;19943=2083;25903=788;1311596=393",healing=true,dispels=0,overheal="26.13%"}
P.starSources["8-23-7"]={dps=642.5,level=65,duration=156,packed="19943=1893;10329=1864;1311596=1565;25903=1102;1260198=0",healing=true,dispels=0,overheal="27.80%"}
P.starSources["8-23-8"]={dps=855.5,level=64,duration=104,packed="10329=4561;25903=2176;1311596=1478;19943=340;1260198=0",healing=true,dispels=1,overheal="14.43%"}
P.starSources["8-23-9"]={dps=1075.3,level=65,duration=164,packed="10329=6018;19943=3479;25903=868;1311596=388",healing=true,dispels=0,overheal="3.12%"}
P.starSources["8-23-10"]={dps=939.3,level=65,duration=127,packed="10329=4952;19943=1622;1311596=1619;25903=1200;1260198=0",healing=true,dispels=0,overheal="15.86%"}
P.starSources["8-23-11"]={dps=718.0,level=64,duration=146,packed="10329=3365;19943=3334;25903=480",healing=true,dispels=0,overheal="7.10%"}
P.starSources["8-23-12"]={dps=753.9,level=64,duration=175,packed="19943=2766;10329=2743;1311596=1194;25903=836",healing=true,dispels=0,overheal="19.89%"}
P.starSources["8-23-13"]={dps=647.0,level=64,duration=203,packed="10329=2621;19943=1901;1311596=1025;25903=923",healing=true,dispels=3,overheal="21.08%"}
P.starSources["9-25-1"]={dps=682.0,level=62,duration=348,packed="1313381=1748;10901=1662;10929=1580;10917=926;10965=622;10961=234;1328570=40;2050=7",healing=true,dispels=0,overheal="37.61%"}
P.starSources["9-27-1"]={dps=550.7,level=64,duration=549,packed="10901=2006;1316991=1875;10917=1368;431624=115;10929=77;1328570=66",healing=true,dispels=0,overheal="24.70%"}
P.starSources["9-24-1"]={dps=757.0,level=64,duration=685,packed="9858=2903;9841=2759;18562=914;1328622=716;1238215=210;9889=68",healing=true,dispels=0,overheal="39.54%"}
P.starSources["9-26-1"]={dps=541.1,level=64,duration=385,packed="10623=2966;1239243=884;10468=806;1064=399;10396=216;8005=140",healing=true,dispels=0,overheal="22.70%"}
P.starSources["9-23-1"]={dps=562.8,level=62,duration=322,packed="10329=2904;19943=2072;25903=652;1260198=0",healing=true,dispels=0,overheal="27.06%"}

P.starNames={
    [-1312637]="Familier",
    [-1293248]="Invocation de faucon",
    [-26067]="Invocation d'un grinche mécanique",
    [-17490]="Invocation d'un squelette",
    [-10463]="Totem guérisseur",
    [-10462]="Totem guérisseur",
    [-10438]="Totem incendiaire",
    [-1122]="Inferno",
    [-883]="Familier",
    [-712]="Invocation d'une succube",
    [-688]="Chevaucheur de Fer",
    [1]="Mêlée",
    [72]="Coup de bouclier",
    [75]="Tir automatique",
    [116]="Eclair de givre",
    [120]="Cône de froid",
    [122]="Nova de givre",
    [133]="Boule de feu",
    [403]="Eclair",
    [603]="Plaie funeste",
    [695]="Trait de l'ombre",
    [939]="Vague de soins",
    [959]="Vague de soins",
    [996]="Prière de soins",
    [1064]="Salve de guérison",
    [1449]="Explosion des arcanes",
    [1672]="Coup de bouclier",
    [1680]="Tourbillon",
    [1766]="Coup de pied",
    [1769]="Coup de pied",
    [1978]="Morsure de serpent",
    [2050]="Soins inférieurs",
    [2053]="Soins inférieurs",
    [2060]="Soins supérieurs",
    [2061]="Soins rapides",
    [2120]="Choc de flammes",
    [2136]="Trait de feu",
    [2480]="Tir à l'arc",
    [2643]="Flèches multiples",
    [2973]="Attaque du raptor",
    [3009]="Griffe",
    [4068]="Grenade en fer",
    [5019]="Tir",
    [6064]="Soins",
    [6077]="Rénovation",
    [6554]="Volée de coups",
    [6789]="Voile mortel",
    [7373]="Brise-genou",
    [7918]="Tir avec une arme à feu",
    [8005]="Vague de soins",
    [8042]="Horion de terre",
    [8445]="Brûlure",
    [8873]="Souffle de flammes",
    [8910]="Récupération",
    [8936]="Rétablissement",
    [9658]="Rafale de flammes",
    [9830]="Lambeau",
    [9835]="Eclat lunaire",
    [9839]="Récupération",
    [9841]="Récupération",
    [9850]="Griffe",
    [9856]="Rétablissement",
    [9858]="Rétablissement",
    [9867]="Ravage",
    [9876]="Feu stellaire",
    [9881]="Mutiler",
    [9889]="Toucher guérisseur",
    [9896]="Déchirure",
    [9904]="Griffure",
    [9908]="Balayage",
    [9910]="Epines",
    [9912]="Colère",
    [10151]="Boule de feu",
    [10161]="Cône de froid",
    [10181]="Eclair de givre",
    [10199]="Trait de feu",
    [10202]="Explosion des arcanes",
    [10207]="Brûlure",
    [10216]="Choc de flammes",
    [10230]="Nova de givre",
    [10274]="Projectiles des arcanes",
    [10301]="Aura de vindicte",
    [10310]="Imposition des mains",
    [10314]="Exorcisme",
    [10318]="Colère divine",
    [10328]="Lumière sacrée",
    [10329]="Lumière sacrée",
    [10333]="Frappe sacrée",
    [10373]="Blessure mortelle",
    [10395]="Vague de soins",
    [10396]="Vague de soins",
    [10414]="Horion de terre",
    [10444]="Attaque Langue de feu",
    [10448]="Horion de flammes",
    [10468]="Vague de soins inférieurs",
    [10473]="Horion de givre",
    [10581]="Totem de Magma",
    [10605]="Chaîne d'éclairs",
    [10608]="Totem Furie-des-vents",
    [10610]="Totem Furie-des-vents",
    [10622]="Salve de guérison",
    [10623]="Salve de guérison",
    [10894]="Mot de l'ombre : Douleur",
    [10901]="Mot de pouvoir : Bouclier",
    [10915]="Soins rapides",
    [10916]="Soins rapides",
    [10917]="Soins rapides",
    [10927]="Rénovation",
    [10928]="Rénovation",
    [10929]="Rénovation",
    [10947]="Attaque mentale",
    [10961]="Prière de soins",
    [10963]="Soins supérieurs",
    [10965]="Soins supérieurs",
    [11275]="Rupture",
    [11290]="Garrot",
    [11294]="Attaque pernicieuse",
    [11300]="Eviscération",
    [11337]="Poison instantané VI",
    [11351]="Bouclier de feu",
    [11354]="Poison mortel IV",
    [11567]="Frappe héroïque",
    [11574]="Pourfendre",
    [11581]="Coup de tonnerre",
    [11585]="Fulgurance",
    [11601]="Vengeance",
    [11661]="Trait de l'ombre",
    [11668]="Immolation",
    [11672]="Corruption",
    [11682]="Effet Flammes infernales",
    [11700]="Drain de vie",
    [11713]="Plaie d’agonie",
    [11732]="Pierre de soin majeure",
    [11771]="Bouclier de feu",
    [12562]="Le Mastoc",
    [12723]="Attaques circulaires",
    [13021]="Vague explosive",
    [13241]="Charge de sapeur gobelin",
    [13555]="Morsure de serpent",
    [14266]="Attaque du raptor",
    [14268]="Coupure d'ailes",
    [14271]="Morsure de la mangouste",
    [14278]="Frappe fantomatique",
    [14287]="Tir des arcanes",
    [14301]="Piège d’immolation",
    [14315]="Piège explosif",
    [15208]="Eclair",
    [15239]="Cristal d'explosion",
    [15851]="Chili de souffle de dragon",
    [16511]="Hémorragie",
    [16624]="Pointe de bouclier en thorium",
    [17196]="Masse suintante",
    [17261]="Morsure",
    [17283]="Briquet de Smokey",
    [17291]="Eau sacrée de Stratholme",
    [17364]="Courroux naturel",
    [17407]="Blessure",
    [17534]="Potion de soins",
    [17923]="Douleur brûlante",
    [17924]="Feu de l'âme",
    [17926]="Voile mortel",
    [18562]="Prompte guérison",
    [18807]="Fouet mental",
    [18809]="Explosion pyrotechnique",
    [18817]="Drain de vie",
    [18818]="Choc de flammes",
    [18833]="Eclair de feu",
    [18871]="Brûlure de l'ombre",
    [18881]="Siphon de vie",
    [18932]="Conflagration",
    [18980]="Foudre",
    [19280]="Peste dévorante",
    [19434]="Visée",
    [19769]="Grenade en thorium",
    [19943]="Eclair lumineux",
    [20240]="Représailles",
    [20286]="Jugement de piété",
    [20343]="Jugement de lumière",
    [20414]="Jugement de fureur",
    [20418]="Sceau de fureur",
    [20424]="Sceau d'autorité",
    [20560]="Coup railleur",
    [20569]="Enchaînement",
    [20615]="Interception étourdissante",
    [20647]="Exécution",
    [20904]="Visée",
    [20966]="Jugement d'autorité",
    [21553]="Frappe mortelle",
    [22600]="Disque de force réactif",
    [22639]="Griffes d'Eskhandar",
    [22699]="Inferno",
    [22829]="Morsure féroce",
    [23063]="Dynamite dense",
    [23687]="Foudre",
    [23894]="Sanguinaire",
    [23925]="Heurt de bouclier",
    [24239]="Marteau de courroux",
    [24977]="Essaim d'insectes",
    [25713]="Sceau de piété",
    [25902]="Horion sacré",
    [25903]="Horion sacré",
    [26363]="Bouclier de foudre",
    [26367]="Bouclier de foudre",
    [26654]="Attaques circulaires",
    [27655]="Fouet de flammes",
    [27779]="Protection divine",
    [27860]="Ombres enveloppantes",
    [28382]="Garde de l'ombre",
    [29639]="Boulet de canon enflammé",
    [350025]="Éclair de givre",
    [350026]="Trait de l’ombre",
    [402927]="Ivresse de la victoire",
    [408120]="Croissance sauvage",
    [408428]="Nova de feu",
    [408477]="Éclair",
    [408484]="Chaîne d’éclairs",
    [412545]="Enflammer",
    [412613]="Blessure profonde",
    [414647]="Lacérer",
    [431624]="Égide divine",
    [436432]="Provisions de piste",
    [439440]="Arme Furie-des-vents",
    [456544]="Bouclier sacré",
    [462891]="Tourbillon",
    [1230700]="Déluge de lames",
    [1235827]="Lacérer",
    [1238070]="Morsure primordiale",
    [1238215]="Croissance sauvage",
    [1239243]="Remous",
    [1239570]="Bouclier sacré",
    [1239700]="Déflagration des arcanes",
    [1240047]="Javelot de glace",
    [1241586]="Estropier",
    [1241590]="Estropier",
    [1243339]="Plaie de tumulte",
    [1252543]="Potion de brume caustique",
    [1252554]="Potion de feu draconique",
    [1260198]="Toucher du tombeau",
    [1260270]="Régénération rapide",
    [1265634]="Puissance des anciens",
    [1269270]="Grenade Ev-Lan",
    [1269282]="Dynamite futée SUR-T",
    [1277378]="Grâce divine",
    [1277460]="Plan d’urgence",
    [1277466]="Plan d’urgence",
    [1278759]="Ouragan",
    [1279715]="Salve",
    [1279949]="Blizzard",
    [1279983]="Choc de flammes",
    [1279990]="Choc de flammes",
    [1280349]="Consécration",
    [1282385]="Pluie de feu",
    [1291099]="Revanche sigmoïde",
    [1293527]="Invocation de faucon",
    [1293813]="Incinérer",
    [1300240]="Nuage d’essence enchaînée",
    [1302309]="Cryo-détonation supérieure",
    [1305394]="Blessure fatale",
    [1306622]="Fendoir à pourriture",
    [1306679]="Rempart des saisons perdues",
    [1306683]="Rumination",
    [1306684]="Rumination",
    [1306765]="Tir tempétueux",
    [1306933]="Yjn’raathma, épée du jour sans vent",
    [1306934]="Yjn’raathma, épée du jour sans vent",
    [1307288]="Arrachage d’âme",
    [1307696]="Ruine-ciel",
    [1307940]="Lumière dans l’obscurité",
    [1308131]="Prisme de dualité",
    [1308132]="Prisme de dualité",
    [1308463]="Scission",
    [1308777]="Pointe de bouclier",
    [1309005]="Pique Buriza-Do",
    [1309323]="Défense droite d’Umbrinoth",
    [1309636]="Mot de l’ombre : Mort",
    [1310200]="Heurtoir",
    [1310222]="Frappe transperçante",
    [1310536]="Frappes lacérantes",
    [1310786]="Tir de précision",
    [1311596]="Vigile de Lumière",
    [1313381]="Prière de guérison",
    [1316697]="Calvaire",
    [1316991]="Pénitence",
    [1317257]="Coup de trotteur",
    [1317268]="Sainte grenade",
    [1325229]="Gants de puissance sacrée",
    [1325758]="Marque de mort",
    [1326082]="Colère des arcanes",
    [1328570]="Lien sacré",
    [1328622]="Floraison",
    [1329549]="Surin",
    [1334709]="Explosive Trap",
}
