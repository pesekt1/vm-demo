# !/bin/bash

# This script creates a Windows Virtual Machine in Azure and opens the RDP port.

# Run it from Azure Cloud Shell or a local machine with Azure CLI installed.

# First, investigate the available regions where you have permission to create resources like VMs:
# link: https://portal.azure.com/#view/Microsoft_Azure_Policy/PolicyMenuBlade/~/Compliance
# choose "edit assignment"
# switch to "Parameters" tab
# check "allowedLocations" parameter - these are the regions you can use

# Variables - customize as needed, remember that location must be one of your allowed locations
RG_NAME="vmtest"
LOCATION="swedencentral"
VM_NAME="vm1"
ADMIN_USER="pesekt"
ADMIN_PASSWORD="YourStrongP@ssw0rd!"  # Must meet Azure password requirements

# 1. Create Resource Group
az group create --name $RG_NAME --location $LOCATION

# 2. Create VM
az vm create \
  --resource-group $RG_NAME \
  --name $VM_NAME \
  --image Win2022Datacenter \
  --size Standard_B1s \
  --admin-username $ADMIN_USER \
  --admin-password $ADMIN_PASSWORD \
  --public-ip-sku Standard \
  --authentication-type password \
  --output table

# 3. Open RDP port
az vm open-port --resource-group $RG_NAME --name $VM_NAME --port 3389
