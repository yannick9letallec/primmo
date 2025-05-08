#/bin/zsh

createAccount=$( http POST localhost:7000/createAccount email=a@gmail.com pwd=azeeaea )
echo ${createAccount}
