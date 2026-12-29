local _,P=...
-- WCL Forever, top 100 by role. Each entry is {spec, best rank, points, count, gear IDs, boss records, level}.
P.asOf="28–29/12/2026"
-- Updated 29/12: tank boards 4 and 5, healing board 9. Other snapshots retained from 28/12.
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
}
P.encounters={"Froidhurle","Ancien Griffe-nouée","Khalith la Tisseffroi","Puits du chagrin","Améthrax","Del’lynar Chantebois","Ravus et Darlissa","Sonya Sanctombre","Umbrinoth","Bandalar, gardien du sommet","Vieux Sombrerôdeur","Gharalis l’Abyssal","Kathris la Hantée","Ancien de la putréfaction","Bataillon perdu dans le temps","Sylvestris Chandelaube","Anara Noroît","Ancien Minderel","Pisteur Mortebrise","Conseil des Épines","Nythus le Ligerêve","Le roi sauvage","Onyxia"}
P.boards={
    {
        {0,1,1075.77,12,{280924,19426,226955,272411,280919,226953,278923,18405,22342,226959,12543,22433,272438,13968,228166,278667},{{1,927.8,100},{2,1014.7,99},{3,1033.1,100},{4,1073.7,99},{5,901.8,99},{6,739.1,99},{7,1005.9,100},{8,662.2,99},{9,1034.2,100}},60,{2544,8218,2488,1888,8492,7665,8492,0,8492,8737,0,0,0,0,7662,0}},
        {1,2,1069.81,1,{280887,278495,19050,272411,14153,18497,226911,18405,273940,11822,278395,272406,18467,272438,22383,19315,13938},{{1,1019.7,100},{2,983.7,100},{3,912.5,100},{4,1459.1,99},{5,1012.9,100},{6,794.9,100},{7,854.2,100},{8,605.5,98},{9,976.2,100}},60,{2544,8218,2483,1888,8492,7665,8492,0,2544,8737,0,0,0,0,8217,0,0}},
        {2,3,1067.91,3,{12640,18205,272741,278412,252484,278322,272793,272791,280901,272792,19325,272408,19289,19287,22384,871,19107},{{1,1231.8,100},{2,1054.2,100},{3,1103,99},{4,1670.2,100},{5,1075,100},{6,857.3,100},{7,1177.7,100},{8,765.9,100},{9,1175.6,100}},60,{2543,856,0,7667,1891,1886,8206,0,8490,8737,0,0,0,0,1900,1900,0}},
        {3,4,1061.86,1,{226829,279498,226826,278962,226825,226830,226828,272395,226827,226831,19325,272408,274444,18537,278218,18202,287026},{{1,1035.6,100},{2,961.8,99},{3,816,98},{4,1748.4,99},{5,884.7,99},{6,800.7,99},{7,1046.7,100},{8,793.8,99},{9,1138.6,100}},60,{1508,904,0,7667,928,7656,8206,0,8488,8737,0,0,0,0,1900,1900,0}},
        {4,5,1061.4,10,{252605,18404,280897,278962,252483,226885,278205,278951,18736,278919,19325,272408,22321,260205,279910,278957},{{1,924.1,100},{2,1057.7,100},{3,1141,100},{4,1218.6,99},{5,912.8,99},{6,854.2,100},{7,1130,100},{8,767,99},{9,1009.7,96}},60,{1508,904,2483,7667,1891,7656,8206,0,1508,1887,0,0,0,0,2646,8720}},
        {5,6,1061.05,1,{226829,22150,226826,13340,252483,226830,15063,272395,15062,226831,272408,19325,22321,10455,12940,12939,12651},{{1,1112.6,99},{2,1127.6,99},{3,1115.8,100},{4,1616.1,97},{5,1025.6,99},{6,837.4,99},{7,1119.3,100},{8,766.8,97},{9,1053.3,94}},60,{2543,904,2486,7667,1891,7656,8206,0,2543,8737,0,0,0,0,1900,1900,0}},
        {6,8,1058.22,16,{22267,278495,10142,272411,278964,10213,18407,18405,22342,10137,22433,278981,272438,18467,278229,13938},{{1,976.7,99},{2,1035.5,99},{3,1061.2,100},{4,1143.4,99},{5,999.2,99},{6,857.6,99},{7,933.7,99},{8,683.3,99},{9,987.7,97}},60,{2544,8218,2486,0,8492,7665,8492,0,2544,8492,0,0,0,0,7662,0}},
        {7,10,1056.19,10,{280957,18404,280956,272411,227024,278542,280952,278951,252486,280953,272406,272408,22321,13209,12969,272432},{{1,987.4,99},{2,1503,100},{3,1066.5,99},{4,1519.3,100},{5,1033.1,99},{6,633,97},{7,934,99},{8,722.2,99},{9,1523.1,100}},60,{2543,8218,0,7667,1891,7665,931,0,2543,8737,0,0,0,0,7662,0}},
        {8,12,1054.82,2,{226792,19491,226790,13340,252484,226788,280209,272396,15065,226794,272408,19325,280065,13965,278477,220606},{{1,1021.5,99},{2,796.6,99},{3,1008.8,99},{4,1569.7,99},{5,1038.9,99},{6,796.8,99},{7,916.2,99},{8,697.6,98},{9,1063.4,100}},60,{1508,904,2483,7667,1891,7656,2563,0,1508,1887,0,0,0,0,1896,0}},
        {9,13,1054.38,1,{280898,18404,273902,278259,252483,226885,15063,272397,280895,280894,19325,272408,13965,22321,279910,278666},{{1,1006.8,100},{2,828,99},{3,936.5,99},{4,1344.2,100},{5,917.9,100},{6,775.9,99},{7,737.7,99},{8,708.4,99},{9,1009.9,88}},60,{2543,904,0,7667,1891,1887,8206,0,8491,1887,0,0,0,0,2646,8720}},
        {10,14,1053.99,1,{280455,278495,278441,272411,14152,226929,278971,18405,278520,280452,278395,272406,22268,270225,944,22408},{{1,963.4,99},{2,860.2,99},{3,911.7,99},{4,1104.3,99},{5,1008.9,100},{6,682.9,99},{7,768.7,99},{8,642.6,99},{9,1160.5,100}},60,{2544,8218,2486,1888,8492,7665,8492,0,2544,8492,0,0,0,0,7662,0}},
        {11,16,1051.81,13,{272526,18205,272527,272414,272528,272524,272525,272522,272529,272523,272408,19325,18465,274444,12940,12939,2100},{{1,1297.4,99},{2,1213.2,100},{3,1167.5,99},{4,1690.3,99},{5,1090.9,99},{6,895.7,99},{7,1168.5,99},{8,897.2,100},{9,1100.6,86}},60,{0,904,0,7667,8490,7656,8490,0,8490,8490,0,0,0,0,1900,1900,0}},
        {12,17,1051.2,1,{278457,22403,227003,278270,280057,227001,227006,279489,252486,278301,18103,22326,272438,18471,278209,278658,23199},{{1,795.3,99},{2,1138.3,99},{3,1089.3,99},{4,1374.2,99},{5,704.6,98},{6,646.8,100},{7,1009,99},{8,563.4,100},{9,1082.9,100}},60,{2544,8218,0,1888,8492,7665,8213,0,8492,8492,0,0,0,0,8217,7664,0}},
        {13,21,1047.33,5,{226935,22403,280454,272411,280450,226929,278971,18405,280453,273907,12543,272406,278304,270276,22383,22253,13938},{{1,1004,99},{2,984,99},{3,1040.2,100},{4,1385.2,99},{5,917.2,100},{6,837.6,100},{7,732.3,99},{8,636.4,99},{9,1064.1,96}},60,{2544,8218,2487,1888,1893,7665,8492,0,2544,8492,0,0,0,0,8217,7661,0}},
        {14,26,1045.7,3,{252605,18404,280897,13340,280896,278435,15063,278256,15062,280894,272408,19325,13965,18371,278614,19107},{{1,899.3,99},{2,1080.1,99},{3,840.2,99},{4,1109.8,99},{5,941.7,99},{6,810.4,99},{7,931.7,100},{8,611.6,96},{9,1097.8,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,2646,8720}},
        {15,30,1044.23,7,{226773,22149,226778,272411,278307,226782,226777,226772,252486,226774,12543,22339,12930,22268,278209,17067,272430},{{1,826,99},{2,745.8,99},{3,906.3,99},{4,1033.1,98},{5,864.6,99},{6,625.3,99},{7,839.9,99},{8,629.2,100},{9,918.3,89}},60,{2544,8218,0,0,8492,7665,7647,0,8492,8737,0,0,0,0,2504,7661,0}},
        {16,35,1042.63,6,{12640,15411,226969,272411,226973,278322,226975,278424,252606,278459,19325,279512,22321,13965,278661,272435},{{1,923.4,99},{2,1143.3,100},{3,1009.2,99},{4,979.1,96},{5,794.2,98},{6,598.7,98},{7,772.1,99},{8,676.2,99},{9,1232.1,100}},60,{2543,856,2483,7667,928,7665,931,0,2543,1887,0,0,0,0,1900,0}},
        {17,38,1041.94,7,{12640,278933,272637,272414,252484,13400,13162,279517,278611,272477,19325,13098,274444,22321,22384,871,19107},{{1,852.3,99},{2,1054.3,99},{3,1023.3,99},{4,1685.4,99},{5,950.3,99},{6,684.5,99},{7,1242.2,99},{8,688.8,98},{9,1183.8,100}},60,{2543,856,0,7667,1891,0,8490,0,8490,8737,0,0,0,0,1900,1900,0}},
    },
    {
        {9,1,1545.12,8,{280898,18404,278410,13340,252483,226885,18368,272397,16678,280894,260217,272408,280074,1490,279910,278666},{{10,1318.8,100},{11,966.2,99},{12,836.7,99},{13,976,99},{14,1164.3,99},{15,973.1,100},{16,1032,100},{17,1111.7,100},{18,1052.1,99},{19,994,100},{20,1158.4,100},{21,1187.2,100},{22,1160.7,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,2646,8720}},
        {2,2,1542.06,1,{12640,18205,272741,278412,252484,278322,272793,272791,280901,272792,19325,272408,19289,19287,22384,871,19107},{{10,1395.3,100},{11,1202.8,100},{12,886.1,100},{13,1051.9,99},{14,1206.2,100},{15,1003.8,100},{16,1097.8,100},{17,1371.4,100},{18,941.3,100},{19,990.1,100},{20,1168.5,100},{21,1425.7,100},{22,1092.1,100}},60,{2543,856,0,7667,1891,1886,8206,0,8490,8737,0,0,0,0,1900,1900,0}},
        {10,3,1541.33,3,{280455,278495,278441,272411,14152,226929,278971,18405,278520,280452,278395,272406,22268,270225,944,22408},{{10,1175.2,100},{11,934,99},{12,904.2,100},{13,972.3,100},{14,1033.1,99},{15,860.3,99},{16,969.1,99},{17,1090.4,100},{18,919,100},{19,1010.9,100},{20,1806.4,100},{21,1082.8,99},{22,1036.8,100}},60,{2544,8218,2486,1888,8492,7665,8492,0,2544,8492,0,0,0,0,7662,0}},
        {18,5,1540.26,2,{280455,22403,280454,280205,14152,226929,280451,278428,280453,273907,272406,22339,272438,278975,944,19108},{{10,1176.1,99},{11,929.4,100},{12,645.9,99},{13,814.3,100},{14,813.2,99},{15,666.6,99},{16,751.9,100},{17,825.6,100},{18,734.5,99},{19,694.6,99},{20,2453.2,99},{21,809.7,99},{22,794.1,100}},60,{2544,8218,0,0,8492,7665,931,0,2544,8492,0,0,0,0,7662,0}},
        {8,6,1537.91,19,{226801,19491,226798,13340,226804,226796,226802,226797,226799,278409,15855,19325,22321,272437,19323,23198},{{10,1183.5,99},{11,1024.2,99},{12,844.1,99},{13,1058,100},{14,1098.4,100},{15,885.6,99},{16,1008.7,99},{17,1205.6,99},{18,818.2,99},{19,968.2,100},{20,1021.2,99},{21,1317.8,99},{22,1062.3,99}},60,{1507,904,2483,7667,8719,1886,8719,0,8719,8719,0,0,0,0,1896,0}},
        {4,7,1535.37,10,{252605,18404,280897,278962,252483,226885,278205,278951,18736,278919,19325,272408,22321,260205,279910,278957},{{10,1236,99},{11,1173.9,99},{12,866.2,99},{13,1057.6,100},{14,1200.1,100},{15,911.4,100},{16,1059.3,100},{17,1025.2,99},{18,902.2,99},{19,953.2,99},{20,1154.9,97},{21,1126.3,99},{22,1003.4,99}},60,{1508,904,2483,7667,1891,7656,8206,0,1508,1887,0,0,0,0,2646,8720}},
        {11,9,1534.76,17,{10588,18205,280876,13340,280879,278948,273929,272395,280872,280878,19325,278426,1404,274445,278224,18392,287026},{{10,1310,99},{11,1203.2,99},{12,998.4,99},{13,1237.6,99},{14,1260.9,99},{15,911,96},{16,1245.6,99},{17,1355.6,100},{18,938,99},{19,1183.8,99},{20,1041.8,94},{21,1361.1,100},{22,1277.9,99}},60,{1503,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,1900,1900,0}},
        {0,16,1530.88,14,{280924,18691,280923,272411,280919,10136,18407,11662,10101,10247,278395,272406,12930,272438,22335,13396},{{10,1090.9,100},{11,1014.1,99},{12,805.4,99},{13,890.8,100},{14,897.8,99},{15,839,99},{16,887.1,99},{17,786.1,99},{18,809.3,99},{19,824.2,99},{20,1073.4,99},{21,918.8,99},{22,892.3,99}},60,{2544,8218,0,0,8492,7665,8492,0,8489,8492,0,0,0,0,7662,0}},
        {6,19,1530.02,3,{278280,19426,272549,278539,14153,10136,18407,18405,22342,272552,12545,22433,272438,291869,13937,13396},{{10,1182,99},{11,1276.1,100},{12,944.5,100},{13,977.2,99},{14,1143.9,99},{15,881.9,99},{16,945.6,99},{17,894,99},{18,1004.6,100},{19,978.9,99},{20,1412.6,99},{21,1164.7,99},{22,1040.4,99}},60,{2544,8218,2486,1888,8492,7665,8492,0,2544,8737,0,0,0,0,7662,0}},
        {5,20,1529.68,3,{226829,15411,226826,272414,252483,226830,226828,272395,226827,226831,272408,19325,22321,19120,278461,12590,278260},{{10,1041.9,97},{11,1216.9,100},{12,964.1,99},{13,1107.8,99},{14,1140.4,99},{15,969.3,99},{16,1034.6,99},{17,1117.7,99},{18,933.6,100},{19,1022.6,98},{20,1025.1,99},{21,1283.3,100},{22,1115,99}},60,{2543,904,2486,7667,1891,7656,8206,0,1508,1887,0,0,0,0,1900,1900,0}},
        {13,21,1529.29,4,{226935,22403,280454,278270,226932,226929,226930,18405,226933,226931,272406,12543,13968,22268,278671,13938},{{10,1431.1,99},{11,1141.1,99},{12,877.5,99},{13,1193.1,100},{14,1290.9,100},{15,920,99},{16,898.7,99},{17,861.1,99},{18,911.3,99},{19,973.1,99},{20,1403.9,95},{21,1179.5,99},{22,939.3,99}},60,{2544,8218,0,1888,1893,7665,7647,0,2544,8492,0,0,0,0,7662,0}},
        {7,22,1529.29,4,{227021,22403,227019,272411,227024,227017,227006,227018,252486,280953,272406,19325,19289,22321,278669,272432},{{10,1407.7,99},{11,1354.9,99},{12,806,96},{13,1034.2,100},{14,1196,99},{15,1059.2,100},{16,1110.3,99},{17,1041.8,99},{18,1061,100},{19,1013,99},{20,1685.2,100},{21,1404.2,100},{22,1092.2,100}},60,{2543,856,2486,7667,1891,7665,931,0,2543,8737,0,0,0,0,7662,0}},
        {12,23,1528.92,1,{280963,22403,278959,272411,278307,227001,280958,279489,252486,227007,272406,22339,272438,18471,278454,278658,23199},{{10,1280.6,99},{11,1341.6,100},{12,846.8,99},{13,837.4,99},{14,937.8,100},{15,842.7,99},{16,1050.4,100},{17,802.4,99},{18,1000.6,99},{19,943.3,100},{20,1318.7,95},{21,1045.1,99},{22,977.4,100}},60,{2544,8218,0,1888,8492,7665,8213,0,8492,8737,0,0,0,0,8217,7664,0}},
        {14,25,1528.81,4,{280898,18404,280897,13340,280896,13211,280893,22232,280895,278444,19325,272408,277844,280074,278614,278219},{{10,1309.9,99},{11,1227.9,100},{12,704.3,93},{13,1067.6,100},{14,1181.8,100},{15,849.9,99},{16,1127,100},{17,1015.8,99},{18,932.5,99},{19,871.6,97},{20,1470.8,99},{21,1115,96},{22,1194.1,100}},60,{1508,904,0,7667,8488,1884,8206,0,1508,8737,0,0,0,0,2646,8720}},
        {15,37,1525.58,1,{226773,19426,278607,272411,226776,226775,226777,226772,252486,226774,22339,278395,12930,13968,22335,272430},{{10,1117.8,99},{11,1047.3,99},{12,833.7,99},{13,872.1,99},{14,1053.4,100},{15,768.7,100},{16,869.4,99},{17,826.7,99},{18,707.5,97},{19,847.6,99},{20,1916.8,98},{21,969.5,100},{22,791.2,97}},60,{2544,8218,0,0,8489,7665,931,0,2544,8489,0,0,0,0,7662,0}},
        {17,49,1522.49,2,{226860,22150,280903,278412,12895,226865,226861,272403,226868,280900,19325,278311,22321,19289,17075,22384,19107},{{10,1483.4,100},{11,1370,100},{12,805.8,99},{13,1142.6,99},{14,1233.5,100},{15,977.2,99},{16,1072.3,99},{17,1119.8,99},{18,906.1,99},{19,1104.3,99},{20,1223.2,99},{21,1377.6,100},{22,1145,99}},60,{1503,904,2486,7667,8719,1886,8719,0,8719,8737,0,0,0,0,1900,1900,0}},
        {3,61,1519.73,2,{226829,279498,226826,272414,252483,226830,15063,272395,15062,226831,19325,272408,19289,22321,278224,278220,12653},{{10,1092.3,99},{11,1180.7,100},{12,864.6,99},{13,804.9,99},{14,1041.5,100},{15,961,100},{16,1088.3,99},{17,1051,99},{18,749.7,98},{19,989.1,100},{20,931.5,97},{21,1241.9,99},{22,993.8,96}},60,{1508,904,0,7667,928,7656,8206,0,1508,1887,0,0,0,0,1900,1900,0}},
        {16,69,1518.7,2,{12640,15411,226969,272411,226973,278322,226975,278424,252606,278459,19325,279512,22321,13965,278661,272435},{{10,1461.9,100},{11,946.6,99},{12,785.4,97},{13,1168.3,100},{14,895.4,99},{15,920.4,99},{16,961.6,99},{17,920.7,99},{18,829,99},{19,1057.3,100},{20,1740,97},{21,1188.2,99},{22,1055.4,100}},60,{2543,856,2483,7667,928,7665,931,0,2543,1887,0,0,0,0,1900,0}},
    },
    {
        {14,1,120,1,{252605,15411,272736,13340,252483,226885,15063,272397,15062,272713,19325,272408,22321,13965,13285,19107},{{23,1103.1,100}},60,{1508,904,0,7667,928,7656,8206,0,1508,8737,0,0,0,0,2646,8720}},
        {18,2,120,2,{226935,22403,226936,272411,226932,226929,226930,226934,226933,226931,22433,272406,272438,19288,276632,22253,19108},{{23,1108.2,100}},60,{2544,8218,2486,0,913,7665,931,0,2544,8737,0,0,0,0,8217,0,0}},
        {11,3,120,24,{226829,15411,226826,13340,252483,226830,15063,272395,15062,226831,19325,272408,270275,22321,22384,871,18323},{{23,997.7,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,1900,1900,0}},
        {19,4,120,1,{22267,22403,19050,272411,14153,18497,226911,272393,13170,11822,22339,272406,19812,272438,22383,18316,13938},{{23,1082.2,100}},60,{2544,8218,0,0,8492,7665,8492,0,2544,8492,0,0,0,0,8217,7661,0}},
        {1,5,120,1,{22267,19426,18681,272411,14153,272555,18407,18405,272630,272552,22433,272406,18467,22268,228166,22408},{{23,1182.2,100}},60,{2544,8218,0,2463,8492,7665,8492,0,2544,8737,0,0,0,0,7662,0}},
        {10,6,120,1,{226935,22403,280454,272411,14152,226929,226930,226934,226933,226931,22339,272406,272438,11122,276632,22253,278226},{{23,1245.8,100}},60,{2544,8218,0,2463,913,7665,931,0,8492,8737,0,0,0,0,8217,7661,0}},
        {4,7,120,11,{252605,278271,278410,13340,252483,278499,13963,272397,280895,280894,19325,272408,18371,13965,278669,19107},{{23,1028,100}},60,{1508,904,2486,7667,1891,7656,8206,0,1508,8737,0,0,0,0,2646,8720}},
        {0,8,120,7,{22267,22403,19050,272411,14136,278210,14146,18405,22342,10247,21563,12545,272438,13968,280023,13396},{{23,954.2,100}},60,{2544,8218,0,1888,8492,7665,8492,0,8492,8492,0,0,0,0,7662,0}},
        {17,9,120,7,{280910,18404,226858,272414,280902,12936,226861,278513,226859,226857,12548,19325,22321,19287,17075,279259,19107},{{23,1076.5,100}},60,{1503,856,0,7667,1891,927,8207,0,2543,8737,0,0,0,0,1900,1900,0}},
        {6,10,120,4,{278280,18691,273942,272411,14136,278210,18407,18405,22342,10137,12543,13001,13968,18467,22383,19309,13938},{{23,1047.2,100}},60,{2544,8218,0,0,8492,7665,8492,0,8492,8492,0,0,0,0,8217,7661,0}},
        {13,11,120,1,{280455,22403,273906,272411,280450,226929,13253,272393,16687,18102,272406,12543,13968,22268,22383,18316,13938},{{23,1891,100}},60,{2544,8218,0,903,1893,7665,931,0,8489,8492,0,0,0,0,8217,7661,0}},
        {3,12,120,5,{280877,15411,226826,272414,252483,226830,226828,272395,280872,226831,19325,272408,19289,22321,12940,12939,280020},{{23,901.8,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,8737,0,0,0,0,1900,1900,0}},
        {9,13,120,3,{280898,18404,18686,278962,280896,226885,280893,22232,280895,280894,19325,272408,22321,13965,279910,278957},{{23,960.6,100}},60,{1508,904,0,7667,1891,7656,8206,0,1508,1887,0,0,0,0,2646,8720}},
        {5,14,120,7,{226829,15411,15058,272414,226825,226830,21278,272395,15057,226831,275972,19325,19289,22321,12590,280021,280020},{{23,939.3,100}},60,{1508,904,0,7667,1891,7656,8206,0,2543,8737,0,0,0,0,1900,1900,0}},
        {2,15,120,1,{272738,279498,280903,272414,280073,226865,272717,272403,14554,280900,12548,19325,19287,22321,647,18323},{{23,1027.1,100}},60,{0,0,0,7667,8490,0,8207,0,2543,8737,0,0,0,0,1900,0}},
        {16,16,120,13,{250599,15411,226969,272411,226973,226970,278277,278308,252606,226974,19325,279512,272437,22321,280206,23203},{{23,1026.2,100}},60,{2543,8218,0,849,928,7665,8207,0,2543,8489,0,0,0,0,1900,0}},
        {7,17,120,2,{280957,22150,280956,272411,280955,278458,227022,227018,280954,14616,272406,272408,22321,260205,13285,272432},{{23,1197.6,100}},60,{2543,856,0,7667,1891,7665,931,0,2543,8737,0,0,0,0,1900,0}},
        {8,18,120,2,{12587,19491,12927,13340,252484,270124,19049,272396,15065,12553,19325,272408,13965,280065,278614,220606},{{23,991.9,100}},60,{1508,904,2486,7667,1891,7656,8206,0,1508,1887,0,0,0,0,1896,0}},
        {15,19,120,3,{226773,22403,226778,278270,226776,226775,226777,278204,252486,226774,272406,12545,13968,272438,280023,272430},{{23,1362.7,100}},60,{2544,8218,0,0,8492,7665,931,0,2544,8737,0,0,0,0,8217,0}},
        {12,20,120,4,{227002,22403,227003,278270,278931,227001,227006,227008,227005,278274,22433,272406,22268,18471,2243,22336,23199},{{23,1001.6,100}},60,{2544,8218,0,0,8492,7665,8489,0,2544,8737,0,0,0,0,8217,1886,0}},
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
        {21,1,120,39,{280910,275736,272789,272414,280902,278445,280899,278513,272788,272792,272408,19325,13209,22321,279259,19321,18323},{{23,629.4,100}},60,{1503,856,2487,1888,8719,1886,2563,0,8719,8737,0,0,0,0,1900,1704,0}},
        {22,2,120,39,{226792,19491,272516,278514,226795,278300,278464,278616,278248,272519,19325,275975,272437,274444,278477,23198},{{23,649.1,100}},60,{2543,856,2488,7667,1891,1885,8207,0,8719,8737,0,0,0,0,1896,0}},
        {20,3,120,22,{226989,13091,14552,18495,226992,226985,226990,278240,226988,226991,22331,272409,18406,272440,22383,1168,272435},{{23,915.5,100}},60,{1507,925,2486,7667,1892,8214,8490,0,1507,929,0,0,0,0,1900,1704,0}},
    },
    {
        {25,1,1030.85,42,{260212,18723,279487,18510,14154,226949,226950,278272,278448,226952,272407,16058,272439,19288,13360,19312,22408},{{1,1137.7,99},{2,937.4,99},{3,990.0,99},{4,1323.2,96},{5,1123.8,100},{6,856.0,100},{7,850.9,98},{8,903.3,99},{9,787.1,60}},60,{2544,8219,0,1888,1891,2566,8492,0,2544,8492,0,0,0,0,8216,7661,0}},
        {24,2,1030.75,29,{252561,1443,226785,18510,12462,226782,226784,14553,279254,226781,272407,22334,19288,272439,13360,15805,279250},{{1,1184.2,99},{2,1143.9,100},{3,962.8,99},{4,1516.6,99},{5,900.5,99},{6,610.5,90},{7,932.1,97},{8,875.7,99},{9,1265.0,100}},60,{1510,8219,2486,1888,1891,2566,8492,0,1510,8737,0,0,0,0,8216,7661,0}},
        {23,3,1029.55,14,{226981,1443,278442,278917,226973,278978,278438,18405,278443,280932,280213,22334,18371,11832,22315,279262,279248},{{1,723.7,98},{2,758.7,99},{3,753.1,99},{4,1022.4,90},{5,734.6,99},{6,576.8,97},{7,974.7,99},{8,783.0,100},{9,948.4,100}},60,{1509,8219,2488,1888,1893,2566,931,0,1509,8492,0,0,0,0,8217,7664,0}},
        {27,22,982.72,4,{22267,22403,226955,272411,280057,226953,226958,272393,13170,226959,12545,272406,270225,19812,13349,19309,13396},{{1,807.0,100},{2,566.2,97},{3,741.2,99},{4,939.5,89},{5,724.0,99},{6,548.7,91},{7,641.7,90},{8,599.8,87},{9,757.6,100}},60,{2544,0,2486,0,8492,7665,931,0,8492,8737,0,0,0,0,2504,7661,0}},
        {26,24,981.56,11,{252561,18723,278481,13340,278931,12966,14615,278392,278967,14616,17045,22433,13965,270225,280018,249398},{{1,763.9,99},{2,707.3,99},{3,592.9,98},{4,931.0,92},{5,564.6,94},{6,428.6,81},{7,954.9,99},{8,689.6,98},{9,777.7,95}},60,{0,8219,0,247,1893,1887,1887,0,8492,904,0,0,0,0,2563,0}},
    },
    {
        {25,1,1535.72,25,{280918,18723,272678,18510,14154,226949,226950,226948,16694,273443,272407,278519,18469,272439,278223,15805,22408},{{10,1404.9,100},{11,1230.4,99},{12,1207.4,99},{13,1117.5,100},{14,731.1,99},{15,685.9,99},{16,1053.5,100},{17,1113.1,100},{18,952.1,99},{19,1255.8,100},{20,1086.6,100},{21,1392.1,100},{22,1413.3,100}},60,{2544,8219,0,0,8492,2566,8492,0,8492,8737,0,0,0,0,2505,7661,0}},
        {24,2,1525.44,22,{252561,278913,15061,18510,280974,278505,278430,14553,278448,280967,16058,278519,272439,19288,13360,15805,249396},{{10,1448.7,99},{11,1420.8,99},{12,1340.3,99},{13,1003.0,99},{14,1200.8,100},{15,1038.0,100},{16,1120.3,100},{17,1157.3,99},{18,911.7,99},{19,1176.4,99},{20,1077.2,99},{21,1284.3,99},{22,1065.8,99}},60,{1510,0,0,0,8492,2566,931,0,8492,8737,0,0,0,0,8216,7661,0}},
        {26,3,1519.73,21,{252561,1443,273360,18510,227016,13969,278438,278392,278408,273355,16058,22334,272439,11819,278664,249398},{{10,892.0,99},{11,1140.5,99},{12,779.8,99},{13,700.2,99},{14,633.9,99},{15,775.0,99},{16,1029.7,100},{17,703.8,99},{18,1000.1,99},{19,969.0,99},{20,762.0,97},{21,907.1,99},{22,797.4,100}},60,{2544,8219,2488,1888,1893,2566,931,0,2544,8737,0,0,0,0,8212,0}},
        {27,5,1514.71,19,{278940,18723,280917,18510,14154,226949,226950,226948,273924,226952,272407,16058,18371,19288,278664,279246},{{10,680.4,98},{11,690.4,91},{12,837.7,99},{13,682.0,97},{14,577.7,99},{15,736.2,99},{16,790.8,99},{17,783.7,99},{18,846.2,100},{19,720.9,98},{20,862.9,100},{21,844.5,98},{22,760.3,99}},60,{2544,8219,0,884,1891,2566,931,0,8492,8737,0,0,0,0,8212,0}},
        {23,10,1502.91,13,{278247,278453,278442,278917,278422,278257,278438,272405,252486,278253,275969,22433,272439,249473,18717,272436},{{10,662.0,99},{11,808.3,99},{12,897.1,99},{13,799.2,99},{14,466.6,100},{15,600.8,99},{16,620.6,100},{17,906.2,99},{18,909.7,99},{19,740.2,99},{20,768.1,99},{21,742.7,99},{22,731.0,100}},60,{1509,8219,0,1888,1893,2566,931,0,8489,851,0,0,0,0,8216,0}},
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
P.starSources["1-1-1"]={dps=1019.7,level=63,duration=67,packed="11661=5237;-712=1487;603=1388;11672=1100;17923=743;17926=241"}
P.starSources["1-1-2"]={dps=983.7,level=62,duration=102,packed="11661=5717;-712=1417;11672=976;603=812;17923=633;11713=281"}
P.starSources["1-1-3"]={dps=912.5,level=62,duration=125,packed="11661=3731;11672=1436;11713=1392;-712=1187;603=887;17923=492"}
P.starSources["1-1-4"]={dps=1459.1,level=63,duration=95,packed="11661=8617;-712=2255;11672=1363;603=1061;17923=827;11713=419;1269282=51"}
P.starSources["1-1-5"]={dps=1012.9,level=63,duration=92,packed="11661=4547;-712=1547;11672=1176;603=1004;17923=625;695=581;11713=383;-17490=266"}
P.starSources["1-1-6"]={dps=794.9,level=63,duration=112,packed="11661=3954;-712=1412;11672=1017;603=660;17923=465;11713=441"}
P.starSources["1-1-7"]={dps=854.2,level=62,duration=118,packed="11661=3064;11672=1771;11713=1461;-712=1147;603=639;17923=460"}
P.starSources["1-1-8"]={dps=605.5,level=63,duration=226,packed="11661=2674;11713=1014;-712=951;11672=838;17923=489;695=90"}
P.starSources["1-1-9"]={dps=976.2,level=63,duration=445,packed="11661=3356;-712=1442;11713=1234;603=1126;11672=1117;695=803;17923=570;1282385=88;1269282=22;11700=4"}
P.starSources["1-2-1"]={dps=1231.8,level=64,duration=75,packed="21553=2268;10610=1864;1=1846;20647=1618;11567=1570;1310200=695;412613=607;11585=428;11574=381;1310222=302;23687=268;1680=179;27655=173;7373=110;15851=8"}
P.starSources["1-2-2"]={dps=1054.2,level=63,duration=115,packed="1=1563;21553=1232;10610=1203;20569=1143;12723=1107;1680=940;20647=836;1310200=426;11585=404;412613=300;27655=236;1310222=220;26654=217;11567=212;11574=204;23687=166;15851=64;402927=37;7373=32"}
P.starSources["1-2-3"]={dps=1103,level=65,duration=110,packed="21553=1725;1=1506;12723=1319;10610=1270;1680=977;11585=940;20569=670;1310200=548;11574=444;412613=437;20647=381;1310222=354;11567=149;23687=141;23063=81;26654=54;15851=18;7373=15"}
P.starSources["1-2-4"]={dps=1670.2,level=64,duration=112,packed="11567=3409;10610=2212;21553=2101;20569=1865;11585=1183;1680=1165;12723=950;20647=805;1310200=731;412613=540;1=490;11574=330;27655=281;23687=278;10301=125;1310222=118;7373=69;26654=40;15851=6"}
P.starSources["1-2-5"]={dps=1075,level=63,duration=111,packed="21553=1551;20647=1401;1=1398;11567=1349;10610=1231;11585=1146;1310222=772;412613=569;23687=429;1310200=412;11574=282;27655=130;7373=72;15851=6"}
P.starSources["1-2-6"]={dps=857.3,level=64,duration=134,packed="21553=1630;1=1535;10610=1408;20647=912;11567=745;1310200=673;412613=443;11585=364;1310222=297;11574=202;27655=153;23687=115;7373=89;15851=5"}
P.starSources["1-2-7"]={dps=1177.7,level=64,duration=100,packed="12723=1786;1=1576;10610=1397;21553=1370;20647=1198;20569=756;1680=720;11585=673;11574=608;1310200=521;412613=392;1310222=360;27655=122;15851=81;23687=71;13241=66;11567=65;7373=11;20615=4"}
P.starSources["1-2-8"]={dps=765.9,level=63,duration=253,packed="21553=1515;1=1254;10610=1073;11567=912;11585=843;20647=552;1310200=436;412613=284;1310222=279;11574=218;27655=156;7373=67;23687=50;15851=20"}
P.starSources["1-2-9"]={dps=1175.6,level=64,duration=484,packed="1=1933;21553=1876;10610=1318;11585=984;1310200=697;11567=660;1680=657;20647=532;412613=520;12723=477;20569=416;13241=367;1310222=327;11574=301;1300240=228;23687=162;26654=125;7373=66;9910=49;23063=38;402927=23"}
P.starSources["1-3-1"]={dps=1035.6,level=62,duration=91,packed="1=3436;11294=2081;11300=1192;10610=1096;11354=1079;11337=692;23687=215;11290=139;27655=138;1329549=125;23063=72;13241=68;15851=23"}
P.starSources["1-3-2"]={dps=961.8,level=62,duration=97,packed="1=3035;11294=1714;1230700=1156;11354=698;11300=634;13241=499;11337=481;10610=477;27655=229;15851=168;11351=151;23687=143;11290=107;1329549=72;10301=53"}
P.starSources["1-3-3"]={dps=816,level=62,duration=141,packed="1=2427;11294=1967;11354=816;10610=700;1230700=589;11337=557;11300=413;23687=210;27655=193;13241=117;1329549=101;15851=40;23063=30"}
P.starSources["1-3-4"]={dps=1748.4,level=62,duration=108,packed="11294=4918;1=4816;11300=2694;10610=1468;11354=908;11337=656;1230700=637;23687=629;27655=368;11290=135;23063=106;13241=105;1329549=26;15851=14;10301=5"}
P.starSources["1-3-5"]={dps=884.7,level=62,duration=122,packed="1=3107;11294=1767;11354=949;11300=929;10610=801;11337=559;23687=262;27655=178;1329549=106;11290=87;13241=64;15851=38"}
P.starSources["1-3-6"]={dps=800.7,level=62,duration=127,packed="1=2831;11294=1632;11300=1250;11354=829;11337=469;10610=420;27655=160;1329549=134;23687=110;11290=94;13241=56;11351=24"}
P.starSources["1-3-7"]={dps=1046.7,level=63,duration=93,packed="1=2438;11294=2115;1230700=1613;11354=982;10610=827;11300=798;11337=624;1309323=569;23687=170;13241=156;1329549=133;11351=41"}
P.starSources["1-3-8"]={dps=793.8,level=62,duration=266,packed="1=2552;11294=2039;11300=1202;10610=579;11354=562;11337=480;27655=212;1329549=112;23687=105;11290=35;13241=22;23063=16;11351=11;1230700=5;22639=5"}
P.starSources["1-3-9"]={dps=1138.6,level=64,duration=466,packed="1=3604;11294=2079;11300=1130;11354=997;10610=721;11337=637;1309323=637;13241=454;1230700=434;1300240=258;1329549=164;1252543=100;1306683=61;11351=42;23063=41;11290=24;22639=3"}
P.starSources["1-4-1"]={dps=924.1,level=64,duration=80,packed="75=3455;14287=1796;20904=1419;13555=1366;1310786=1043;27655=163"}
P.starSources["1-4-2"]={dps=1057.7,level=64,duration=93,packed="75=3541;14287=1432;2643=1373;13555=1167;20904=985;1279715=620;1310786=493;14315=377;23063=188;1334709=144;27655=130;10301=127"}
P.starSources["1-4-3"]={dps=1141,level=64,duration=108,packed="75=3512;13555=2789;2643=2427;14287=1376;1310786=941;27655=148;14315=110;23063=67;1334709=40"}
P.starSources["1-4-4"]={dps=1218.6,level=64,duration=109,packed="75=5142;13555=1881;20904=1817;14287=1448;1310786=911;2643=556;1279715=338;27655=51;23063=42"}
P.starSources["1-4-5"]={dps=912.8,level=62,duration=114,packed="75=3366;20904=1665;14287=1498;13555=1233;1310786=1037;27655=188;29639=96;23063=45"}
P.starSources["1-4-6"]={dps=854.2,level=64,duration=109,packed="75=2935;20904=1877;13555=1482;14287=1360;1310786=798;27655=91"}
P.starSources["1-4-7"]={dps=1130,level=64,duration=94,packed="75=3192;13555=2837;2643=2702;14287=1347;1310786=821;13241=204;27655=198"}
P.starSources["1-4-8"]={dps=767,level=64,duration=233,packed="75=2979;14287=1183;13555=1135;20904=1106;1310786=695;14266=216;14301=184;27655=97;13241=32;10610=27;1=16"}
P.starSources["1-4-9"]={dps=1009.7,level=64,duration=437,packed="75=3075;14287=1278;13555=1264;2643=1263;20904=1024;1279715=886;1310786=379;13241=218;14315=170;1309005=163;27655=147;1334709=110;23063=52;10610=42;14266=14;1=12"}
P.starSources["1-5-1"]={dps=1112.6,level=62,duration=73,packed="1=2955;11300=2484;1241586=1439;11354=1034;1241590=902;11337=871;10610=716;11290=249;27655=140;23687=105;13241=86;1329549=78;1307696=67"}
P.starSources["1-5-2"]={dps=1127.6,level=62,duration=87,packed="1=2409;11300=2240;1241586=1481;1241590=1109;11337=1067;11354=949;10610=902;13241=396;27655=227;11290=161;15851=130;1329549=88;1307696=85;11351=31"}
P.starSources["1-5-3"]={dps=1115.8,level=61,duration=115,packed="1=2816;11300=2299;11354=1384;1241586=1384;1241590=1095;11337=1072;10610=518;27655=239;13241=116;23687=109;1329549=64;15851=31;23063=31"}
P.starSources["1-5-4"]={dps=1616.1,level=61,duration=105,packed="11300=4674;1241586=3137;1=3068;1241590=1943;11354=926;11337=776;10610=752;23687=331;13241=266;27655=220;1329549=40;15851=28"}
P.starSources["1-5-5"]={dps=1025.6,level=61,duration=107,packed="11300=2797;1=2101;1241586=1728;1241590=991;11354=958;11337=682;10610=529;23687=244;27655=129;1329549=49;13241=48"}
P.starSources["1-5-6"]={dps=837.4,level=62,duration=132,packed="11300=1905;1=1745;1241586=1351;11354=878;1241590=716;11337=714;10610=420;27655=207;11290=156;23687=97;1329549=59;13241=44;15851=42;1307696=40"}
P.starSources["1-5-7"]={dps=1119.3,level=62,duration=87,packed="11300=2502;1=2277;11354=1420;1241586=1313;11337=995;1241590=917;10610=646;1307696=256;27655=242;11290=216;13241=143;15851=110;23687=88;1329549=69"}
P.starSources["1-5-8"]={dps=766.8,level=62,duration=222,packed="11300=1811;1=1749;1241586=1160;1241590=724;11337=594;11354=568;10610=551;27655=146;11290=140;1329549=66;1307696=60;13241=45;-26067=33;15851=19"}
P.starSources["1-5-9"]={dps=1053.3,level=62,duration=461,packed="1=2388;11300=2291;1241586=1307;11354=1017;1241590=887;11337=815;10610=515;13241=367;27655=220;1307696=186;23687=168;11351=123;1329549=71;23063=57;15851=48;1252554=46;-26067=26"}
P.starSources["1-6-1"]={dps=976.7,level=65,duration=69,packed="1316697=3257;11713=2721;11672=2404;18881=746;11661=639"}
P.starSources["1-6-2"]={dps=1035.5,level=64,duration=59,packed="1316697=3365;11713=2920;11672=2542;18881=802;11661=705;1307288=21"}
P.starSources["1-6-3"]={dps=1061.2,level=65,duration=98,packed="11672=3199;1316697=2562;11713=2454;18881=844;603=838;11661=646;1307288=69"}
P.starSources["1-6-4"]={dps=1143.4,level=64,duration=96,packed="1316697=3995;11713=2718;11672=2708;11661=1159;18881=828;1307288=27"}
P.starSources["1-6-5"]={dps=999.2,level=64,duration=86,packed="1316697=3356;11713=2823;11672=2318;11661=742;18881=732;1307288=22"}
P.starSources["1-6-6"]={dps=857.6,level=64,duration=106,packed="1316697=2722;11713=2446;11672=2135;18881=626;11661=616;1307288=32"}
P.starSources["1-6-7"]={dps=933.7,level=64,duration=85,packed="11672=2473;11713=2427;1316697=2203;11661=827;603=813;18881=578;1307288=16"}
P.starSources["1-6-8"]={dps=683.3,level=64,duration=236,packed="1316697=2200;11713=2028;11672=1664;18881=527;11661=373;17926=38;1=3;1307288=0"}
P.starSources["1-6-9"]={dps=987.7,level=64,duration=410,packed="11713=3210;1316697=3006;11672=2222;11661=720;18881=710;1307288=10"}
P.starSources["1-7-1"]={dps=987.4,level=64,duration=79,packed="1=2185;439440=1710;10414=1475;15208=1428;10610=834;17364=586;408428=532;10581=503;17407=247;27655=171;13241=97;26363=87;15851=17"}
P.starSources["1-7-2"]={dps=1503,level=65,duration=87,packed="408428=4813;10581=3078;1=1573;15208=1281;10414=1068;13241=721;439440=632;17364=602;10448=584;10610=380;27655=172;17196=118;15851=8"}
P.starSources["1-7-3"]={dps=1066.5,level=64,duration=106,packed="439440=2023;1=1898;15208=1473;10414=1330;408428=1062;10581=934;17364=586;10610=536;10448=240;27655=187;17407=182;13241=136;10473=70;15851=7"}
P.starSources["1-7-4"]={dps=1519.3,level=62,duration=104,packed="1=2996;439440=2341;408428=2143;15208=2022;10581=1089;10610=1017;10414=952;10448=748;17364=684;350026=333;17407=273;23687=243;27655=235;13241=111;10301=6"}
P.starSources["1-7-5"]={dps=1033.1,level=64,duration=105,packed="1=2356;439440=2262;15208=1882;10414=1342;17364=696;10581=434;10610=387;10448=317;17407=263;27655=221;26363=66;13241=49;408428=47;15851=10"}
P.starSources["1-7-6"]={dps=633,level=62,duration=189,packed="439440=1135;1=1017;10414=948;15208=877;10448=515;17364=436;10581=318;10610=226;408428=200;15851=161;350026=145;17407=129;27655=107;23687=63;23063=50;10301=3"}
P.starSources["1-7-7"]={dps=934,level=65,duration=96,packed="1=1786;439440=1622;10414=1177;15208=987;408428=952;10581=817;10610=526;17364=518;10448=465;17407=177;23687=126;13241=120;15851=66"}
P.starSources["1-7-8"]={dps=722.2,level=63,duration=233,packed="1=1461;439440=1344;15208=874;10610=712;10414=708;17364=562;10448=308;408428=240;17407=207;10581=196;23687=148;27655=130;15851=118;350026=102;-10438=46;13241=36;23063=18;8042=10"}
P.starSources["1-7-9"]={dps=1523.1,level=65,duration=430,packed="408428=3929;10581=3036;1=1777;15208=1530;439440=1196;10448=729;10414=719;17364=567;10610=489;17196=429;1300240=220;13241=201;23063=170;27655=159;15851=33;17407=29;8042=12;9910=5"}
P.starSources["1-8-1"]={dps=1021.5,level=63,duration=82,packed="1=2576;9830=2533;9896=1933;9904=1237;22829=1152;10610=551;13241=72;9850=65;1269282=64;15851=32"}
P.starSources["1-8-2"]={dps=796.6,level=63,duration=116,packed="9830=1919;1=1878;9896=1665;9904=1253;10610=577;9850=267;1269282=236;22829=112;15851=59"}
P.starSources["1-8-3"]={dps=1008.8,level=63,duration=113,packed="9896=2554;1=2318;9830=1912;9904=1822;10610=782;22829=388;13241=169;1269282=96;15851=48"}
P.starSources["1-8-4"]={dps=1569.7,level=62,duration=134,packed="9830=5868;1=3672;22829=2114;9896=1826;9904=1187;10610=917;13241=61;15851=50"}
P.starSources["1-8-5"]={dps=1038.9,level=63,duration=100,packed="9830=2981;1=2356;9896=2332;9904=1357;10610=652;22829=565;13241=70;1269282=45;15851=31"}
P.starSources["1-8-6"]={dps=796.8,level=63,duration=140,packed="9830=2058;1=1960;9896=1891;9904=961;10610=550;22829=341;9835=81;13241=61;1269282=38;15851=27"}
P.starSources["1-8-7"]={dps=916.2,level=63,duration=140,packed="9896=2574;1=2186;9904=1877;9830=1576;10610=631;13241=104;22829=95;15851=66;1269282=31;9850=22"}
P.starSources["1-8-8"]={dps=697.6,level=63,duration=251,packed="9830=1768;1=1576;9896=1389;9904=1184;10610=521;22829=339;9850=108;15851=35;1269282=32;13241=23"}
P.starSources["1-8-9"]={dps=1063.4,level=63,duration=506,packed="9830=3310;1=2384;9896=2294;9904=1289;10610=735;13241=211;22829=156;1269282=119;27655=117;15851=20"}
P.starSources["1-9-1"]={dps=1006.8,level=64,duration=87,packed="75=3408;-883=2600;20904=1385;13555=1085;-1293248=868;14287=410;1293527=231;27655=81"}
P.starSources["1-9-2"]={dps=828,level=63,duration=134,packed="75=2492;-883=2008;13555=870;-1293248=728;20904=712;2643=567;1279715=505;14287=189;1293527=151;27655=57"}
P.starSources["1-9-3"]={dps=936.5,level=64,duration=124,packed="-883=2271;75=2260;13555=1994;2643=1327;-1293248=612;1293527=156;14266=155;14315=152;27655=121;14287=116;20904=101;1334709=100"}
P.starSources["1-9-4"]={dps=1344.2,level=64,duration=114,packed="75=4951;-883=3690;1279715=1113;13555=898;20904=859;-1293248=767;2643=647;1293527=209;14287=168;27655=139"}
P.starSources["1-9-5"]={dps=917.9,level=64,duration=125,packed="75=2976;-883=2414;20904=1177;13555=1066;-1293248=870;14287=294;1293527=201;27655=84;14266=78;1=20"}
P.starSources["1-9-6"]={dps=775.9,level=64,duration=158,packed="-883=2435;75=2274;20904=959;13555=887;-1293248=676;1293527=182;14287=140;27655=88;1=47;14301=37;14266=35"}
P.starSources["1-9-7"]={dps=737.7,level=64,duration=130,packed="-883=2203;75=1932;13555=1796;20904=677;-1293248=486;1293527=110;14287=69;2643=65;27655=38"}
P.starSources["1-9-8"]={dps=708.4,level=64,duration=252,packed="75=2251;-883=1978;20904=880;13555=860;-1293248=544;1293527=164;14301=79;14287=76;27655=75;1=62;10610=59;14266=34;2643=22"}
P.starSources["1-9-9"]={dps=1009.9,level=64,duration=470,packed="75=2711;-883=2486;13555=1316;20904=978;1279715=737;-1293248=696;2643=424;1293527=173;14287=142;14315=124;27655=101;1334709=81;14266=42;1=34;10610=30;14301=23"}
P.starSources["1-10-1"]={dps=963.4,level=64,duration=84,packed="18809=2392;10199=1998;10151=1930;412545=947;10274=840;10207=732;1239700=720;10202=56;1449=19"}
P.starSources["1-10-2"]={dps=860.2,level=64,duration=87,packed="10151=2027;18809=1884;10199=1475;10274=1154;412545=728;10207=715;1239700=620"}
P.starSources["1-10-3"]={dps=911.7,level=65,duration=118,packed="18809=2362;10199=1917;10274=1222;10207=1008;10151=938;412545=908;1239700=463;13021=298"}
P.starSources["1-10-4"]={dps=1104.3,level=64,duration=118,packed="10207=2919;18809=2368;10199=1903;10274=1217;1239700=1113;412545=873;13021=460;10151=190"}
P.starSources["1-10-5"]={dps=1008.9,level=64,duration=100,packed="18809=2554;10199=1923;10274=1755;10151=1567;412545=983;10207=762;1239700=546"}
P.starSources["1-10-6"]={dps=682.9,level=64,duration=139,packed="18809=2217;10207=1652;10199=1571;412545=651;10274=420;1239700=318"}
P.starSources["1-10-7"]={dps=768.7,level=64,duration=98,packed="18809=1748;10151=1743;10199=1537;10274=896;412545=677;10207=525;1239700=496;13021=64"}
P.starSources["1-10-8"]={dps=642.6,level=64,duration=287,packed="18809=1981;10199=1686;10207=1410;412545=644;10274=362;1239700=316;13021=24;5019=4"}
P.starSources["1-10-9"]={dps=1160.5,level=64,duration=420,packed="10216=1928;18809=1856;10199=1561;10151=1520;1279990=1143;412545=1064;10274=628;13021=492;10207=470;1239700=360;13241=223;2120=129;10202=114;1279983=105;5019=12"}
P.starSources["1-11-1"]={dps=1297.4,level=64,duration=79,packed="1325758=3475;1=2350;16511=2237;11275=1401;10610=996;11290=975;11354=605;11300=307;11337=156;14278=116;13241=103;1329549=96;27655=77;23063=51;15851=28"}
P.starSources["1-11-2"]={dps=1213.2,level=62,duration=106,packed="1325758=3111;1=2032;16511=1965;11275=1141;11290=928;10610=902;11354=655;13241=538;11300=219;23063=214;11337=171;14278=110;15851=91;1329549=50;9910=5"}
P.starSources["1-11-3"]={dps=1167.5,level=64,duration=106,packed="1325758=2879;16511=2020;1=1976;11275=1168;11290=1139;10610=1005;11354=705;11300=240;13241=158;23063=89;14278=80;1329549=80;27655=74;11337=49;15851=13"}
P.starSources["1-11-4"]={dps=1690.3,level=64,duration=101,packed="16511=5077;1=3738;1325758=2928;10610=1613;11275=1278;11354=783;11290=626;23687=508;11337=173;11300=111;14278=47;1329549=22"}
P.starSources["1-11-5"]={dps=1090.9,level=64,duration=105,packed="1325758=2710;16511=1973;1=1799;11275=1270;11290=983;10610=968;11354=770;11337=190;1329549=99;14278=77;13241=70"}
P.starSources["1-11-6"]={dps=895.7,level=64,duration=135,packed="1325758=2657;1=1497;16511=1461;11290=907;11275=890;10610=582;11354=434;27655=165;11337=152;1329549=69;13241=66;14278=34;23063=29;15851=16"}
P.starSources["1-11-7"]={dps=1168.5,level=64,duration=96,packed="1325758=3138;16511=2009;1=1881;11275=1147;10610=986;11290=983;11354=782;13241=173;11337=155;27655=142;14278=94;23063=86;1329549=81;15851=28"}
P.starSources["1-11-8"]={dps=897.2,level=62,duration=233,packed="1325758=1991;16511=1963;1=1750;11275=881;10610=815;11290=604;11354=359;11337=169;27655=145;11300=116;1329549=72;14278=67;13241=22;15851=18"}
P.starSources["1-11-9"]={dps=1100.6,level=64,duration=430,packed="1325758=2692;1=2029;16511=1755;11275=1358;11290=930;11354=691;10610=636;13241=201;27655=166;12562=150;11337=128;14278=101;1329549=82;11300=66;15851=20"}
P.starSources["1-12-1"]={dps=795.3,level=64,duration=83,packed="15208=3567;10605=1687;10448=990;408428=711;-10438=327;10414=240;408477=199;13241=102;408484=77;26363=52"}
P.starSources["1-12-2"]={dps=1138.3,level=64,duration=100,packed="408428=3381;15208=2278;10581=2036;10605=1327;10448=840;408477=421;10414=389;13241=331;23063=193;408484=187"}
P.starSources["1-12-3"]={dps=1089.3,level=64,duration=115,packed="10605=4563;10448=1674;408428=1392;15208=1318;10581=1024;408484=421;408477=147;13241=118;10414=104;439440=42;23063=39;26363=34;1=16"}
P.starSources["1-12-4"]={dps=1374.2,level=64,duration=106,packed="15208=5898;10605=3865;408477=1462;10448=825;10581=593;408428=473;408484=464;10414=85;26363=78"}
P.starSources["1-12-5"]={dps=704.6,level=62,duration=201,packed="15208=3707;10605=1255;10448=916;408477=502;-10438=220;408428=207;10581=97;26363=63;10414=47;408484=31;1=1"}
P.starSources["1-12-6"]={dps=646.8,level=64,duration=136,packed="15208=2874;10605=1303;10448=980;408477=571;408428=265;-10438=265;26363=87;13241=47;408484=46;23063=30"}
P.starSources["1-12-7"]={dps=1009,level=64,duration=84,packed="10605=3737;15208=1496;10448=1283;408428=1231;10581=980;10414=433;408484=328;408477=264;13241=171;26363=167"}
P.starSources["1-12-8"]={dps=563.4,level=64,duration=253,packed="15208=2516;10605=1043;10448=905;408477=456;408428=288;10581=249;408484=66;-10438=60;13241=34;26363=18"}
P.starSources["1-12-9"]={dps=1082.9,level=63,duration=510,packed="15208=3335;10605=2353;408428=1726;10581=1494;10448=1005;408477=545;408484=163;13241=71;-10438=63;10414=42;26363=25;23063=8"}
P.starSources["1-13-1"]={dps=1004,level=63,duration=66,packed="1326082=3450;1239700=1902;10199=1604;10274=1455;18809=1234;412545=256;8445=79;1308132=32;1308131=28"}
P.starSources["1-13-2"]={dps=984,level=63,duration=81,packed="10274=2517;1326082=1982;1239700=1805;10199=1725;18809=1152;1302309=362;1308132=107;412545=72;8445=61;1308131=57"}
P.starSources["1-13-3"]={dps=1040.2,level=63,duration=109,packed="1326082=2391;10274=1771;18809=1751;10199=1691;1239700=1689;412545=538;1302309=230;8445=217;1308131=66;1308132=58"}
P.starSources["1-13-4"]={dps=1385.2,level=63,duration=96,packed="1239700=3533;10274=3433;18809=2073;10199=1931;1326082=1753;412545=601;1302309=253;1308131=134;1308132=74;8445=67"}
P.starSources["1-13-5"]={dps=917.2,level=63,duration=90,packed="1326082=2523;10274=1789;10199=1620;1239700=1524;18809=1207;412545=447;8445=61"}
P.starSources["1-13-6"]={dps=837.6,level=63,duration=101,packed="10274=2107;18809=1560;1239700=1524;10199=1486;1326082=1146;412545=160;1308131=154;1308132=141;8445=98"}
P.starSources["1-13-7"]={dps=732.3,level=63,duration=99,packed="1326082=1638;10199=1492;18809=1366;10274=989;1239700=905;10202=269;8445=264;412545=257;1302309=108;1308132=23;122=13"}
P.starSources["1-13-8"]={dps=636.4,level=63,duration=233,packed="10274=1379;10199=1375;1239700=1103;18809=1080;1326082=1026;412545=263;8445=58;1308131=28;1302309=26;1308132=23"}
P.starSources["1-13-9"]={dps=1064.1,level=64,duration=489,packed="10202=2684;10274=1556;1326082=1540;10199=1333;18809=1148;1239700=830;1302309=424;412545=364;133=195;10216=168;8445=121;1279990=102;1308131=88;1308132=85;122=3;1=0"}
P.starSources["1-14-1"]={dps=899.3,level=65,duration=79,packed="75=1724;14266=1355;13555=1288;14287=1119;2643=930;1=613;14271=488;10610=458;14301=428;27655=244;1310536=131;14315=97;20904=81;1334709=36"}
P.starSources["1-14-2"]={dps=1080.1,level=64,duration=110,packed="75=2020;2643=1967;14287=1184;13555=1181;14266=960;14271=728;14315=569;13241=470;1334709=414;1=363;1279715=346;1310536=187;27655=153;20904=136;10610=123"}
P.starSources["1-14-3"]={dps=840.2,level=65,duration=122,packed="75=2116;2643=1622;13555=1416;14287=1085;14266=727;14315=273;13241=195;14271=181;27655=170;1334709=167;20904=124;1=104;10610=95;1310536=68;1306765=59"}
P.starSources["1-14-4"]={dps=1109.8,level=64,duration=119,packed="75=2971;2643=1674;14287=1400;13555=1309;14266=949;1=724;10610=473;14315=467;14271=465;27655=215;1310536=150;1334709=116;14301=106;20904=62;15851=17"}
P.starSources["1-14-5"]={dps=941.7,level=65,duration=105,packed="75=2193;14266=1520;13555=1311;14287=1247;2643=699;14271=565;20904=545;14301=374;27655=228;1=212;10610=202;1310536=146;1306765=90;13241=80;14268=5"}
P.starSources["1-14-6"]={dps=810.4,level=65,duration=121,packed="75=2185;13555=1142;14266=970;14287=913;2643=768;14301=544;14271=536;20904=262;1310536=242;10610=197;1=155;27655=103;1306765=87"}
P.starSources["1-14-7"]={dps=931.7,level=65,duration=100,packed="75=2242;2643=1944;13555=1230;14266=1192;14287=1140;1334709=467;14315=414;10610=356;27655=78;20904=67;1=64;1306765=61;14271=54;1310536=7"}
P.starSources["1-14-8"]={dps=611.6,level=65,duration=243,packed="75=1537;14266=971;13555=902;14287=799;14301=403;2643=348;20904=286;14271=239;27655=151;1=142;10610=110;1310536=93;1306765=76;14315=32;1334709=28"}
P.starSources["1-14-9"]={dps=1097.8,level=65,duration=444,packed="75=1957;2643=1527;14315=1288;13555=1130;14287=1096;1279715=990;14266=789;1334709=665;14271=414;13241=271;10610=267;1=197;27655=144;1310536=126;1306765=108;15851=11"}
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
P.starSources["1-17-1"]={dps=852.3,level=62,duration=111,packed="1=2028;11567=1887;10610=1021;23894=798;20647=752;1680=582;462891=390;412613=341;11585=290;27655=179;1310222=131;7373=61;23063=58;15851=6"}
P.starSources["1-17-2"]={dps=1054.3,level=61,duration=91,packed="1=2130;20569=1528;1680=1197;20647=1042;10610=990;23894=873;11567=754;462891=695;13241=403;27655=290;412613=210;11574=145;15851=96;11585=83;23063=41;10301=32;1310222=25;7373=11"}
P.starSources["1-17-3"]={dps=1023.3,level=61,duration=123,packed="20569=2926;1=1963;1680=1363;10610=1272;23894=765;462891=569;20647=464;412613=453;27655=246;23063=109;11567=46;15851=32;7373=26"}
P.starSources["1-17-4"]={dps=1685.4,level=61,duration=112,packed="1=3109;11567=3013;20569=2612;20647=2021;23894=1598;10610=1526;1680=830;412613=570;462891=548;27655=364;11585=167;11574=139;13241=108;402927=107;7373=59;23063=40;1310222=25;15851=17"}
P.starSources["1-17-5"]={dps=950.3,level=61,duration=115,packed="11567=2298;1=2245;20647=1096;23894=886;10610=779;1680=559;412613=416;1310222=264;462891=217;27655=210;11585=196;11574=137;7373=64;13241=60;23063=39;15851=22;10301=14"}
P.starSources["1-17-6"]={dps=684.5,level=61,duration=128,packed="1=1657;11567=1267;10610=878;23894=806;20647=543;1680=471;11585=306;462891=279;412613=235;27655=149;11574=104;1310222=71;7373=31;23063=31;15851=16"}
P.starSources["1-17-7"]={dps=1242.2,level=61,duration=88,packed="20569=3444;1=2369;1680=1505;20647=1204;10610=1125;462891=803;23894=760;412613=406;27655=302;13241=220;11585=111;23063=98;15851=52;7373=22"}
P.starSources["1-17-8"]={dps=688.8,level=61,duration=239,packed="1=1768;11567=1184;23894=929;10610=778;20647=742;1680=615;462891=281;412613=196;27655=177;11574=79;1310222=39;13241=31;11585=24;7373=22;23063=17;15851=6"}
P.starSources["1-17-9"]={dps=1183.8,level=61,duration=452,packed="1=2289;11567=1594;20569=1245;1680=1144;10610=1118;23894=976;20647=972;462891=717;412613=437;13241=347;27655=296;11574=165;11585=153;23063=114;10301=94;1310222=75;7373=51;15851=43;402927=10"}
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
P.starSources["2-2-1"]={dps=1395.3,level=63,duration=117,packed="21553=2253;1=1812;10610=1754;20647=1341;20569=1236;1680=1132;12723=900;412613=685;11585=680;1310200=596;1310222=408;11574=271;23687=266;27655=198;11567=120;26654=98;7373=74;15851=74;402927=54"}
P.starSources["2-2-2"]={dps=1202.8,level=64,duration=104,packed="1=1635;20569=1608;21553=1396;1680=1313;11585=1213;10610=1118;12723=896;1310200=738;412613=575;11574=423;20647=255;23687=234;1310222=209;26654=109;15851=103;27655=102;11567=71;9910=22;7373=10"}
P.starSources["2-2-3"]={dps=886.1,level=63,duration=90,packed="21553=1504;1=1327;11585=1176;11567=1093;10610=939;412613=577;1310200=576;20647=552;1310222=424;11574=328;23687=169;1680=134;7373=39;15851=23"}
P.starSources["2-2-4"]={dps=1051.9,level=64,duration=99,packed="1=1765;21553=1574;20647=1529;10610=1284;1310200=1011;1680=660;412613=466;11585=399;13241=364;11567=358;1310222=308;11574=296;12723=184;23687=93;20569=82;26654=81;7373=48;15851=14;20615=4"}
P.starSources["2-2-5"]={dps=1206.2,level=64,duration=68,packed="21553=1968;10610=1773;1=1717;11567=1379;20647=1190;11585=1171;412613=649;1310200=588;1310222=482;11574=363;1680=336;27655=199;23687=136;7373=84;15851=26"}
P.starSources["2-2-6"]={dps=1003.8,level=63,duration=215,packed="21553=2047;1=1468;10610=1340;11585=713;11567=683;20647=563;1310222=448;1680=430;412613=402;12723=372;1310200=294;20569=285;11574=273;26654=214;23687=191;27655=135;1269282=64;7373=61;402927=33;15851=23"}
P.starSources["2-2-7"]={dps=1097.8,level=64,duration=125,packed="21553=1917;1=1605;10610=1548;12723=859;20569=763;1310200=715;1680=599;11574=480;11585=445;11567=417;20647=406;412613=399;1310222=343;27655=177;13241=126;7373=79;23687=46;15851=40;9910=14"}
P.starSources["2-2-8"]={dps=1371.4,level=64,duration=74,packed="11567=2771;10610=2474;21553=2339;1=1323;11585=1296;20647=927;1310200=867;412613=623;1310222=403;11574=304;27655=176;23687=114;7373=60;15851=38"}
P.starSources["2-2-9"]={dps=941.3,level=63,duration=257,packed="21553=1336;1=1203;10610=1124;20647=973;1680=862;12723=673;11567=531;20569=513;11585=501;1310222=398;412613=302;11574=265;27655=174;1310200=168;26654=145;23687=138;1269282=54;15851=22;402927=20;7373=9;20615=2"}
P.starSources["2-2-10"]={dps=990.1,level=63,duration=197,packed="21553=1747;10610=1552;1=1391;11567=1206;20647=1097;11585=934;412613=495;1310200=472;1310222=375;11574=305;23687=124;27655=121;7373=81"}
P.starSources["2-2-11"]={dps=1168.5,level=64,duration=165,packed="1680=1793;1=1747;21553=1401;20569=1304;10610=1280;12723=771;412613=599;1310200=540;11585=509;11574=434;1300240=285;1310222=257;26654=191;23063=178;20647=146;23687=119;15851=104;9910=13;7373=5;402927=3;6554=3"}
P.starSources["2-2-12"]={dps=1425.7,level=64,duration=150,packed="21553=2771;10610=1924;1=1555;11567=1353;1310222=938;11585=933;1310200=840;1680=681;412613=623;12723=567;20569=485;11574=363;23687=359;23063=195;13241=190;26654=131;20647=119;27655=110;7373=85;15851=35"}
P.starSources["2-2-13"]={dps=1092.1,level=64,duration=169,packed="21553=1921;1=1875;10610=1385;11585=1102;1310200=948;20647=937;11567=577;412613=509;1680=452;1310222=353;11574=316;12723=170;27655=100;23687=92;7373=71;20569=43;26654=40;15851=29"}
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
P.starSources["2-8-1"]={dps=1183.5,level=62,duration=87,packed="9830=2987;9896=2862;1=2366;9904=1470;10610=875;13241=610;22829=610;15851=53"}
P.starSources["2-8-2"]={dps=1024.2,level=63,duration=85,packed="9830=2730;1=2323;9896=2251;9904=1528;10610=786;22829=313;13241=226;15851=67;9910=18"}
P.starSources["2-8-3"]={dps=844.1,level=62,duration=85,packed="9830=2514;1=1778;9896=1408;9904=1196;10608=852;22829=627;13241=67"}
P.starSources["2-8-4"]={dps=1058,level=63,duration=91,packed="9830=2765;1=2060;9896=1683;9904=1515;22829=1171;10610=776;13241=559;15851=52"}
P.starSources["2-8-5"]={dps=1098.4,level=63,duration=55,packed="9830=2805;1=2510;9896=2460;9904=1822;22829=706;10610=554;13241=99;15851=27"}
P.starSources["2-8-6"]={dps=885.6,level=61,duration=225,packed="9830=2280;1=1986;9896=1790;9904=1468;10608=560;22829=497;13241=120;9850=61;1269270=44;15851=40;9910=10"}
P.starSources["2-8-7"]={dps=1008.7,level=63,duration=122,packed="9830=2792;1=2291;9896=2015;9904=1524;22829=786;10610=463;13241=148;15851=43;9910=24"}
P.starSources["2-8-8"]={dps=1205.6,level=63,duration=65,packed="1=3085;9830=2931;9896=2003;9904=1541;22829=1056;10610=1025;9850=275;13241=94;15851=47"}
P.starSources["2-8-9"]={dps=818.2,level=61,duration=237,packed="1=2157;9830=1980;9896=1625;9904=1342;22829=498;10610=288;13241=117;10608=68;9850=67;1269270=38"}
P.starSources["2-8-10"]={dps=968.2,level=61,duration=197,packed="9830=2486;1=2205;9896=2180;9904=1624;22829=646;10608=473;13241=35;15851=32"}
P.starSources["2-8-11"]={dps=1021.2,level=63,duration=163,packed="9896=2332;1=2296;9830=2276;9904=1551;10610=746;22829=742;13241=152;15851=117"}
P.starSources["2-8-12"]={dps=1317.8,level=63,duration=139,packed="9830=3439;1=3065;9896=2642;9904=1795;22829=1056;10610=907;13241=274"}
P.starSources["2-8-13"]={dps=1062.3,level=63,duration=167,packed="9830=2695;9896=2326;1=2280;9904=1603;10610=840;22829=575;13241=277;15851=25"}
P.starSources["2-4-1"]={dps=1236,level=64,duration=121,packed="75=3056;1279715=2198;13555=1554;20904=1459;14287=1428;2643=1228;1310786=640;13241=407;1309005=221;27655=126;10301=44"}
P.starSources["2-4-2"]={dps=1173.9,level=64,duration=112,packed="75=3294;2643=2902;13555=2116;14287=1351;1310786=771;20904=333;1309005=291;14266=180;13241=161;23063=157;27655=137;10301=46"}
P.starSources["2-4-3"]={dps=866.2,level=64,duration=88,packed="75=3621;14287=1760;20904=1293;13555=1251;1310786=548;1309005=100;27655=89"}
P.starSources["2-4-4"]={dps=1057.6,level=64,duration=111,packed="75=4160;14287=1593;13555=1555;20904=1129;1310786=857;2643=452;1279715=315;27655=267;13241=151;1309005=99"}
P.starSources["2-4-5"]={dps=1200.1,level=64,duration=73,packed="75=4845;14287=2210;20904=2080;13555=1180;1310786=1126;27655=289;1309005=154;23063=117"}
P.starSources["2-4-6"]={dps=911.4,level=61,duration=295,packed="75=3486;13555=1753;14287=1284;20904=763;2643=757;1310786=673;27655=134;29639=122;23063=108;13241=32;10301=2"}
P.starSources["2-4-7"]={dps=1059.3,level=64,duration=146,packed="75=4064;13555=1854;14287=1565;2643=1476;20904=607;1310786=510;27655=188;1309005=180;23063=104;14266=43"}
P.starSources["2-4-8"]={dps=1025.2,level=64,duration=86,packed="75=4504;20904=1744;14287=1467;13555=1275;1310786=1012;27655=119;1309005=76;23063=56"}
P.starSources["2-4-9"]={dps=902.2,level=64,duration=186,packed="75=2302;2643=2111;13555=1738;14287=896;20904=538;1310786=358;1279715=344;1309005=219;27655=207;13241=188;23063=94;14266=24;10301=3"}
P.starSources["2-4-10"]={dps=953.2,level=64,duration=145,packed="75=3836;14287=1705;13555=1357;20904=1316;1310786=980;27655=135;1309005=110;23063=91"}
P.starSources["2-4-11"]={dps=1154.9,level=64,duration=151,packed="13555=2985;75=2933;2643=2490;-883=1219;14287=527;1279715=470;1309005=288;23063=181;27655=144;14315=93;1334709=88;1310786=66;20904=65"}
P.starSources["2-4-12"]={dps=1126.3,level=64,duration=178,packed="75=4118;20904=1787;13555=1409;14287=1308;1279715=1239;1310786=872;23063=185;27655=171;1309005=124;2643=50"}
P.starSources["2-4-13"]={dps=1003.4,level=64,duration=202,packed="75=3450;13555=1802;14287=1315;20904=1236;2643=792;1310786=535;13241=200;1279715=190;14315=149;1309005=148;27655=74;14301=70;1334709=28;23063=27;1=17"}
P.starSources["2-11-1"]={dps=1310,level=63,duration=103,packed="1325758=3684;16511=2269;1=2079;11275=1250;10610=1100;11290=1014;11354=487;13241=379;11337=247;27655=172;15851=117;11300=113;1306933=80;1329549=69;14278=39"}
P.starSources["2-11-2"]={dps=1203.2,level=62,duration=93,packed="1325758=3220;16511=2128;1=1596;11275=1211;11290=1171;10610=816;11354=615;13241=322;11337=290;27655=271;14278=146;15851=100;1306933=89;1329549=50;10301=7"}
P.starSources["2-11-3"]={dps=998.4,level=63,duration=102,packed="1325758=2390;16511=1774;1=1602;10610=894;11290=892;11275=727;11354=516;11300=443;11337=217;27655=189;14278=155;1306933=77;23063=49;1329549=47;15851=12"}
P.starSources["2-11-4"]={dps=1237.6,level=63,duration=91,packed="1325758=3005;1=2175;16511=2165;11275=1138;10610=1040;11290=985;11354=768;11337=322;13241=286;11300=129;1306933=106;27655=102;14278=89;1329549=66"}
P.starSources["2-11-5"]={dps=1260.9,level=63,duration=63,packed="1325758=3435;1=2098;16511=1904;10610=1479;11275=1287;11290=1080;11354=583;11337=315;14278=126;13241=94;1329549=59;1306933=58;15851=45;27655=45"}
P.starSources["2-11-6"]={dps=911,level=62,duration=318,packed="1325758=2234;1=1762;16511=1668;11290=926;11275=872;10610=517;11354=398;11337=169;14278=156;11300=90;23687=89;13241=80;1329549=59;1306933=56;23063=31"}
P.starSources["2-11-7"]={dps=1245.6,level=62,duration=119,packed="1325758=3473;16511=2223;1=2136;11275=1215;11290=1054;10610=889;11354=483;27655=259;11337=243;14278=195;13241=116;1306933=72;1329549=58;15851=32;10301=5"}
P.starSources["2-11-8"]={dps=1355.6,level=63,duration=69,packed="1325758=3495;16511=2697;1=2262;11275=1235;11290=995;10610=835;11300=596;11354=585;11337=276;27655=147;1306934=114;1306933=107;13241=74;1329549=72;14278=67"}
P.starSources["2-11-9"]={dps=938,level=63,duration=168,packed="1325758=2355;16511=1754;1=1435;11275=1112;11290=819;10610=593;11354=440;11337=241;13241=204;11300=138;27655=94;14278=65;1329549=40;1306933=38;1306934=30;7918=22"}
P.starSources["2-11-10"]={dps=1183.8,level=63,duration=122,packed="1325758=3147;1=2156;16511=2052;11275=1056;11290=935;10610=779;11354=631;11337=311;27655=183;11300=99;1306933=98;1306934=88;15851=84;1329549=72;14278=67;13241=50;23063=31"}
P.starSources["2-11-11"]={dps=1041.8,level=62,duration=257,packed="1325758=3001;1=1758;16511=1712;11275=1033;11290=955;10610=676;11354=655;11337=205;14278=148;23687=102;11300=88;1329549=45;1306933=24;23063=16"}
P.starSources["2-11-12"]={dps=1361.1,level=62,duration=162,packed="1325758=3539;1=2442;16511=2271;11275=1461;11290=1177;10610=928;11354=700;11337=247;13241=243;14278=183;27655=148;1306933=96;1329549=84;23063=79;15851=13"}
P.starSources["2-11-13"]={dps=1277.9,level=63,duration=156,packed="1325758=3373;1=2595;16511=2052;10610=1167;11290=1132;11275=1074;11354=520;14278=234;11337=206;27655=163;13241=88;1306933=71;1329549=68;15851=36"}
P.starSources["2-0-1"]={dps=1090.9,level=61,duration=206,packed="10894=4754;18807=2919;10947=1560;19280=952;1309636=722"}
P.starSources["2-0-2"]={dps=1014.1,level=62,duration=108,packed="18807=3620;10894=2560;10947=1967;19280=956;1309636=860;13241=131;11351=48"}
P.starSources["2-0-3"]={dps=805.4,level=63,duration=156,packed="18807=3638;10894=1686;10947=1368;19280=687;1309636=674"}
P.starSources["2-0-4"]={dps=890.8,level=63,duration=140,packed="18807=2939;10894=2184;10947=1459;1309636=1171;19280=951;13241=204"}
P.starSources["2-0-5"]={dps=897.8,level=62,duration=82,packed="18807=3484;10894=1755;10947=1736;19280=1004;1309636=998"}
P.starSources["2-0-6"]={dps=839,level=63,duration=164,packed="10894=2883;18807=2360;10947=1512;1309636=754;19280=748;13241=133"}
P.starSources["2-0-7"]={dps=887.1,level=62,duration=144,packed="18807=3396;10894=2257;10947=1550;19280=874;1309636=794"}
P.starSources["2-0-8"]={dps=786.1,level=62,duration=106,packed="18807=3264;10894=1562;10947=1421;19280=1011;1309636=603"}
P.starSources["2-0-9"]={dps=809.3,level=61,duration=357,packed="10894=3647;18807=1915;19280=1192;10947=853;1309636=399;1269282=88;5019=0"}
P.starSources["2-0-10"]={dps=824.2,level=62,duration=130,packed="18807=3239;10947=1758;10894=1421;19280=1035;1309636=789"}
P.starSources["2-0-11"]={dps=1073.4,level=62,duration=192,packed="10894=5025;18807=2152;10947=1164;19280=1081;1309636=657;15239=308;13241=238;11351=109"}
P.starSources["2-0-12"]={dps=918.8,level=63,duration=202,packed="18807=3510;10894=1762;10947=1694;19280=1031;1309636=826;13241=204;11351=81;23063=81"}
P.starSources["2-0-13"]={dps=892.3,level=63,duration=228,packed="18807=2908;10894=2598;10947=1606;19280=986;1309636=665;13241=140;11351=20"}
P.starSources["2-6-1"]={dps=1182,level=62,duration=120,packed="11682=3599;11713=3221;1316697=2038;11672=1567;18881=558;13241=373;11661=235;23063=228"}
P.starSources["2-6-2"]={dps=1276.1,level=62,duration=110,packed="11713=4685;11672=4570;1316697=2194;18881=566;11661=557;13241=143;23063=45"}
P.starSources["2-6-3"]={dps=944.5,level=62,duration=88,packed="1316697=3089;11713=2525;11672=2261;11661=883;18881=638;23063=50"}
P.starSources["2-6-4"]={dps=977.2,level=62,duration=109,packed="1316697=3408;11713=2672;11672=2172;18881=735;11661=430;13241=252;11682=103"}
P.starSources["2-6-5"]={dps=1143.9,level=61,duration=75,packed="1316697=3198;11713=3060;11672=2508;11661=1086;18881=749;-1122=512;17926=183;22699=144"}
P.starSources["2-6-6"]={dps=881.9,level=62,duration=146,packed="1316697=2862;11713=2537;11672=2139;11661=681;18881=399;23063=200"}
P.starSources["2-6-7"]={dps=945.6,level=62,duration=144,packed="11713=2870;11672=2778;1316697=2646;18881=627;11661=382;17926=93;23063=58"}
P.starSources["2-6-8"]={dps=894,level=62,duration=85,packed="1316697=2686;11713=2508;11672=1787;-1122=1093;18881=652;11661=160;23063=54"}
P.starSources["2-6-9"]={dps=1004.6,level=62,duration=148,packed="11713=3091;1316697=2523;11672=2252;603=1063;18881=607;11661=274;13241=140;23063=97"}
P.starSources["2-6-10"]={dps=978.9,level=61,duration=126,packed="1316697=3383;11713=2495;11672=2315;18881=752;11661=736;17926=70;23063=38"}
P.starSources["2-6-11"]={dps=1412.6,level=63,duration=171,packed="11682=7597;11713=2751;11672=1844;603=388;1316697=322;23063=305;18881=297;13241=282;11661=180;17283=161"}
P.starSources["2-6-12"]={dps=1164.7,level=62,duration=166,packed="1316697=3967;11713=3104;11672=2408;11661=1028;18881=825;23063=315"}
P.starSources["2-6-13"]={dps=1040.4,level=62,duration=189,packed="1316697=3391;11713=2919;11672=2538;18881=783;11661=700;13241=73"}
P.starSources["2-5-1"]={dps=1041.9,level=62,duration=125,packed="11300=2467;1=2266;1241586=1448;11354=1064;11337=935;1241590=850;10610=387;13241=332;11290=154;23063=134;17283=125;1329549=69;15851=64;1307696=52;11351=49;1300240=23"}
P.starSources["2-5-2"]={dps=1216.9,level=61,duration=122,packed="11300=3220;1=3118;1241586=1479;1241590=1055;11354=1041;11337=897;10610=605;-26067=255;13241=154;1329549=95;15851=95;1307696=89;11351=64"}
P.starSources["2-5-3"]={dps=964.1,level=62,duration=90,packed="11300=2244;1=2157;1241586=1349;11354=955;1241590=883;11337=822;10610=432;27655=248;11290=214;13241=88;1307696=79;1329549=68;23063=68;11351=24;15851=8"}
P.starSources["2-5-4"]={dps=1107.8,level=62,duration=113,packed="1=2706;11300=2616;1241586=1341;11354=1090;1241590=990;11337=948;10610=560;11290=307;27655=221;1329549=76;13241=71;1307696=46;15851=41;23063=36;11351=27"}
P.starSources["2-5-5"]={dps=1140.4,level=61,duration=72,packed="1=3022;11300=2667;1241586=1821;11354=991;11337=893;1241590=835;10610=622;-26067=231;1307696=90;1329549=85;13241=77;11351=40;15851=31"}
P.starSources["2-5-6"]={dps=969.3,level=62,duration=243,packed="1=2286;11300=2260;1241586=1480;1241590=919;11354=902;11337=882;10610=661;1307696=139;1329549=82;13241=32;11351=26;15851=24"}
P.starSources["2-5-7"]={dps=1034.6,level=62,duration=143,packed="1=2485;11300=2455;1241586=1239;11354=1021;1241590=869;11337=796;10610=738;1307696=196;27655=173;13241=123;1329549=75;11351=59;15851=59;11290=58"}
P.starSources["2-5-8"]={dps=1117.7,level=62,duration=88,packed="11300=2571;1=2514;1241586=1699;1241590=1190;11354=1088;11337=777;10610=693;11290=258;13241=92;23063=84;1307696=81;1329549=75;11351=31;15851=24"}
P.starSources["2-5-9"]={dps=933.6,level=62,duration=239,packed="11300=2237;1=2039;1241586=1472;11354=1105;1241590=850;11337=650;10610=437;11290=154;1307696=92;1329549=71;23063=69;15851=62;11351=54;13241=44"}
P.starSources["2-5-10"]={dps=1022.6,level=62,duration=247,packed="11300=2647;1=2268;1241586=1481;11354=1056;1241590=1009;11337=816;10610=584;11290=80;1329549=71;1307696=66;23063=62;15851=40;13241=24;11351=20"}
P.starSources["2-5-11"]={dps=1025.1,level=63,duration=151,packed="1=2197;11300=2138;1241586=1131;11354=980;11337=978;1241590=845;10610=705;11290=246;23063=218;27655=166;13241=146;11351=130;15851=115;1252543=109;1329549=67;1307696=44;1769=38"}
P.starSources["2-5-12"]={dps=1283.3,level=63,duration=177,packed="11300=3177;1=2846;1241586=1766;11354=1111;1241590=1021;10610=875;11337=801;1307696=248;13241=202;23687=191;11290=167;27655=160;23063=111;1329549=78;11351=62;15851=17"}
P.starSources["2-5-13"]={dps=1115,level=63,duration=204,packed="11300=3120;1=2186;1241586=1642;11354=1019;1241590=996;11337=882;10610=724;27655=204;11290=87;1329549=83;23063=63;1307696=56;11351=38;13241=29;15851=21"}
P.starSources["2-13-1"]={dps=1431.1,level=62,duration=114,packed="10202=7100;1239700=1668;1326082=1440;10274=1336;10199=1172;18809=1089;1302309=316;412545=190"}
P.starSources["2-13-2"]={dps=1141.1,level=63,duration=100,packed="1239700=2983;10199=2067;1326082=2036;10274=1869;18809=1864;412545=456;1302309=137"}
P.starSources["2-13-3"]={dps=877.5,level=63,duration=83,packed="10274=2469;1326082=1827;1239700=1752;10199=1420;18809=1087;412545=148;1302309=74"}
P.starSources["2-13-4"]={dps=1193.1,level=63,duration=86,packed="1239700=2354;1326082=2131;10274=2039;10199=1875;18809=1650;10202=1328;412545=553"}
P.starSources["2-13-5"]={dps=1290.9,level=63,duration=60,packed="1326082=3149;10274=2968;1239700=2626;10199=2084;18809=1616;412545=376;1302309=90"}
P.starSources["2-13-6"]={dps=920,level=63,duration=127,packed="10274=2740;10199=1950;1239700=1895;18809=1356;1326082=603;412545=507;1302309=149"}
P.starSources["2-13-7"]={dps=898.7,level=63,duration=120,packed="10274=2702;10199=1819;1239700=1723;18809=1241;1326082=954;412545=385;1302309=161"}
P.starSources["2-13-8"]={dps=861.1,level=63,duration=78,packed="10199=1881;10274=1780;1239700=1720;1326082=1642;18809=1236;412545=276;1302309=77"}
P.starSources["2-13-9"]={dps=911.3,level=63,duration=152,packed="10274=2515;10199=1679;1239700=1653;1326082=1342;18809=1107;10202=363;1302309=228;412545=225"}
P.starSources["2-13-10"]={dps=973.1,level=63,duration=107,packed="10274=2692;1239700=2052;10199=1697;18809=1520;1326082=1414;412545=253;1302309=104"}
P.starSources["2-13-11"]={dps=1403.9,level=63,duration=115,packed="10202=6245;10216=2402;1279990=1619;10274=909;1239700=688;10199=566;18809=537;412545=412;1302309=400;1326082=261"}
P.starSources["2-13-12"]={dps=1179.5,level=63,duration=148,packed="10274=2887;1239700=2307;10199=1862;18809=1764;10202=1396;412545=591;1326082=458;10216=337;1279990=105;133=54;1302309=37"}
P.starSources["2-13-13"]={dps=939.3,level=63,duration=170,packed="10274=2247;1239700=2131;10199=1697;18809=1425;1326082=848;412545=502;10202=371;1302309=93;133=79"}
P.starSources["2-7-1"]={dps=1407.7,level=62,duration=120,packed="408428=2419;1=2222;10581=1888;439440=1638;15208=1402;10414=1387;10610=820;17364=721;10448=564;13241=465;23063=257;27655=108;15851=88;10473=66;26363=33"}
P.starSources["2-7-2"]={dps=1354.9,level=63,duration=110,packed="408428=2451;1=2429;439440=1831;10581=1554;15208=1514;10414=953;10610=887;10448=677;17364=463;27655=192;13241=160;23063=138;1300240=132;26363=110;15851=57"}
P.starSources["2-7-3"]={dps=806,level=63,duration=90,packed="1=1555;15208=1219;439440=919;10414=863;17364=617;408428=558;10610=541;10581=524;10473=405;10448=377;27655=149;26363=126;23687=86;13241=59;23063=53;15851=8"}
P.starSources["2-7-4"]={dps=1034.2,level=61,duration=109,packed="1=2045;15208=1599;10414=1395;439440=1288;408428=683;17364=627;10581=581;10610=514;10448=512;350026=327;15851=282;27655=196;13241=164;26363=70;23063=59"}
P.starSources["2-7-5"]={dps=1196,level=61,duration=75,packed="439440=2040;15208=1951;1=1915;10414=1466;10610=1009;408428=832;17364=711;10581=574;10448=476;350026=294;27655=239;23687=123;15851=117;13241=100;23063=59;26363=55"}
P.starSources["2-7-6"]={dps=1059.2,level=61,duration=145,packed="439440=1837;1=1762;15208=1481;10414=1191;408428=964;17364=692;10581=658;10448=487;10610=372;350026=282;13241=231;23687=229;15851=194;27655=149;23063=30;26363=24;-10438=10"}
P.starSources["2-7-7"]={dps=1110.3,level=63,duration=144,packed="1=2211;439440=1805;15208=1579;408428=1085;10448=901;10414=828;10581=815;17364=632;10610=600;27655=195;23687=126;26363=106;23063=68;13241=57;10473=57;15851=39"}
P.starSources["2-7-8"]={dps=1041.8,level=62,duration=85,packed="1=2124;439440=2078;15208=1673;10414=1017;10448=715;17364=628;408428=626;10610=574;10581=548;10473=195;27655=115;13241=78;26363=46"}
P.starSources["2-7-9"]={dps=1061,level=61,duration=138,packed="1=1588;408428=1387;439440=1366;15208=1262;10414=1187;10610=910;10581=903;17364=523;10448=383;350026=237;15851=226;27655=185;23687=172;13241=150;26363=73;23063=59"}
P.starSources["2-7-10"]={dps=1013,level=63,duration=125,packed="1=2094;439440=1881;15208=1541;10414=1124;408428=772;17364=691;10448=598;10581=591;10610=444;27655=132;23687=94;23063=88;26363=60;15851=19"}
P.starSources["2-7-11"]={dps=1685.2,level=61,duration=178,packed="408428=4175;10581=3657;1=1624;15208=1390;15851=1256;439440=1011;10414=916;10610=660;17364=520;10448=460;13241=323;23063=280;350026=248;27655=167;26363=82;23687=46;8042=37"}
P.starSources["2-7-12"]={dps=1404.2,level=60,duration=174,packed="1=3038;439440=2555;15208=2000;10414=1419;408428=1169;10581=943;10610=725;10448=673;17364=673;350026=402;15851=155;27655=151;23063=95;26363=44"}
P.starSources["2-7-13"]={dps=1092.2,level=61,duration=199,packed="1=2138;439440=1667;15208=1619;10414=1230;408428=840;17364=751;10448=606;10581=599;10610=455;350026=276;15851=256;23687=197;27655=169;23063=71;13241=31;26363=19"}
P.starSources["2-12-1"]={dps=1280.6,level=64,duration=118,packed="10605=3956;15208=3553;408428=1529;10581=1508;10448=780;408484=526;408477=408;13241=272;10414=175;26363=99"}
P.starSources["2-12-2"]={dps=1341.6,level=64,duration=118,packed="10605=4477;15208=2779;10448=1983;10581=1800;408428=599;408477=535;10414=338;408484=306;13241=217;10444=160;26363=108;1=67;10610=47"}
P.starSources["2-12-3"]={dps=846.8,level=64,duration=139,packed="15208=4197;10605=1718;10448=792;10581=673;408477=643;10414=312;26363=67;408484=45;10444=13;1=9"}
P.starSources["2-12-4"]={dps=837.4,level=63,duration=117,packed="15208=3965;10605=1863;10448=803;408477=478;10581=291;408428=281;10414=244;408484=166;-10438=112;26363=106;10473=65"}
P.starSources["2-12-5"]={dps=937.8,level=64,duration=73,packed="15208=5373;10605=1395;10448=1025;408477=834;10414=423;10581=328"}
P.starSources["2-12-6"]={dps=842.7,level=64,duration=150,packed="15208=2823;10605=2764;10448=681;10414=584;10581=515;408484=388;408477=374;408428=133;26363=83;10473=50;-10438=20;10444=8;1=5"}
P.starSources["2-12-7"]={dps=1050.4,level=64,duration=152,packed="15208=3941;10605=3899;10448=1450;10581=758;408477=304;26363=90;10414=62"}
P.starSources["2-12-8"]={dps=802.4,level=64,duration=101,packed="15208=4524;10605=1373;10448=826;408477=538;10581=314;10414=280;408484=125;23063=43"}
P.starSources["2-12-9"]={dps=1000.6,level=64,duration=150,packed="10605=3487;15208=2726;10448=920;10581=717;408428=676;408484=614;408477=495;10414=257;26363=80;10444=20;1=12;403=0"}
P.starSources["2-12-10"]={dps=943.3,level=64,duration=124,packed="15208=4591;10605=1608;408477=992;10448=921;10581=633;10414=472;26363=66;408484=50;13241=42;1=37;10444=19"}
P.starSources["2-12-11"]={dps=1318.7,level=64,duration=146,packed="10605=4033;10581=2306;10448=2070;15208=2009;408428=1492;408484=701;408477=395;10414=125;26363=56"}
P.starSources["2-12-12"]={dps=1045.1,level=64,duration=181,packed="15208=4462;10605=1726;10581=1105;10448=899;408477=714;408428=602;10414=384;13241=229;23063=131;408484=98;10444=43;1=25;26363=24;10610=10"}
P.starSources["2-12-13"]={dps=977.4,level=64,duration=212,packed="15208=4691;10605=2004;10448=927;10581=805;408477=627;408428=326;10414=267;408484=72;26363=37;10444=11;1=8"}
P.starSources["2-14-1"]={dps=1309.9,level=65,duration=95,packed="75=3330;2643=1970;14287=1204;14266=1169;13555=1134;14315=905;14271=592;1334709=502;13241=462;1=356;20904=292;1310536=258;27655=232;-26067=207;14301=199;10610=137;1306765=110;14268=39"}
P.starSources["2-14-2"]={dps=1227.9,level=65,duration=106,packed="2643=2679;75=2382;13555=1389;14266=1289;14287=1029;14271=672;14315=565;10610=472;1=377;1334709=340;27655=266;1310536=187;13241=183;-26067=178;14301=171;14268=59;1306765=42"}
P.starSources["2-14-3"]={dps=704.3,level=65,duration=80,packed="75=1807;20904=1255;13555=1191;14287=858;14266=778;10610=447;14301=198;1=117;13241=109;14271=94;14268=90;1306765=67;1310536=34"}
P.starSources["2-14-4"]={dps=1067.6,level=65,duration=107,packed="75=2874;13555=1707;20904=1201;14287=1082;2643=945;14266=833;14271=646;14315=409;10610=212;1310536=198;14301=193;23063=153;1306765=75;1334709=70;14268=47;1=31"}
P.starSources["2-14-5"]={dps=1181.8,level=65,duration=60,packed="75=3270;14266=1651;20904=1606;13555=1380;14287=1191;14301=715;14271=624;10610=388;1=328;27655=316;13241=175;1310536=127;1306765=26;14268=21"}
P.starSources["2-14-6"]={dps=849.9,level=65,duration=141,packed="75=2163;13555=1439;2643=1105;14287=907;14266=698;20904=489;14271=381;10610=264;1=187;14315=185;1310536=148;14301=112;27655=104;1334709=90;1306765=85;23063=74;19434=38;14268=28"}
P.starSources["2-14-7"]={dps=1127,level=65,duration=130,packed="75=2712;13555=1893;2643=1487;14266=1301;14287=1081;14271=587;20904=527;14315=333;10610=288;1310536=181;27655=174;1334709=153;14301=145;13241=130;1=112;1306765=68;23063=60;14268=37"}
P.starSources["2-14-8"]={dps=1015.8,level=65,duration=88,packed="75=2716;14266=1291;13555=1197;20904=1177;14287=1031;14271=688;10610=531;2643=382;1=332;14301=243;27655=209;1310536=166;13241=111;14268=67;1306765=15"}
P.starSources["2-14-9"]={dps=932.5,level=66,duration=177,packed="75=2282;2643=1435;13555=1417;14266=782;14287=699;14271=501;14315=461;1334709=314;1=204;1279715=195;27655=180;10610=168;1310536=162;20904=154;14301=115;13241=103;23063=86;14268=43;1306765=23"}
P.starSources["2-14-10"]={dps=871.6,level=66,duration=122,packed="75=2221;20904=1370;13555=1177;14287=1013;14266=842;14301=459;14271=457;10610=366;1=180;1306765=131;1310536=128;2643=120;27655=84;13241=77;14268=52;23063=40"}
P.starSources["2-14-11"]={dps=1470.8,level=66,duration=209,packed="1279715=2333;13555=2154;2643=2001;14315=1875;75=1681;14266=1082;1334709=1074;10610=468;14287=417;14271=379;13241=326;23063=292;27655=165;1=164;1310536=144;1306765=110;14268=42"}
P.starSources["2-14-12"]={dps=1115,level=66,duration=166,packed="75=3265;13555=1426;14266=1089;14287=1084;20904=1034;2643=675;14315=661;14271=483;10610=400;1279715=312;1310536=187;1334709=175;27655=174;1306765=123;1=34;14268=27"}
P.starSources["2-14-13"]={dps=1194.1,level=66,duration=193,packed="75=2751;13555=2270;14266=1264;14287=1045;2643=995;20904=690;14271=678;14301=379;10610=299;1=286;14315=270;1279715=230;13241=227;1310536=189;27655=121;1334709=102;1306765=82;14268=38;23063=25"}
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
P.starSources["2-17-1"]={dps=1483.4,level=61,duration=100,packed="1=2685;20569=1794;11567=1750;10610=1479;1680=1400;20647=1317;23894=1087;462891=862;412613=587;13241=553;11574=287;27655=232;23063=200;11585=190;1305394=174;1310222=141;15851=42;7373=27;402927=26"}
P.starSources["2-17-2"]={dps=1370,level=62,duration=93,packed="20569=3129;1=2324;1680=1824;23894=1447;10610=1191;462891=1109;412613=680;27655=337;23687=332;11567=322;20647=285;13241=215;23063=154;1305394=147;1310222=94;11585=80;7373=24;15851=7"}
P.starSources["2-17-3"]={dps=805.8,level=62,duration=80,packed="1=1843;11567=1652;23894=1016;1680=821;20647=672;10610=580;462891=337;412613=325;11585=271;1310222=178;1305394=140;11574=114;27655=82;7373=28"}
P.starSources["2-17-4"]={dps=1142.6,level=61,duration=91,packed="20647=2961;1=2766;11567=1534;10610=1082;23894=749;1680=672;412613=504;462891=387;13241=211;27655=197;1305394=173;1310222=122;11585=34;15851=19;7373=16"}
P.starSources["2-17-5"]={dps=1233.5,level=62,duration=63,packed="1=2552;11567=2324;20647=1479;23894=1422;10610=990;1680=718;462891=588;412613=530;23687=357;11585=308;1310222=295;11574=226;13241=198;27655=185;1305394=112;15851=30;7373=19"}
P.starSources["2-17-6"]={dps=977.2,level=62,duration=136,packed="1=2276;23894=1066;1680=994;20647=991;11567=961;10610=813;20569=702;462891=445;412613=300;23687=278;13241=193;1310222=162;27655=151;11574=97;1305394=86;11585=86;15851=84;23063=83;7373=4"}
P.starSources["2-17-7"]={dps=1072.3,level=62,duration=119,packed="1=1907;20569=1562;1680=1186;10610=1137;11567=1003;20647=832;23894=753;462891=586;412613=445;27655=296;23687=249;1305394=199;11585=173;1310222=140;13241=119;11574=81;15851=30;7373=24"}
P.starSources["2-17-8"]={dps=1119.8,level=62,duration=81,packed="1=2571;11567=2018;20647=1395;23894=1300;10610=1280;1680=707;412613=423;462891=380;11574=242;27655=202;11585=173;1305394=169;1310222=117;23687=87;13241=72;15851=62"}
P.starSources["2-17-9"]={dps=906.1,level=62,duration=168,packed="1=2078;20569=1318;1680=1275;23894=879;10610=736;462891=639;20647=621;412613=340;27655=211;11585=163;1305394=161;23063=133;13241=122;23687=117;11567=95;1310222=62;402927=43;11574=35;15851=30;7373=3"}
P.starSources["2-17-10"]={dps=1104.3,level=62,duration=104,packed="11567=2192;1=2058;10610=1538;20647=1346;23894=1261;1680=551;412613=536;462891=369;11585=369;27655=257;23687=160;1310222=139;1305394=100;11574=57;13241=50;7373=33;15851=27"}
P.starSources["2-17-11"]={dps=1223.2,level=61,duration=177,packed="20569=2363;1=2209;1680=1804;462891=1130;10610=1027;20647=920;23894=838;412613=646;23063=401;27655=264;13241=259;1305394=232;15851=135;6554=3"}
P.starSources["2-17-12"]={dps=1377.6,level=62,duration=135,packed="11567=2711;1=2688;23894=1431;10610=1212;1680=1077;462891=670;1310222=647;20647=567;412613=567;20569=450;1305394=404;11585=385;27655=278;23687=229;23063=178;11574=169;7373=107;15851=4"}
P.starSources["2-17-13"]={dps=1145,level=61,duration=156,packed="1=2988;10610=1473;11567=1461;20647=1425;23894=1073;1680=794;462891=586;412613=533;11574=204;13241=178;1310222=168;27655=165;1305394=142;20569=95;11585=91;15851=39;7373=34"}
P.starSources["2-3-1"]={dps=1092.3,level=61,duration=128,packed="1=3390;11294=2131;11300=1377;10610=1109;11337=935;11354=927;1230700=622;1329549=198;27655=175;15851=59"}
P.starSources["2-3-2"]={dps=1180.7,level=63,duration=130,packed="1=3857;11294=2449;11300=1543;11354=1123;11337=937;10610=725;1230700=505;27655=231;23687=199;1329549=170;1307696=42;15851=26"}
P.starSources["2-3-3"]={dps=864.6,level=62,duration=143,packed="1=2739;11294=1626;11300=1459;10610=937;11337=795;11354=773;1329549=191;11290=75;23687=49"}
P.starSources["2-3-4"]={dps=804.9,level=61,duration=135,packed="1=2558;11294=2084;11300=966;11354=864;10610=593;11337=469;27655=204;1329549=142;11290=106;1230700=53;1769=10"}
P.starSources["2-3-5"]={dps=1041.5,level=62,duration=86,packed="1=3659;11294=2270;11300=1308;11354=1068;11337=800;10610=613;1329549=218;27655=165;11290=154;23687=120;15851=39"}
P.starSources["2-3-6"]={dps=961,level=63,duration=151,packed="1=3375;11294=2052;11300=852;11337=800;10610=759;11354=757;1230700=342;27655=177;1329549=161;23687=139;1307696=88;11290=71;15851=36"}
P.starSources["2-3-7"]={dps=1088.3,level=63,duration=172,packed="1=3369;11294=2279;11354=1064;11300=996;10610=986;11337=762;1230700=645;23687=201;1329549=194;1307696=183;27655=120;15851=74;1769=9"}
P.starSources["2-3-8"]={dps=1051,level=61,duration=99,packed="1=3393;11294=2128;11300=1656;11354=998;10610=938;11337=714;27655=357;1329549=172;11290=111;15851=43"}
P.starSources["2-3-9"]={dps=749.7,level=63,duration=173,packed="1=2347;11294=1658;11354=741;11300=726;11337=654;10610=498;1230700=483;27655=199;1329549=107;1307696=53;15851=30"}
P.starSources["2-3-10"]={dps=989.1,level=63,duration=136,packed="1=3331;11294=2114;11300=1342;11354=1009;11337=858;10610=830;27655=196;1329549=161;15851=37;1307696=14"}
P.starSources["2-3-11"]={dps=931.5,level=63,duration=244,packed="1=2949;11294=1667;11300=1160;11354=1001;11337=782;10610=766;1230700=571;27655=179;1329549=170;1307696=55;1769=14"}
P.starSources["2-3-12"]={dps=1241.9,level=63,duration=201,packed="1=4708;11294=2255;11300=1513;11354=1167;11337=739;10610=689;1230700=589;1329549=226;27655=205;23687=183;1307696=115;15851=29"}
P.starSources["2-3-13"]={dps=993.8,level=63,duration=244,packed="1=3562;11294=2177;11300=1316;11354=997;11337=701;10610=510;27655=210;1329549=175;23687=151;11290=52;1307696=46;15851=41"}
P.starSources["2-16-1"]={dps=1461.9,level=63,duration=107,packed="1280349=3801;20424=1927;1=1864;20966=1290;10333=1224;10610=1206;1300240=911;25713=585;24239=439;13241=381;23063=349;27655=171;20286=164;1260198=140;15851=129;10301=21;9910=17"}
P.starSources["2-16-2"]={dps=946.6,level=62,duration=107,packed="1280349=1887;1=1412;20424=1412;20966=970;10333=821;10610=712;25713=474;15851=441;24239=407;350026=380;20286=279;13241=127;27655=107;10301=36"}
P.starSources["2-16-3"]={dps=785.4,level=61,duration=161,packed="20424=1489;1=1446;25713=987;10610=759;20966=627;10333=569;1280349=488;24239=284;20286=253;10314=218;27655=210;350026=169;17407=113;1260198=105;15851=87;13241=49"}
P.starSources["2-16-4"]={dps=1168.3,level=62,duration=96,packed="20424=2060;1=2027;24239=1136;20966=1037;1280349=942;10610=907;10333=809;25713=779;10314=646;350026=399;15851=368;13241=181;20286=168;27655=148;1260198=74"}
P.starSources["2-16-5"]={dps=895.4,level=62,duration=72,packed="20424=2195;1=1621;20966=1227;10333=963;1280349=656;10610=637;25713=472;350026=350;24239=322;27655=139;13241=109;15851=100;1260198=100;1252554=64"}
P.starSources["2-16-6"]={dps=920.4,level=63,duration=140,packed="20424=2256;1=1768;10610=1010;10333=942;1280349=937;20966=860;25713=679;24239=201;13241=195;20286=121;1260198=107;27655=89;15851=34;10301=6"}
P.starSources["2-16-7"]={dps=961.6,level=62,duration=148,packed="1=1783;20424=1682;10333=1117;1280349=1081;10610=931;20966=913;25713=546;24239=378;15851=301;350026=282;20286=230;27655=153;13241=99;1260198=98;10301=22"}
P.starSources["2-16-8"]={dps=920.7,level=62,duration=87,packed="20424=2045;1=1966;20966=1045;10333=944;1280349=675;25713=564;15851=439;350026=394;24239=391;10610=337;20286=185;1260198=82;27655=81;13241=60"}
P.starSources["2-16-9"]={dps=829,level=63,duration=158,packed="20424=1669;1280349=1601;1=1281;20966=882;10333=704;10610=691;25713=485;24239=470;20286=151;13241=144;1260198=103;27655=84;15851=24"}
P.starSources["2-16-10"]={dps=1057.3,level=62,duration=128,packed="20424=2521;1=1583;20966=1162;10333=1146;10610=1113;1280349=796;25713=575;24239=348;15851=326;20286=323;350026=294;27655=234;13241=76;1260198=75"}
P.starSources["2-16-11"]={dps=1740,level=62,duration=251,packed="1280349=6074;15851=2513;20424=1920;1=1746;20966=1028;10610=890;10333=826;25713=562;13241=387;1252554=317;24239=309;350026=258;27655=189;23063=149;1260198=105;4068=86;20286=31;10301=8;9910=2"}
P.starSources["2-16-12"]={dps=1188.2,level=63,duration=181,packed="1=2562;20424=2339;1280349=1828;20966=1253;10333=1223;10610=1209;25713=787;13241=232;24239=195;20286=148;27655=102;15851=4"}
P.starSources["2-16-13"]={dps=1055.4,level=62,duration=206,packed="1=2344;20424=2317;20966=1027;10610=1009;1280349=867;10333=840;25713=580;24239=495;15851=321;350026=275;20286=159;27655=146;1260198=116;13241=51;10301=4;9910=2"}
P.starSources["3-14-1"]={dps=1103.1,level=61,duration=306,packed="1279715=2590;75=1834;2643=1675;14315=1343;1334709=1065;13555=922;14287=380;14266=289;1=166;20904=166;14271=143;10610=135;27655=127;23063=116;17407=40;1310536=39"}
P.starSources["3-18-1"]={dps=1108.2,level=62,duration=378,packed="1279949=7381;10181=2035;10202=527;10161=447;10274=410;10230=142;1240047=72;1260198=68;1=0"}
P.starSources["3-11-1"]={dps=997.7,level=61,duration=423,packed="1325758=2353;1=1712;16511=1471;11275=1090;11290=961;10610=802;11354=582;23687=236;27655=164;14278=131;11337=127;13241=115;1329549=59;11300=58;11351=53;23063=45;15851=18"}
P.starSources["3-19-1"]={dps=1082.2,level=61,duration=336,packed="11682=6001;1293813=1981;11668=818;18932=667;18871=480;1243339=391;11713=258;603=179;17926=48"}
P.starSources["3-1-1"]={dps=1182.2,level=62,duration=662,packed="11682=7118;-688=1032;11668=855;17923=838;1282385=546;603=403;23063=319;11713=269;13241=234;17924=165;17926=27;11771=12;10610=3;1=1"}
P.starSources["3-10-1"]={dps=1245.8,level=63,duration=698,packed="10202=4613;18809=1359;10207=1296;10199=1003;412545=866;13021=855;1302309=657;1449=522;10216=490;1279990=354;120=253;1260198=79;122=78;133=34"}
P.starSources["3-4-1"]={dps=1028,level=64,duration=363,packed="75=2687;1279715=1982;2643=1458;13555=1332;14287=930;20904=740;1310786=667;27655=184;13241=151;23063=102;1=23;10610=23"}
P.starSources["3-0-1"]={dps=954.2,level=62,duration=652,packed="10894=5310;18807=1386;10947=1209;19280=821;1309636=556;23063=131;13241=95;28382=23;5019=10;1=0"}
P.starSources["3-17-1"]={dps=1076.5,level=62,duration=292,packed="1=2241;1680=1383;20647=1374;10610=1115;23894=865;462891=752;11567=648;20569=628;412613=465;1305394=285;1310222=254;11585=234;27655=224;13241=123;23063=81;11574=48;402927=22;7373=11;11581=10;20615=2"}
P.starSources["3-6-1"]={dps=1047.2,level=61,duration=497,packed="11682=5077;11672=1784;11713=1709;1316697=850;18881=553;11661=464;17926=35"}
P.starSources["3-13-1"]={dps=1891,level=63,duration=326,packed="10202=12918;1449=2474;1302309=1103;1239700=607;10199=529;1326082=500;18809=400;10274=163;412545=127;10230=45;133=42;1=0"}
P.starSources["3-3-1"]={dps=901.8,level=62,duration=328,packed="1=2948;11294=1996;11354=947;11300=894;10610=757;11337=651;1329549=157;1260198=135;27655=123;1230700=120;13241=84;11290=76;23063=69;11275=31;15851=30"}
P.starSources["3-9-1"]={dps=960.6,level=65,duration=408,packed="75=2241;-883=2240;1279715=969;13555=940;20904=661;-1293248=628;2643=405;14315=380;1334709=282;14287=229;1293527=152;1309005=105;13241=105;27655=84;1=77;23063=73;10610=23;14266=13"}
P.starSources["3-5-1"]={dps=939.3,level=61,duration=374,packed="11300=2434;1=1952;1241586=1407;11354=876;1241590=814;11337=706;10610=561;27655=159;23687=129;11290=99;23063=84;1329549=55;18980=52;15851=34;13241=31"}
P.starSources["3-2-1"]={dps=1027.1,level=61,duration=528,packed="21553=1597;1=1408;10610=1199;20569=1099;1680=1011;11585=641;1310222=595;12723=556;412613=352;20647=291;20240=264;1310200=240;11574=236;11567=222;27655=190;23063=108;13241=89;26654=72;402927=39;15851=35;7373=26;20615=2"}
P.starSources["3-16-1"]={dps=1026.2,level=63,duration=549,packed="1280349=3316;1=1477;20424=1271;10333=849;20966=765;24239=511;10610=434;25713=420;15851=285;13241=277;350026=234;20286=212;1307940=111;27655=100"}
P.starSources["3-7-1"]={dps=1197.6,level=61,duration=497,packed="408428=2780;10581=2445;1=1403;439440=1090;15208=1089;10448=619;10414=532;17364=495;10610=445;23063=353;10473=278;17407=123;27655=120;1265634=115;13241=45;-10438=18;26363=18;15851=9"}
P.starSources["3-8-1"]={dps=991.9,level=62,duration=322,packed="1278759=3353;9896=1478;1=1365;9830=1299;9904=1223;10610=458;1269282=247;13241=211;22829=113;15851=78;10301=61;9850=35"}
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
P.starSources["6-21-1"]={dps=629.4,level=65,duration=466,packed="20569=1402;23925=1229;11601=887;11567=736;11581=414;10610=341;20240=307;1=286;9910=230;11574=105;16624=87;27655=78;10301=49;23063=41;13241=37;20647=28;1291099=24;402927=11;20615=1"}
P.starSources["6-22-1"]={dps=649.1,level=65,duration=385,packed="9881=2221;414647=2021;1238070=729;1235827=421;10610=413;1=260;9910=169;9908=159;27655=86;1291099=8;15851=4"}
P.starSources["6-20-1"]={dps=915.5,level=61,duration=483,packed="1280349=3259;10301=1017;1=770;18818=712;9910=681;1239570=505;20418=402;10333=316;16624=304;20414=267;1260198=219;18817=159;10610=135;15851=125;456544=108;20286=65;350025=60;25713=52"}
P.starSources["7-23-1"]={dps=723.7,level=65,duration=84,packed="10329=3016;19943=2554;1311596=931;25903=736",healing=true,dispels=0,overheal="13.89%"}
P.starSources["7-23-2"]={dps=758.7,level=65,duration=124,packed="10329=3350;19943=1688;1311596=1496;25903=1053",healing=true,dispels=0,overheal="31.10%"}
P.starSources["7-23-3"]={dps=753.1,level=65,duration=115,packed="1311596=2230;10329=2178;19943=1689;25903=1434",healing=true,dispels=0,overheal="32.66%"}
P.starSources["7-23-4"]={dps=1022.4,level=65,duration=109,packed="10329=4492;1311596=2701;19943=1860;25903=1170",healing=true,dispels=0,overheal="30.62%"}
P.starSources["7-23-5"]={dps=734.6,level=65,duration=111,packed="1311596=2996;10329=1893;25903=1256;19943=1201",healing=true,dispels=0,overheal="40.54%"}
P.starSources["7-23-6"]={dps=576.8,level=65,duration=159,packed="1311596=2617;19943=1605;25903=1080;10329=466",healing=true,dispels=0,overheal="27.74%"}
P.starSources["7-23-7"]={dps=974.7,level=65,duration=102,packed="10329=3291;1311596=2628;19943=2541;25903=1288",healing=true,dispels=1,overheal="15.06%"}
P.starSources["7-23-8"]={dps=783.0,level=65,duration=269,packed="10329=3964;19943=1638;1311596=1323;25903=638;10310=268",healing=true,dispels=0,overheal="16.79%"}
P.starSources["7-23-9"]={dps=948.4,level=65,duration=484,packed="19943=3695;1311596=3472;25903=1454;10329=863",healing=true,dispels=7,overheal="16.06%"}
P.starSources["7-24-1"]={dps=1184.2,level=61,duration=111,packed="9858=3478;9841=3231;1238215=1860;18562=1312;9889=888;1328622=879;9856=193",healing=true,dispels=0,overheal="26.37%"}
P.starSources["7-24-2"]={dps=1143.9,level=61,duration=86,packed="9858=3199;9841=2939;1238215=2767;1328622=1082;9889=769;18562=650;8936=34",healing=true,dispels=0,overheal="22.72%"}
P.starSources["7-24-3"]={dps=962.8,level=61,duration=127,packed="9841=3002;9858=2828;1238215=1788;18562=1066;1328622=944",healing=true,dispels=0,overheal="36.13%"}
P.starSources["7-24-4"]={dps=1516.6,level=62,duration=122,packed="9858=7899;9841=3117;1238215=1891;1328622=1298;18562=615;9889=234;17534=112",healing=true,dispels=0,overheal="31.70%"}
P.starSources["7-24-5"]={dps=900.5,level=61,duration=107,packed="9858=2492;1238215=2415;9841=2105;18562=756;9889=566;1328622=550;8910=122",healing=true,dispels=0,overheal="28.17%"}
P.starSources["7-24-6"]={dps=610.5,level=61,duration=120,packed="9858=1827;9841=1744;1238215=1331;18562=664;1328622=521;8936=17",healing=true,dispels=0,overheal="56.43%"}
P.starSources["7-24-7"]={dps=932.1,level=61,duration=100,packed="9858=3365;9841=2483;1238215=1223;18562=975;9889=674;1328622=601",healing=true,dispels=0,overheal="33.56%"}
P.starSources["7-24-8"]={dps=875.7,level=61,duration=276,packed="9858=3226;9841=3182;18562=1186;1328622=605;1238215=450;9889=108",healing=true,dispels=0,overheal="34.77%"}
P.starSources["7-24-9"]={dps=1265.0,level=61,duration=411,packed="9841=3698;9858=3398;1238215=2248;1328622=1788;18562=822;8910=686;8936=10",healing=true,dispels=10,overheal="21.70%"}
P.starSources["7-25-1"]={dps=1137.7,level=63,duration=69,packed="10901=3115;1313381=2142;10961=2077;10917=2000;10929=1531;1328570=511",healing=true,dispels=0,overheal="20.62%"}
P.starSources["7-25-2"]={dps=937.4,level=63,duration=59,packed="10901=3643;1313381=1996;10917=1304;10929=1172;10961=785;10965=474;1328570=0",healing=true,dispels=0,overheal="26.29%"}
P.starSources["7-25-3"]={dps=990.0,level=62,duration=170,packed="10929=3410;1313381=2539;10961=2257;10917=1060;1328570=240;10901=203;10965=176;1260198=14",healing=true,dispels=0,overheal="19.54%"}
P.starSources["7-25-4"]={dps=1323.2,level=62,duration=131,packed="10929=4617;10961=4282;1313381=2768;10917=953;10901=361;1328570=251",healing=true,dispels=0,overheal="32.18%"}
P.starSources["7-25-5"]={dps=1123.8,level=63,duration=86,packed="10901=4472;1313381=2267;10961=1878;10917=1352;10929=872;10965=336;1328570=60",healing=true,dispels=0,overheal="21.24%"}
P.starSources["7-25-6"]={dps=856.0,level=62,duration=226,packed="10929=3599;1313381=2140;10961=1836;10917=698;10901=153;1328570=135;1260198=0",healing=true,dispels=0,overheal="27.37%"}
P.starSources["7-25-7"]={dps=850.9,level=63,duration=85,packed="10961=2551;10901=2232;1313381=2043;10917=867;10929=380;10965=237;1328570=200",healing=true,dispels=1,overheal="18.69%"}
P.starSources["7-25-8"]={dps=903.3,level=63,duration=267,packed="10929=3817;1313381=2818;10917=964;10901=506;10961=351;10965=318;1328570=242;1260198=17",healing=true,dispels=0,overheal="19.69%"}
P.starSources["7-25-9"]={dps=787.1,level=63,duration=410,packed="10901=3152;1313381=2139;10961=1846;10929=487;10917=148;1328570=76;1260198=24",healing=true,dispels=4,overheal="19.58%"}
P.starSources["7-26-1"]={dps=763.9,level=62,duration=84,packed="10396=3635;10623=1692;1239243=840;10468=574;-10463=481;10622=417",healing=true,dispels=0,overheal="23.60%"}
P.starSources["7-26-2"]={dps=707.3,level=62,duration=92,packed="10623=4891;1239243=1236;10468=455;10396=289;-10463=201",healing=true,dispels=0,overheal="28.60%"}
P.starSources["7-26-3"]={dps=592.9,level=62,duration=126,packed="10623=3949;1239243=987;10468=832;959=161",healing=true,dispels=0,overheal="33.81%"}
P.starSources["7-26-4"]={dps=931.0,level=60,duration=225,packed="10468=7301;10623=829;-10462=660;1239243=520",healing=true,dispels=0,overheal="17.67%"}
P.starSources["7-26-5"]={dps=564.6,level=62,duration=122,packed="10468=1734;10623=1452;10396=947;1239243=921;-10463=352;10622=239",healing=true,dispels=0,overheal="41.20%"}
P.starSources["7-26-6"]={dps=428.6,level=62,duration=148,packed="10623=2705;1239243=783;10468=437;-10463=233;959=128",healing=true,dispels=0,overheal="39.74%"}
P.starSources["7-26-7"]={dps=954.9,level=63,duration=91,packed="10623=4668;10396=2519;1239243=1200;10468=740;-10463=422",healing=true,dispels=0,overheal="20.63%"}
P.starSources["7-26-8"]={dps=689.6,level=62,duration=263,packed="10623=3358;1239243=1412;959=668;10468=547;10395=473;-10463=437",healing=true,dispels=0,overheal="10.30%"}
P.starSources["7-26-9"]={dps=777.7,level=64,duration=460,packed="10622=2667;10623=2455;1239243=1404;10396=675;-10463=456;10468=70;1260270=37;939=13",healing=true,dispels=0,overheal="12.33%"}
P.starSources["7-27-1"]={dps=807.0,level=61,duration=117,packed="10901=2866;10928=2174;10961=1846;1316991=928;10963=143;431624=112",healing=true,dispels=0,overheal="4.40%"}
P.starSources["7-27-2"]={dps=566.2,level=63,duration=122,packed="10901=3454;1316991=873;10929=467;10961=396;10916=362;431624=92;27779=18;1328570=0",healing=true,dispels=0,overheal="26.96%"}
P.starSources["7-27-3"]={dps=741.2,level=63,duration=134,packed="10901=4370;10929=1004;1316991=924;10961=676;10916=197;431624=121;1328570=120",healing=true,dispels=0,overheal="22.94%"}
P.starSources["7-27-4"]={dps=939.5,level=61,duration=156,packed="10928=3108;10961=3073;10901=1889;1316991=951;431624=267;10963=108",healing=true,dispels=0,overheal="6.60%"}
P.starSources["7-27-5"]={dps=724.0,level=61,duration=165,packed="10961=3494;10901=1435;10928=1150;1316991=676;10963=317;431624=168",healing=true,dispels=0,overheal="8.59%"}
P.starSources["7-27-6"]={dps=548.7,level=63,duration=154,packed="10901=3761;1316991=437;10929=418;10961=397;10916=310;1328570=124;431624=40",healing=true,dispels=0,overheal="19.54%"}
P.starSources["7-27-7"]={dps=641.7,level=63,duration=129,packed="10901=4243;1316991=954;10916=548;10929=547;431624=71;1328570=54",healing=true,dispels=0,overheal="15.00%"}
P.starSources["7-27-8"]={dps=599.8,level=63,duration=250,packed="10901=2298;10929=2182;1316991=876;10916=427;10961=161;431624=45;1328570=8",healing=true,dispels=0,overheal="23.42%"}
P.starSources["7-27-9"]={dps=757.6,level=63,duration=498,packed="10901=3333;1316991=1974;10916=1292;1328570=613;431624=180;10929=111;10961=73",healing=true,dispels=3,overheal="5.48%"}
P.starSources["8-23-1"]={dps=662.0,level=65,duration=139,packed="10328=3782;1311596=1571;19943=715;25903=553",healing=true,dispels=0,overheal="36.50%"}
P.starSources["8-23-2"]={dps=808.3,level=64,duration=151,packed="10328=3017;1311596=3005;19943=1205;25903=856",healing=true,dispels=0,overheal="44.32%"}
P.starSources["8-23-3"]={dps=897.1,level=63,duration=88,packed="10328=4579;1311596=2722;25903=1205;19943=466",healing=true,dispels=0,overheal="39.43%"}
P.starSources["8-23-4"]={dps=799.2,level=63,duration=100,packed="10328=3335;1311596=2525;25903=1206;10310=574;19943=353",healing=true,dispels=0,overheal="37.43%"}
P.starSources["8-23-5"]={dps=466.6,level=65,duration=104,packed="10328=2273;19943=1328;25903=708;1311596=357",healing=true,dispels=2,overheal="42.94%"}
P.starSources["8-23-6"]={dps=600.8,level=65,duration=182,packed="10328=2606;1311596=1535;19943=1009;25903=858",healing=true,dispels=0,overheal="38.18%"}
P.starSources["8-23-7"]={dps=620.6,level=65,duration=182,packed="1311596=2056;10328=1908;19943=1257;25903=984;1260198=0",healing=true,dispels=0,overheal="42.88%"}
P.starSources["8-23-8"]={dps=906.2,level=64,duration=122,packed="10328=5826;1311596=1423;19943=998;25903=814",healing=true,dispels=2,overheal="11.44%"}
P.starSources["8-23-9"]={dps=909.7,level=63,duration=167,packed="10328=7062;25903=1297;1311596=445;19943=293",healing=true,dispels=0,overheal="19.96%"}
P.starSources["8-23-10"]={dps=740.2,level=64,duration=156,packed="10328=3321;1311596=1561;19943=1523;25903=768;10310=228",healing=true,dispels=0,overheal="19.78%"}
P.starSources["8-23-11"]={dps=768.1,level=64,duration=191,packed="10328=5388;25903=1019;19943=896;1311596=377",healing=true,dispels=0,overheal="16.28%"}
P.starSources["8-23-12"]={dps=742.7,level=64,duration=225,packed="10328=4062;1311596=1934;25903=981;19943=448",healing=true,dispels=0,overheal="28.81%"}
P.starSources["8-23-13"]={dps=731.0,level=64,duration=308,packed="10328=3186;1311596=1733;19943=1391;25903=849;10310=151",healing=true,dispels=2,overheal="20.10%"}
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
P.starSources["8-25-1"]={dps=1404.9,level=61,duration=208,packed="10929=6431;1313381=4284;10961=1756;10917=706;10901=606;10965=146;1328570=120",healing=true,dispels=1,overheal="9.54%"}
P.starSources["8-25-2"]={dps=1230.4,level=61,duration=108,packed="10929=5275;1313381=3669;10901=1767;10961=935;10917=448;1328570=211",healing=true,dispels=0,overheal="19.12%"}
P.starSources["8-25-3"]={dps=1207.4,level=63,duration=85,packed="10929=5028;10961=3398;1313381=2787;10917=433;10901=283;1328570=145",healing=true,dispels=0,overheal="19.64%"}
P.starSources["8-25-4"]={dps=1117.5,level=63,duration=105,packed="10917=2800;10901=2596;10929=2447;10961=1283;1313381=1213;1328570=527;1277378=308",healing=true,dispels=0,overheal="18.20%"}
P.starSources["8-25-5"]={dps=731.1,level=61,duration=160,packed="10901=2193;1313381=1943;10929=1567;10917=1445;1277378=130;1328570=34",healing=true,dispels=2,overheal="26.17%"}
P.starSources["8-25-6"]={dps=685.9,level=61,duration=622,packed="10929=3597;1313381=2456;10901=312;10917=258;10965=74;2053=71;1328570=58;1277378=32",healing=true,dispels=14,overheal="20.43%"}
P.starSources["8-25-7"]={dps=1053.5,level=61,duration=243,packed="10929=5089;1313381=3049;10961=2065;10901=189;10927=61;10917=54;1328570=27",healing=true,dispels=0,overheal="20.45%"}
P.starSources["8-25-8"]={dps=1113.1,level=63,duration=93,packed="10901=4041;1313381=2712;10917=1467;10961=1373;10929=1268;1328570=269",healing=true,dispels=4,overheal="11.21%"}
P.starSources["8-25-9"]={dps=952.1,level=61,duration=261,packed="10929=4379;1313381=2469;10917=1269;10901=700;10965=384;1328570=225;6064=94",healing=true,dispels=1,overheal="24.01%"}
P.starSources["8-25-10"]={dps=1255.8,level=62,duration=221,packed="10929=4998;1313381=4382;10901=1566;10917=1216;10927=226;1328570=169",healing=true,dispels=0,overheal="17.96%"}
P.starSources["8-25-11"]={dps=1086.6,level=63,duration=187,packed="10929=3648;1313381=3402;10901=1965;10961=1138;10917=370;10927=324;1328570=20",healing=true,dispels=0,overheal="15.72%"}
P.starSources["8-25-12"]={dps=1392.1,level=61,duration=272,packed="10929=8096;1313381=4435;10901=575;10961=408;10927=329;1277378=78",healing=true,dispels=0,overheal="21.15%"}
P.starSources["8-25-13"]={dps=1413.3,level=62,duration=191,packed="10929=6054;1313381=3625;10961=1759;10917=1510;10901=762;1328570=367;1277378=57",healing=true,dispels=1,overheal="12.51%"}
P.starSources["8-26-1"]={dps=892.0,level=63,duration=116,packed="10622=7723;1239243=939;10396=258",healing=true,dispels=0,overheal="35.25%"}
P.starSources["8-26-2"]={dps=1140.5,level=63,duration=100,packed="10623=6455;10622=2963;1239243=1856;10468=132",healing=true,dispels=0,overheal="10.57%"}
P.starSources["8-26-3"]={dps=779.8,level=62,duration=139,packed="10623=5879;1239243=1133;10395=236;10468=200;10396=196;10622=153",healing=true,dispels=0,overheal="12.98%"}
P.starSources["8-26-4"]={dps=700.2,level=63,duration=110,packed="10623=2978;10622=2903;1239243=852;10396=269",healing=true,dispels=0,overheal="28.58%"}
P.starSources["8-26-5"]={dps=633.9,level=63,duration=70,packed="10623=4946;10622=889;1239243=504",healing=true,dispels=0,overheal="43.52%"}
P.starSources["8-26-6"]={dps=775.0,level=63,duration=135,packed="10623=5917;1239243=975;10622=708;10468=149",healing=true,dispels=0,overheal="33.05%"}
P.starSources["8-26-7"]={dps=1029.7,level=63,duration=151,packed="10623=7074;1239243=1603;10622=1214;10468=214;10396=192",healing=true,dispels=0,overheal="22.56%"}
P.starSources["8-26-8"]={dps=703.8,level=62,duration=91,packed="10623=5287;1239243=794;10468=749;10622=207",healing=true,dispels=0,overheal="28.29%"}
P.starSources["8-26-9"]={dps=1000.1,level=63,duration=161,packed="10396=3992;10622=3400;10623=1350;1239243=1172;10468=86",healing=true,dispels=0,overheal="16.24%"}
P.starSources["8-26-10"]={dps=969.0,level=63,duration=121,packed="10623=6643;1239243=1336;10622=860;10395=386;10396=356;10468=109",healing=true,dispels=0,overheal="18.92%"}
P.starSources["8-26-11"]={dps=762.0,level=63,duration=142,packed="10396=2791;10623=2504;1239243=1403;10622=571;10395=351",healing=true,dispels=1,overheal="26.20%"}
P.starSources["8-26-12"]={dps=907.1,level=63,duration=170,packed="10396=4650;10623=2108;1239243=1332;10622=944;10468=39",healing=true,dispels=0,overheal="23.42%"}
P.starSources["8-26-13"]={dps=797.4,level=63,duration=191,packed="10623=3196;10622=2096;10396=1507;1239243=1176",healing=true,dispels=2,overheal="12.87%"}
P.starSources["8-27-1"]={dps=680.4,level=64,duration=133,packed="10901=3838;10961=1187;1316991=899;10917=623;431624=140;10929=117",healing=true,dispels=1,overheal="26.62%"}
P.starSources["8-27-2"]={dps=690.4,level=64,duration=150,packed="10901=4258;10961=1241;1316991=640;10929=510;10917=169;431624=86",healing=true,dispels=0,overheal="32.55%"}
P.starSources["8-27-3"]={dps=837.7,level=64,duration=147,packed="10961=2438;10901=1821;1316991=1364;10929=984;10917=948;10965=587;431624=235",healing=true,dispels=0,overheal="27.73%"}
P.starSources["8-27-4"]={dps=682.0,level=64,duration=129,packed="10901=2731;1316991=1324;10917=1174;10961=885;10929=586;431624=119;2060=0",healing=true,dispels=0,overheal="30.29%"}
P.starSources["8-27-5"]={dps=577.7,level=64,duration=86,packed="10901=3424;1316991=1309;10917=605;431624=218;10929=148;10965=74",healing=true,dispels=0,overheal="37.10%"}
P.starSources["8-27-6"]={dps=736.2,level=64,duration=173,packed="10901=2710;10961=1778;1316991=1308;10917=1191;431624=168;10965=143;10929=64",healing=true,dispels=3,overheal="20.83%"}
P.starSources["8-27-7"]={dps=790.8,level=64,duration=171,packed="10901=2598;10961=2046;1316991=1379;10917=1134;10929=410;431624=212;10965=130",healing=true,dispels=0,overheal="23.41%"}
P.starSources["8-27-8"]={dps=783.7,level=64,duration=138,packed="10961=1890;1316991=1415;10917=1235;10901=1229;10929=1091;10965=760;2060=113;431624=105",healing=true,dispels=6,overheal="15.63%"}
P.starSources["8-27-9"]={dps=846.2,level=64,duration=211,packed="10965=4107;10901=1833;1316991=1573;10929=601;431624=144;10917=105;10961=100;2060=0",healing=true,dispels=0,overheal="11.42%"}
P.starSources["8-27-10"]={dps=720.9,level=64,duration=151,packed="10901=3409;1316991=1756;10917=1613;10961=290;431624=115;10929=25",healing=true,dispels=0,overheal="14.76%"}
P.starSources["8-27-11"]={dps=862.9,level=63,duration=250,packed="10901=2301;1316991=2136;10965=1137;10961=795;10929=742;10917=642;2060=420;431624=339;1277460=78;1277466=41",healing=true,dispels=0,overheal="5.81%"}
P.starSources["8-27-12"]={dps=844.5,level=64,duration=209,packed="10901=4003;1316991=1482;10917=1472;10929=738;10961=537;431624=213",healing=true,dispels=0,overheal="20.54%"}
P.starSources["8-27-13"]={dps=760.3,level=64,duration=247,packed="10901=4904;1316991=1370;10961=435;10917=352;10965=288;2060=135;431624=118",healing=true,dispels=3,overheal="9.06%"}
P.starSources["9-23-1"]={dps=562.8,level=62,duration=322,packed="10329=2904;19943=2072;25903=652;1260198=0",healing=true,dispels=0,overheal="27.06%"}
P.starSources["9-24-1"]={dps=757.0,level=64,duration=685,packed="9858=2903;9841=2759;18562=914;1328622=716;1238215=210;9889=68",healing=true,dispels=0,overheal="39.54%"}
P.starSources["9-25-1"]={dps=682.0,level=62,duration=348,packed="1313381=1748;10901=1662;10929=1580;10917=926;10965=622;10961=234;1328570=40;2050=7",healing=true,dispels=0,overheal="37.61%"}
P.starSources["9-26-1"]={dps=541.1,level=64,duration=385,packed="10623=2966;1239243=884;10468=806;1064=399;10396=216;8005=140",healing=true,dispels=0,overheal="22.70%"}
P.starSources["9-27-1"]={dps=550.7,level=64,duration=549,packed="10901=2006;1316991=1875;10917=1368;431624=115;10929=77;1328570=66",healing=true,dispels=0,overheal="24.70%"}
P.starNames={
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
    [120]="Cône de froid",
    [122]="Nova de givre",
    [133]="Boule de feu",
    [403]="Eclair",
    [603]="Plaie funeste",
    [695]="Trait de l'ombre",
    [939]="Vague de soins",
    [959]="Vague de soins",
    [1064]="Salve de guérison",
    [1449]="Explosion des arcanes",
    [1672]="Coup de bouclier",
    [1680]="Tourbillon",
    [1769]="Coup de pied",
    [1978]="Morsure de serpent",
    [2050]="Soins inférieurs",
    [2053]="Soins inférieurs",
    [2060]="Soins supérieurs",
    [2120]="Choc de flammes",
    [2480]="Tir à l'arc",
    [2643]="Flèches multiples",
    [2973]="Attaque du raptor",
    [3009]="Griffe",
    [4068]="Grenade en fer",
    [5019]="Tir",
    [6064]="Soins",
    [6554]="Volée de coups",
    [7373]="Brise-genou",
    [7918]="Tir avec une arme à feu",
    [8005]="Vague de soins",
    [8042]="Horion de terre",
    [8445]="Brûlure",
    [8910]="Récupération",
    [8936]="Rétablissement",
    [9830]="Lambeau",
    [9835]="Eclat lunaire",
    [9839]="Récupération",
    [9841]="Récupération",
    [9850]="Griffe",
    [9856]="Rétablissement",
    [9858]="Rétablissement",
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
    [26654]="Attaques circulaires",
    [27655]="Fouet de flammes",
    [27779]="Protection divine",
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
    [1306679]="Rempart des saisons perdues",
    [1306683]="Rumination",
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
    [1325229]="Gants de puissance sacrée",
    [1325758]="Marque de mort",
    [1326082]="Colère des arcanes",
    [1328570]="Lien sacré",
    [1328622]="Floraison",
    [1329549]="Surin",
    [1334709]="Explosive Trap",
}
