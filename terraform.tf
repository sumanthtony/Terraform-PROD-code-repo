terraform {
  required_version = ">=1.15.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.56.0"
    }
  }
}

terraform {
  backend "s3" {
    bucket         = "sumanth.99.practice"
    key            = "terraform/tf.state_files"
    region         = "us-west-1"
    dynamodb_table = "sumanth-state-table"
    encrypt        = true
  }
}


