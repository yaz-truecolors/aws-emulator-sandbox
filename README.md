# AWS Emulator Sandbox

AWS Emulatorの環境を扱うサンプルです。

## 必要なもの

- Docker
- Development Containersに対応した[ツール](https://containers.dev/supporting)
  - VS Codeの場合は[Dev Containers Extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)をインストール

## AWS Emulator

- AWS CLIによる確認

```sh
aws sts get-caller-identity
```

## サンプル

### Terraform

```sh
cd terraform/example
terraform init
```

```sh
terraform plan
terraform apply
```

### CDK

```sh
cd cdk/example
npm ci
cdk bootstrap
```

```sh
cdk deploy
```

## クリーンアップ

Dev Container内の設定(VS Code Extenstion等)はDocker volumeとして保存されています。

- Docker volumeを削除する場合はDev Container終了後、下記のコマンドを実行してください。

```sh
docker compose -f compose.yml -f .devcontainer/compose.yml down -v
```
