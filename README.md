# AWS CLI quickstart

This repository documents how to install and configure the AWS CLI for local
development and basic verification.

## Install

Follow the official AWS CLI v2 installation guide for your OS. For Linux x86_64:

```
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
aws --version
```

## Configure credentials and defaults

The CLI reads configuration from:

- `~/.aws/config` (region, output format, and profiles)
- `~/.aws/credentials` (access keys and session tokens)

Interactive setup for the default profile:

```
aws configure
```

Named profile setup:

```
aws configure --profile dev
```

Example config file:

```
# ~/.aws/config
[default]
region = us-east-1
output = json

[profile dev]
region = us-west-2
output = json
```

Example credentials file:

```
# ~/.aws/credentials
[default]
aws_access_key_id = YOUR_ACCESS_KEY_ID
aws_secret_access_key = YOUR_SECRET_ACCESS_KEY

[dev]
aws_access_key_id = YOUR_ACCESS_KEY_ID
aws_secret_access_key = YOUR_SECRET_ACCESS_KEY
aws_session_token = YOUR_SESSION_TOKEN
```

## Verify configuration

```
aws sts get-caller-identity
aws s3 ls
aws dynamodb list-tables
```

## Using profiles

```
AWS_PROFILE=dev aws s3 ls
aws --profile dev dynamodb list-tables
```

## Environment variables

You can also configure credentials and region via environment variables:

```
export AWS_ACCESS_KEY_ID=YOUR_ACCESS_KEY_ID
export AWS_SECRET_ACCESS_KEY=YOUR_SECRET_ACCESS_KEY
export AWS_SESSION_TOKEN=YOUR_SESSION_TOKEN
export AWS_REGION=us-west-2
```

## Troubleshooting

- `Unable to locate credentials`: ensure the credentials file exists or the
  required environment variables are set.
- `The security token included in the request is invalid`: rotate credentials
  or provide a valid session token.
- `Could not connect to the endpoint URL`: verify the region is correct and
  your network allows outbound HTTPS.

## Security note

Never commit real credentials. Use environment variables or local config files
outside the repository.
