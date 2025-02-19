with recursive groupes_physiques as ( 
	select 
		id_groupe_physique, 
		label, 
		fk_appartient_a, 
		label as path,
	       	0 as depth	
	from patrimoine.groupe_physique 
	where fk_appartient_a is null 
union
	select 
		gp.id_groupe_physique, 
		gp.label, 
		gp.fk_appartient_a, 
		groupes_physiques.path ||  ' => ' || gp.label,
		depth + 1
	from patrimoine.groupe_physique gp 
	inner join groupes_physiques on groupes_physiques.id_groupe_physique = gp.fk_appartient_a 
), actifs as (
	select 
		id_actif, label 
	from patrimoine.actif 
) select 
	gp.id_groupe_physique, 
	gp.label,
	gp.path,
	gp.depth,
	a.id_actif,
	a.label
from groupes_physiques gp
full outer join patrimoine.actif a on gp.id_groupe_physique = a.fk_groupe_physique
where ( a.est_disponible OR a.est_disponible is null )
order by gp.path asc, gp.depth desc;
