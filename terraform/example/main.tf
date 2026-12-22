terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-1"

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  endpoints {
    apigateway     = "https://127.0.0.1:9297"
    apigatewayv2   = "https://127.0.0.1:9297"
    cloudformation = "https://127.0.0.1:9297"
    cloudwatch     = "https://127.0.0.1:9297"
    dynamodb       = "https://127.0.0.1:9297"
    ec2            = "https://127.0.0.1:9297"
    es             = "https://127.0.0.1:9297"
    elasticache    = "https://127.0.0.1:9297"
    firehose       = "https://127.0.0.1:9297"
    iam            = "https://127.0.0.1:9297"
    kinesis        = "https://127.0.0.1:9297"
    lambda         = "https://127.0.0.1:9297"
    rds            = "https://127.0.0.1:9297"
    redshift       = "https://127.0.0.1:9297"
    route53        = "https://127.0.0.1:9297"
    s3             = "https://127.0.0.1:9297"
    secretsmanager = "https://127.0.0.1:9297"
    ses            = "https://127.0.0.1:9297"
    sns            = "https://127.0.0.1:9297"
    sqs            = "https://127.0.0.1:9297"
    ssm            = "https://127.0.0.1:9297"
    stepfunctions  = "https://127.0.0.1:9297"
    sts            = "https://127.0.0.1:9297"
  }
}
