#!/bin/bash

.  $HOME/.aws/neka.ai/.terraform-user 
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

pushd $SCRIPT_DIR
aws s3 cp s3-files/index.html s3://neka.ai/index.html
aws s3 sync --delete s3-files/site/ s3://neka.ai/site/
popd
