#! /bin/zsh
set -Eeuo pipefail
trap 'echo "[KO] line $LINENO"' ERR

echo "[ PROD_DEPLOY ] :: this task runs with the last git tag. ( but accept a tag name as argument --tagname *** )" 

echo "[ INFO ] : recherche du répertoire le plus récent ..."

cd ${prod_path} 
newest_repo=$( find . -maxdepth 1 -mindepth 1 -type d -printf '%TY-%Tm-%Td %TH:%TM:%TS %p\n' | sort -nr | head -1 | cut -d' ' -f3 )
newest_repo="${newest_repo#./}"


echo "[ INFO ] : repertoire sélectionné : ${newest_repo}"

echo "[ BASH ] [ SCP ]: scp : ${newest_repo} > remote prod host"

shopt -s dotglob
# !! scp from previous cd !!!
echo "scp -r  ${newest_repo}/${sparse_path}/* ${prod_deploy_user}@${prod_deploy_host}:${prod_deploy_dir}"
scp -r  ${newest_repo}/${sparse_path}/* ${prod_deploy_user}@${prod_deploy_host}:${prod_deploy_dir}
shopt -u dotglob

echo "\n\n [ NEXT ] : Please exec 'deno task prod_post_deploy' to launch prod service ..."
