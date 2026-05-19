echo "[ PROD ] : Cleaning prod repo ( yletal01@192.168.1.40:/var/www/menage/ ) ..."
ssh ${prod_deploy_user}@${prod_deploy_host} '
	echo "Cleaning regular files & repo ... " &&  rm -rfd /var/www/menage/* 2> /dev/null; 
	echo "Cleaning dot files and repos ... " && rm -rfd /var/www/menage/.[!.]* 2> /dev/null;'

echo "\n\n [ NEXT ] : Please exec 'deno task prod_deploy' ..."
