// Résumé d'exemple : montre tous les éléments des styles A, B, C et D avec un sujet fictif.
// Les chiffres viennent de donnees_exemple.py -> donnees.typ (rien n'est recopié à la main).
//
// Compiler depuis la racine du skill (le dossier qui contient styles/ et modeles/) :
//   python scripts/compile_pdf.py modeles/exemple/exemple.typ --style B -o sortie.pdf
// Le style se choisit avec --style A, B, C ou D (voir sys.inputs ci-dessous).
// Dans un vrai cours, remplacer les deux lignes d'import par :  #import "/_Modeles/styles/style_b.typ": *
#let lettre = lower(sys.inputs.at("style", default: "a"))
#import "/styles/style_" + lettre + ".typ": *
#import "donnees.typ": *

#show: doc.with(label: "Cours fictif · Comparer deux forfaits")

#titre("Résumé d'exemple · Cours fictif", [Comparer deux forfaits : où est le point d'égalité ?], [Deux forfaits mobiles, un seul choix. Ce document montre la mise en page : tous les chiffres ont été recalculés par un programme.])

#sect(
  [
    #lab("À retenir en quatre lignes")
    #v(4pt)
    + Le forfait *Libre* coûte 0,60 EUR par Go consommé.
    + Le forfait *Fixe* coûte 8 EUR pour 10 Go, puis 0,25 EUR par Go en plus.
    + Les deux coûtent pareil à #g_egal Go par mois.
    + En dessous, Libre est moins cher. Au-dessus, Fixe est moins cher.
  ],
  side: note("Comment lire ce document")[*Essentiel* : à savoir refaire seul. *Facultatif* : pour comprendre mieux. Les chiffres viennent d'un calcul exact (fractions) refait par programme.],
)

#sec("1", "Le problème en clair", "Deux façons de payer la même chose.")

#sect(
  [
    Un forfait donne un *prix* pour une *consommation*. Ici, la consommation se compte en Go par mois. On veut savoir lequel des deux forfaits coûte le moins pour une consommation donnée.

    Prenons une personne qui consomme 15 Go. Avec Libre, elle paie $"0,60" times 15 = "9,00"$ EUR. Avec Fixe, elle paie 8 EUR pour les 10 premiers Go, puis $"0,25" times 5 = "1,25"$ EUR pour les 5 autres : 9,25 EUR. Libre est un peu moins cher à 15 Go.
  ],
  side: note("Vocabulaire")[*Forfait* : une règle de prix. *Consommation* : ce que l'on utilise (ici, des Go). *Point d'égalité* : la consommation pour laquelle les deux prix sont identiques.],
)

#sec("2", "La méthode, pour n'importe quels deux forfaits", "On écrit une égalité et on la résout.")

#sect(
  [
    #etape("1", "Écrire le prix de chaque forfait.", [Ici $p_L (g) = "0,60" g$ et $p_F (g) = 8 + "0,25" (g - 10)$ quand $g > 10$.])
    #etape("2", "Poser l'égalité.", [$"0,60" g = 8 + "0,25" (g - 10)$.])
    #etape("3", "Résoudre.", [$"0,35" g = "5,5"$, donc $g = "5,5" / "0,35" = #g_egal_frac approx #g_egal$ Go.])
    #etape("4", "Vérifier que le résultat est dans la bonne zone.", [Le calcul suppose $g > 10$. Comme #g_egal est plus grand que 10, c'est bon. Sinon, il faudrait refaire avec l'autre morceau du prix.])
  ],
  side: pull([#g_egal Go], [Point d'égalité. À ce niveau, les deux forfaits coûtent #cout_egal EUR.]),
)

#sec("3", "Les chiffres", "Le même calcul, pour six consommations.")

#sect(
  [
    #book((2cm, 3cm, 3cm, 3cm), ("Go", "Libre (EUR)", "Fixe (EUR)", "Moins cher"), ..lignes.flatten())
    #v(4pt)
    #cap[Valeurs calculées par programme. Le moins cher change entre 15 et 20 Go, comme le prévoit le point d'égalité.]
    #v(0.3cm)
    #align(center, image("fig/couts.svg", width: 11cm))
    #cap[Les deux courbes se croisent à #g_egal Go.]
  ],
  side: note("Ce qui n'est pas vérifié")[Les deux forfaits sont inventés pour cet exemple. Un vrai forfait a d'autres conditions (appels, débit réduit, durée d'engagement) que ce calcul ignore.],
)

#sec("4", "Pour aller plus loin", "Ce qui n'est pas demandé à l'examen.", kind: "facultatif")

#sect(
  [
    Le point d'égalité est entier à partir de #n_entier Go : c'est la première consommation entière pour laquelle #kw[Fixe] est strictement moins cher. Un vrai choix dépend aussi de la régularité de la consommation : une personne qui consomme tantôt 5 Go, tantôt 30 Go, n'a pas la même moyenne que sa consommation d'un mois donné.
  ],
  side: note("Remarque de l'auteur")[Cette dernière phrase est un commentaire ajouté pour l'exemple, pas une affirmation tirée d'un cours.],
)
