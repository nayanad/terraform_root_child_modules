terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
            configuration_aliases = [ aws.dev ]
        }
    }
}

resource "aws_security_group" "dev" {
    name = "dev-sg"
    provider = aws.dev
}

resource "aws_security_group" "prod" {
    name = "prod-sg"
}
