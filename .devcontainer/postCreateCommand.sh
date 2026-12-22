#!/usr/bin/env bash
set -ex

aws configure --profile ${AWS_PROFILE} set region ap-northeast-1
aws configure --profile ${AWS_PROFILE} set endpoint_url https://127.0.0.1:9297
aws configure --profile ${AWS_PROFILE} set ca_bundle /home/vscode/workspace/.aws/emulator/9297/ca.pem
aws configure --profile ${AWS_PROFILE} set disable_host_prefix_injection true
aws configure --profile ${AWS_PROFILE} set credential_process /home/vscode/workspace/aws-emulator/credential-process.sh
