# What this repo is and who it is for
Projet d'application web pour la gestion du quotidient dans une colocation.
Dédié à l'usage des colocataires et déventuellement d'un role admin. 


# The commands that actually matter (dev, build, test, lint)
deno run dev ( this command launches the deno server, required in dev env )

# "Start here" pointers (3-6 files Codex should read first)
main.ts contains all the routes from the app ( back end side )
helpers.ts is here to feed function to main.ts

# The architecture map (major directories and boundaries)
The AI repo is for LLM / AI / Agents ...
The templates repo is for everythings front side
The assets repo is for the assets of the project ( style, icons, font, img ... )
The documents_uploaded repo is for the user's files 

# Hard constraints (e.g., "static export only, no server actions")
# Non-obvious conventions (naming, imports, generated code)

# "Do not touch" boundaries (secrets, production configs)

# How you want changes verified (tests, typecheck, lint)
# Preferred model for this project (if any)
# Links to additional docs

# Project technical stack :
 - Deno / OAK
 - PG pour la base de donnée
 - htmx library front side


The main app's area are :
 - ménage
 - consommable
 - reporting ( admin )

MENAGE :
 - permet à un des colocataires de déclarer un ménage, en y ajoutant des photos ( et éventuellement en y associant un besoin déclaré précedemment )
 - permet à un colocataire de déclarer un besoin de ménage
 - permet de lister les colocataires
 - permet de lister les points de ménage
 - permet de lister les besoins de ménage
 - permet de réagir à un point de ménage ( valider, ou refuser avec dans ce cas un commentaire )


UI
- utiliser des 'hints'

- proposer une timeline

METIER
 - gérer des relances entre 2 ménages si délais intermédiaire trop long
 - 1ère connexion : choisir un domaine
 - lister les réactions 'utiles' ( non commentées ) 
 - réagir à un 'point ménage' :
    - ok ( pouce haut )
    - ko ( pouce bas + message )
