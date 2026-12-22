#!/usr/bin/env bash
set -euo pipefail

file="${HOME}/workspace/.aws/emulator/9297/emulator_credentials"

awk -F' *= *' '
  /^aws_access_key_id/ { id = $2 }
  /^aws_secret_access_key/ { secret = $2 }
  END {
    printf "{\"Version\":1,\"AccessKeyId\":\"%s\",\"SecretAccessKey\":\"%s\"}\n", id, secret
  }
' "$file"
