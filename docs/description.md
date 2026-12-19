# Description fonctionnelle

## Ce que la base doit permettre
- La base doit être capable de gérer les cinémas ainsi que leurs salles, les films et séances
- Consulter le programme d'un cinéma

## Entités et règles métier
- cinéma
- salle
- film
- séance
- genre

- Le nombre de places vendues doit se situer entre 0 et la capacité maximale de la salle concernée
- Un cinéma a un nom unique et une adresse unique
- Un cinéma possède une ou plusieurs salles, mais peut n'avoir aucune séance programmée
- Une salle appartient à un seul cinéma
- Une salle doit avoir une capacité positive de places
- Une salle peut n'avoir qu'une séance à la fois
- Deux salles d'un seul et même cinéma ne peuvent pas partager le même nom
- Un film a un titre, un genre, une durée et une année de sortie
- Un film a un titre unique
- Un film doit avoir une durée positive
- Un film doit avoir une année de sortie inférieure ou égale à l'année actuelle
- Une séance doit avoir un horodatage de son début
- Une séance ne peut avoir qu'une seule salle, et ne peut diffuser qu'un seul film à la fois

## Hypothèses
- Le nom du film est utilisé comme identifiant unique
- 

## Limites connues
- Il n'y a pas d'autres tarifs que le prix plein
- Les restrictions d'âge ne sont pas prises en compte