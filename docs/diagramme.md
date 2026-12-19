# Diagramme

```mermaid
erDiagram
    CINEMA ||--|{ SALLE : "possède"
    SALLE  ||--o{ SEANCE : "accueille"
    FILM   ||--o{ SEANCE : "est projeté dans"
    GENRE  ||--o{ FILM : "catégorise"

    CINEMA {
        int id PK
        string nom UK
        string adresse UK
    }
    SALLE {
        int id PK
        int id_cinema FK
        string nom
        int capacite
    }
    GENRE {
        int id PK
        string nom UK
    }
    FILM {
        int id PK
        string titre UK
        int id_genre FK
        int duree
        int annee_sortie
    }
    SEANCE {
        int id PK
        int id_salle FK
        int id_film FK
        timestamp debut
        decimal prix
        int places_vendues
    }

```

## Cardinalités
### CINEMA — SALLE
- Un cinéma possède une ou plusieurs salles (1..N)
- Une salle appartient à exactement un cinéma (1..1)

### SALLE — SEANCE
- Une salle accueille zéro ou plusieurs séances (0..N)
- Une séance se déroule dans exactement une salle (1..1)

### FILM — SEANCE
- Un film est projeté dans zéro ou plusieurs séances (0..N)
- Une séance projette exactement un film (1..1)

### GENRE — FILM
- Un genre catégorise zéro ou plusieurs films (0..N)
- Un film appartient à exactement un genre (1..1)