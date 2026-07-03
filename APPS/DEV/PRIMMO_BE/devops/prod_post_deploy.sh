#! /bin/zsh
set -Eeuo pipefail
trap 'echo "[KO] line $LINENO"' ERR


echo "[ PROD_POST_DEPLOY ] :: this task is last one of the prod deploy related tasks. It operates on the prod server. Searching to stop the current service / pid, and start the new executable. )" 

# INFO : complex variable substitution pattern
#  EOF ( without quotes, by default makes local substitutions ) usefull to access locale env variables
#  hence the need for escaping \ variables / cmd declarations that need remote substitution
ssh ${prod_deploy_user}@${prod_deploy_host} <<EOF
	# most radical & easy & direct solution
	# will kill all processes ( if any, and without errors if not any process is running ). GOOD.
	echo "[ BASH ] [ PKILL ] Executable regexp : ${executable_prefix}"

	# INFO : -f required to search against full name ( otherwise uses the kernel comm field limited to 15 chars )
	pkill -f ${executable_prefix}

	echo "[ BASH ] [ CD ] : ${prod_remote_project_path}"
	cd ${prod_remote_project_path} 

	echo "[ BASH ] [ FIND ] Searching new executable  ${executable_prefix}"

	# INFO : the trailing * is required after the executable_prefix
	exec=\$( find . -type f -name ${executable_prefix}* ) 

	echo "[ BASH ] Launching new executable \${exec}"
	ln -s \${exec} ./menage_executable

	# setsid nohup \${exec} >/tmp/some_executable.log 2>&1 < /dev/null &

	echo "[ END ] ..."
EOF
