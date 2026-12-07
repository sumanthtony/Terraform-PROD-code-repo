resource "aws_s3_bucket" "my_bucket" {
    bucket = "${var.env}-${var.s3_bucket_name}-${count.index + 1}"
    count = var.s3_bucket_count

    tags = {
        Name = "${var.env}-${var.s3_bucket_name}-${count.index + 1}"
    }

    tags = {
        environment = var.env   # To filter the resources using Tags
    }

}
