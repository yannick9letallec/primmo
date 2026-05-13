#! /bin/zsh

prod_path='artefacts/prod'
# 0 - empty the artefacts repo

rm -rfd ${prod_path}/*

# 1 : move all required files to the artefact repo
cp -R *.ts ./templates ./assets ${prod_path}/
mkdir ${prod_path}/documents_uploaded

# remove all zip files
rm -R ${prod_path}/**/*.zip

# remove all console.* line
cd ${prod_path} && sed -i -e '/console/d' main.ts helpers.ts
cd ${prod_path} && sed -i -e '/^[[:space:]]*$/d' main.ts helpers.ts

# compile the ts files to a bin file
LAST_GIT_TAG=$( git describe --tags --abbrev=0 )


cd ${prod_path} && deno compile --allow-env --allow-net --allow-read --allow-write=documents_uploaded 
			--target=aarch64-unknown-linux-gnu 
			--include templates 
			--include assets 
			--self-extracting 
			--no-check 
			-o menage_app_prod_${LAST_GIT_TAG} 
			main.ts
