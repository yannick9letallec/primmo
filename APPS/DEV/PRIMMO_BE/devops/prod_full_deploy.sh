#! /bin/zsh
set -Eeuo pipefail
trap 'echo "[KO] line $LINENO"' ERR

echo "[ PROD_FULL_DEPLOY ] :: this task runs all the prod deploy related tasks ( Default to the last git tag. Accept a tag name as argument --tagname *** )" 

if [[ -z "${1-}" ]];
then
	echo "[ INFO ] : un argument tag_version est accepté"
	echo "[ INFO ] : par défaut le dernier tag sera utilisé"
	echo "[ EXEMPLE ] : deno task prod_fuill_deploy v1.0.1"

	tag_version=$( git describe --tags --abbrev=0 )
else
	echo "[ INFO ] : TAG VERSION : " ${tag_version}
	export tag_version=$1 
fi


export work_tree="${worktree_prefix}_${tag_version}"

echo "[ INFO ] : Cette tache lance : task prod_prepare && deno task prod_pre_deploy && deno task prod_deploy && deno task prod_post_deploy"
echo "[ START ... FULL DEPLOY ]"

	deno task prod_prepare && deno task prod_pre_deploy && deno task prod_deploy && deno task prod_post_deploy 

echo "[ END ... FULL DEPLOY ]"

