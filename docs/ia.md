# Une proposition d'IA, vérifiée

1. **Prompt utilisé** (copié tel quel) :
génère moi les données afin de remplir mes tables SQL (j'ai également joint les fichiers concernés)

2. **Proposition reçue** (extrait utile) :
L'IA a rempli les cinq tables avec 5 genres, 4 cinémas, 7 salles, 8 films et 26 séances réparties sur la semaine du 11 au 17 janvier 2027

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple, calcul à la main...) :
Deux séances tombaient à 20:30 et 21:00 le même soir dans la même salle, ce qui viole la règle "une salle ne peut avoir qu'une séance à la fois"

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
J'ai gardé le contenu tel quel, sauf ce chevauchement: j'ai décalé les séances 17 et 25. J'ai décidé de garder le contenu tel quel (tout en vérifiant du mieux que je le pouvais) par manque de temps

5. **Ce que j'aurais dû préciser dans le prompt** :
Le format attendu ainsi que la mise à plat de certains cas métiers