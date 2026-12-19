# Comparer deux forfaits : où est le point d'égalité ?

*Résumé d'exemple, cours fictif. Version Markdown du repli quand Typst est absent : même contenu et même ordre que `exemple.typ`. Les chiffres viennent de `donnees_exemple.py`.*

**À retenir en quatre lignes**

1. Le forfait Libre coûte 0,60 EUR par Go consommé.
2. Le forfait Fixe coûte 8 EUR pour 10 Go, puis 0,25 EUR par Go en plus.
3. Les deux coûtent pareil à 15,71 Go par mois.
4. En dessous, Libre est moins cher. Au-dessus, Fixe est moins cher.

> **Comment lire ce document.** *Essentiel* : à savoir refaire seul. *Facultatif* : pour comprendre mieux. Les chiffres viennent d'un calcul exact refait par programme.

## 1. Le problème en clair (Essentiel)

*Deux façons de payer la même chose.*

Un forfait donne un **prix** pour une **consommation**. Ici, la consommation se compte en Go par mois.

Pour 15 Go : Libre coûte 0,60 × 15 = 9,00 EUR. Fixe coûte 8 EUR pour les 10 premiers Go, puis 0,25 × 5 = 1,25 EUR : 9,25 EUR. Libre est un peu moins cher à 15 Go.

> **Vocabulaire.** *Forfait* : une règle de prix. *Consommation* : ce que l'on utilise. *Point d'égalité* : la consommation pour laquelle les deux prix sont identiques.

## 2. La méthode (Essentiel)

1. **Écrire le prix de chaque forfait.** p_L(g) = 0,60 g et p_F(g) = 8 + 0,25 (g - 10) quand g > 10.
2. **Poser l'égalité.** 0,60 g = 8 + 0,25 (g - 10).
3. **Résoudre.** 0,35 g = 5,5, donc g = 110/7, soit environ 15,71 Go.
4. **Vérifier la zone.** Le calcul suppose g > 10 : c'est bon.

## 3. Les chiffres (Essentiel)

| Go | Libre (EUR) | Fixe (EUR) | Moins cher |
|---|---|---|---|
| 5 | 3,00 | 8,00 | Libre |
| 10 | 6,00 | 8,00 | Libre |
| 15 | 9,00 | 9,25 | Libre |
| 20 | 12,00 | 10,50 | Fixe |
| 25 | 15,00 | 11,75 | Fixe |
| 30 | 18,00 | 13,00 | Fixe |

> **Ce qui n'est pas vérifié.** Les deux forfaits sont inventés pour cet exemple.

## 4. Pour aller plus loin (Facultatif)

Le point d'égalité est entier à partir de 16 Go.

> **Remarque de l'auteur.** Commentaire ajouté pour l'exemple, pas une affirmation tirée d'un cours.
