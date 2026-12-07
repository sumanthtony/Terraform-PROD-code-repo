locals {
  env = {
      dev = {
        instance_count = 2
        bucket_count = 1
        table_count = 1
      }
      
       stag = {
        instance_count = 3
        bucket_count = 1
        table_count = 1
      }
      
      dev = {
        instance_count = 4
        bucket_count = 2
        table_count = 2
      }
  }

  current = lookup(local.env, terraform.workspace, local.env["dev])
}

module "ec2" {
  source = "./modules/EC2"

  env = env.terraform.workspace
}

module "s3" {
  source = "./modules/S3"
}

module "DYNAMODB" {
  source = "./modules/dynamodb"
}

