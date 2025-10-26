module "networking" {
  source = "../../"

  vpc_cidr = "10.0.0.0/16"

  subnets = {
    public = {
      a = {
        cidr_block        = "10.0.1.0/24"
        availability_zone = "eu-west-1a"
      },
      b = {
        cidr_block        = "10.0.2.0/24"
        availability_zone = "eu-west-1b"
      },
      c = {
        cidr_block        = "10.0.3.0/24"
        availability_zone = "eu-west-1c"
      }
    }
    private = {
      a = {
        cidr_block        = "10.0.11.0/24"
        availability_zone = "eu-west-1a"
      },
      b = {
        cidr_block        = "10.0.12.0/24"
        availability_zone = "eu-west-1b"
      },
      c = {
        cidr_block        = "10.0.13.0/24"
        availability_zone = "eu-west-1c"
      }
    }
  }

  region = "eu-west-1"

}
