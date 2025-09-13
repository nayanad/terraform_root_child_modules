provider "aws" {
  region = "eu-west-1"
}

provider "aws" {
  alias  = "london"
  region = "eu-west-2"
}

module "sg" {
  source = "./modules/networks"
  providers = {
    aws.dev = aws.london
  }
}
