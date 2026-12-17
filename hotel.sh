# settings and doors
NAME=sara
LUCKY=4821
RG=rg-floor-$NAME
ST=lab13sara
LOC=uaenorth
DOMAIN=$(az rest --method get --url https://graph.microsoft.com/v1.0/domains --query "value[?isDefault].id" -o tsv)
PW='PetHotel#2026'

FLOOR=$(az group show -n $RG --query id -o tsv)
STOREROOM=$(az storage account show -n $ST -g $RG --query id -o tsv)
FRIDGE=$(az storage account show -n $ST -g $RG --query id -o tsv)/blobServices/default/containers/fridge

az storage container create -n fridge --account-name $ST --auth-mode login -o none
echo "Fresh pizza for my pet" > pizza.txt
az storage blob upload --account-name $ST -c fridge -n pizza.txt -f pizza.txt --auth-mode key

# Mary: food inspector
az ad user create --display-name "Mary Inspector" --user-principal-name mary@$DOMAIN \
  --password "$PW" --force-change-password-next-sign-in true -o table
az role assignment create --assignee mary@$DOMAIN --role Reader --scope $STOREROOM -o table
az role assignment create --assignee mary@$DOMAIN --role "Storage Blob Data Reader" --scope $FRIDGE -o table

# Bella: manager
az ad user create --display-name "Bella Manager" --user-principal-name bella@$DOMAIN \
  --password "$PW" --force-change-password-next-sign-in true -o table
az role assignment create --assignee bella@$DOMAIN --role Contributor --scope $FLOOR -o table

# Emily: visitor
az ad user create --display-name "Emily Visitor" --user-principal-name emily@$DOMAIN \
  --password "$PW" --force-change-password-next-sign-in true -o table
az role assignment create --assignee emily@$DOMAIN --role Reader --scope $FLOOR -o table

# Night guard: walks around at night and checks everything is in place
az ad user create --display-name "Nora Nightguard" --user-principal-name nora@$DOMAIN \
  --password "$PW" --force-change-password-next-sign-in true -o table
az role assignment create --assignee nora@$DOMAIN --role Reader --scope $FLOOR -o table