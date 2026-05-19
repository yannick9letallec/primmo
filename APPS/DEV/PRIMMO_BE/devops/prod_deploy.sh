echo "[ prod_deploy ] :: this task runs with the last git tag. ( but accept a tag name as argument --tagname *** )" 


shopt -s dotglob
scp -r  ./artefacts/prod/* ${prod_deploy_user}@${prod_deploy_host}:${prod_deploy_dir}
shopt -u dotglob

echo "\n\n [ NEXT ] : Please exec 'deno task prod_post_deploy' to launch prod service ..."
