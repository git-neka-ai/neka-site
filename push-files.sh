#!/bin/bash

.  $HOME/.aws/neka.ai/.terraform-user 
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

pushd $SCRIPT_DIR
aws s3 sync --delete s3://neka.ai/admin/ s3-files/admin/
aws s3 sync --delete s3://neka.ai/chat/ s3-files/chat/
aws s3 sync --delete s3-files/ s3://neka.ai/
popd
