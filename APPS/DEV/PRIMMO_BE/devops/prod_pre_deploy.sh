#! /bin/zsh
set -Eeuo pipefail
trap 'echo "[KO] line $LINENO"' ERR

echo "[ PROD ] : Cleaning prod repo ( ${prod_deploy_user}, host: ${prod_deploy_host}, repo : ${prod_remote_project_path} ) ..."

ssh ${prod_deploy_user}@${prod_deploy_host} << EOF
	setopt NULL_GLOB DOT_GLOB
	echo 'Cleaning remote regular files & repos ... ' &&  rm -rfd ${prod_remote_project_path}/* 2> /dev/null; 
	echo 'Cleaning remote dot files and repos ... ' && rm -rfd ${prod_remote_project_path}/.[!.]* 2> /dev/null;
	unsetopt NULL_GLOB DOT_GLOB
EOF

echo "\n\n [ NEXT ] : Please exec 'deno task prod_deploy' ..."
