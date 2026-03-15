#!/bin/bash

.  $HOME/.aws/neka.ai/.terraform-user 
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DISTRIBUTION_ID=E22ST7NLUV4T0N

pushd $SCRIPT_DIR
# 1. Create the invalidation and capture the ID
INVALIDATION_ID=$(aws cloudfront create-invalidation --distribution-id ${DISTRIBUTION_ID} --paths "/*" --query 'Invalidation.Id' --output text)

# 2. Wait for it to finish
echo "Invalidating cache... please wait."
aws cloudfront wait invalidation-completed --distribution-id ${DISTRIBUTION_ID} --id $INVALIDATION_ID
echo "Cache cleared successfully!"
popd
