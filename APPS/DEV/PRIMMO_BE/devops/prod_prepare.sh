#! /bin/zsh
set -Eeo pipefail
trap 'echo "[ ERROR TRAPPED ] line $LINENO"' ERR

echo "[ DENO TASK ] : PROD_PREPARE"
echo "[ STARTING ... ]"

# sans tag fourni on utilise le dernier tag en cours
echo "[ BASH ARGS ] : Searching for tag_version ..."
if [[ -z ${tag_version} ]];
then
	echo "[ BASH ARGS ] : tag_version not found ..."
	echo "[ GIT ] : Getting last tag  ..." 
	GIT_TAG=$( git describe --tags --abbrev=0 )
	echo "[ GIT ] : Last Tag : ${GIT_TAG}" 
	
else
	echo "[ BASH ARGS ] : tag_version found ( ${tag_version} )"
	GIT_TAG=${tag_version}

	# checking tag exist 
	echo "[ GIT ] : Checking tag exists ... ${GIT_TAG}" 
	git rev-parse -q --verify "refs/tags/${GIT_TAG}"
	if [[ $? -ne 0 ]];
	then
		echo "[ GIT ][ KO ] : Le tag fourni en entrée ( ${tag_version} n'existe pas. )"
		echo "[ EXITING ]: with arbitrary error code ( 127 ) to break task chain ..."
		exit 127
	fi
	
	echo "[ GIT ] [ OK ] : Le tag donné existe"
fi

prod_path='./artefacts/prod'
sparse_path='APPS/DEV/PRIMMO_BE'

worktree_tag_dir=${prod_path}/git_worktree_menage_${GIT_TAG}
full_work_path=${worktree_tag_dir}/${sparse_path}

echo "[ GIT ] : Searching for worktree ..." 

if git worktree list --porcelain | grep "${worktree_prefix}_${GIT_TAG}";
then
	echo "[ GIT ] [ FOUND ] : GIT WORK TREE"
	echo "[ GIT ] [ REMOVING WORKTREE ... ]"
	git worktree remove -f ${worktree_tag_dir}
fi

echo "[ GIT ] [ CREATING WORKTREE ... ]"
git worktree add ${worktree_tag_dir} ${GIT_TAG} 

(
	echo "[ BASH ] cd ${worktree_tag_dir}"
	cd ${worktree_tag_dir}
	
	echo "[ GIT ] [ SPARSE-CHECKOUT ] worktree ( ${worktree_tag_dir} ), target repo ( ${sparse_path} )"
	git sparse-checkout init --cone
	git sparse-checkout set ${sparse_path}
)

worktree_tag_dir=${prod_path}/${worktree_prefix}_${GIT_TAG}
full_work_path=${worktree_tag_dir}/${sparse_path}

# 0 - empty the artefacts repo
# Usefull ? Seems better to keep git wordir for fast rollback
	# echo "RM : Cleaning local repo : ${prod_path} ..."
	# rm -rfd ${prod_path}/*

# UNUSEFULL due to git worktree + git sparse-checkout
# 1 : move all required files to the artefact repo
# echo "CP : Loading repo : ${prod_path} with required files ..."
# cp -R .envrc_prod *.ts ./templates ./assets ${prod_path}/

echo "[ BASH ] [ MKDIR ] : Creating 'documents_uploaded repo' ..."
mkdir -p ${full_work_path}/documents_uploaded

# remove all zip files
echo "[ BASH ] [ RM ] : Deleting zip files ..." 
rm -rfd ${full_work_path}/*.zip

echo "[ BASH ] [ SED ] : Removing lines with 'console.*' from .ts files ..." 
# sed -i -e '/console/d' ${full_work_path}/main.ts
# sed -i -e '/console/d' ${full_work_path}/helpers.ts

echo "[ BASH ] [ SED ] : Removing empty lines from *.ts files ..." 
sed -i -e '/^[[:space:]]*$/d' ${full_work_path}/*.ts


executable_name="${executable_prefix}_${GIT_TAG}"

# compile the ts files to a bin file
echo "[ DENO ] : compiling project ..." 
(
	echo "[ BASH ] : cd ${full_work_path}"
	cd ${full_work_path} 

	echo "[ DENO ] : compiling  ..." 

deno compile --allow-env --allow-net --allow-read --allow-write=documents_uploaded \
--no-check \
--target=aarch64-unknown-linux-gnu \
--include templates \
--include assets \
--self-extracting \
-o ${executable_name} \
main.ts
	

	echo "[ DENO ] : compiled project : ${executable_name} ..." 

	echo "[ DIRENV ] Rename .envrc_prod to .envrc ..."
	mv .envrc_prod .envrc

	echo "[ DIRENV ] Apend executable_name to .envrc"
	echo "export executable_name=${executable_name}" >> .envrc


)
echo "---- Ready to deploy ---- "

echo "\n\n [ NEXT ] : Please exec 'deno task prod_pre_deploy' ..."
