terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.75.0"
        }
    }
}

terraform {
    backend "s3" {
        bucket = "devops.99.practice"
        key = "terraform.tfstate"
        region = "us-west-1"
        use_lockfile = true

    }
}