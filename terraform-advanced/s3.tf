resource "aws_s3_bucket" "my_bucket" {
    bucket = "devops.99.practice"

    tags = {
        Name = "devops.99.practice"
    }
}