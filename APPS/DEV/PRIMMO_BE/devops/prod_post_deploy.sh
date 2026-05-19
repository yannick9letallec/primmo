ssh ${prod_deploy_user}@${prod_deploy_host} '
	echo "#1 - Checking for running executable. PID exists ?"

	nb_process=$( pgrep -c menage_app_prod )
	if [[ ${nb_process} -eq 1 ]]; 
	then 
		echo "RUNNING PROCESS FOUND ( $( pgrep -af menage_app_prod ) )"
		echo "KILLING ..."
			pkill $( pgrep menage_app_prod );
		echo "DONE ..."
	else if [[ ${nb_process} -gt 1 ]];
	then
		echo "[ KO ] TOO MANY PROCESSES FOUND !!! Call your system administrator."
	else if [[ ${nb_process} -gt 0 ]];
		echo "NO RUNNING PROCESSES FOUND."
		echo "\t Launching PROD executable"

		cd /var/www/menage
		
	fi;
'
