locals {
    env = {
    dev = {
        instance_count = 2
        bucket_count = 1
        dynamodb_count = 1
    }
    staging = {
        instance_count = 3
        bucket_count = 1
        dynamodb_count = 1
    }
    prod = {
        instance_count = 4
        bucket_count = 1
        dynamodb_count = 2
}
    }
    current = lookup(local.env, terraform.workspace, local.env["dev"])
}

module "EC2" {
    source = "./EC2"
    env = terraform.workspace
    ec2_instance_count= local.current.instance_count
}

module "S3" {
    source = "./S3"
    env = terraform.workspace
    s3_bucket_count = local.current.bucket_count
}

module "DynamoDB" {
    source = "./dynamodb"
    env = terraform.workspace
    dynamodb_table_count = local.current.dynamodb_count
}


