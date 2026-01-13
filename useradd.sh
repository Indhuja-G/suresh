if [ $# -gt 0 ]; then
for RAWUSER in $@; do
#if [[ $RAWUSER =~ ^[a-zA-Z]+$]]; then
if [[ $RAWUSER =~ ^[a-zA][a-zA-A][a-zA] [0-9][0-9][0-9]+$ ]]; then
#USER=$(echo $RAWUSER | tr '[:upper]'
EXISTING_USER=$(cat /etc/passwd | grep -i -w $USER | cut -d ":" -f 1)
#echo $user
#echo $EXISTING_USER
if [ "${user}" = "${EXISTING_USER}" ]; then
echo "!!!ERROR!!!---The user $USER Already Exists. please try a diffrent use
else
echo "lets create user $USER ."
useradd -m $USER --shell /bin/bash
SPEC=$()
PASSWORD=""
echo "$USER:$PSSWORD" | sudo chpasswd
echo " username is $USER and Temporary password is ${PASSWORD}."
passwd -e $USER
fi
else
echo "INVALID USERNAME ${RAWUSER}. username must contain alphabets only."
fi
done
else
echo "the number of parameters given are 0 which is invalid. please provide a username."