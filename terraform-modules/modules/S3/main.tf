resource "aws_s3_bucket" "my-s3-bucket" {
    count = var.s3_bucket_count
    bucket = "${var.env}-${var.s3_bucket_name}-${count.index + 1}"

    tags = {
        Name = "${var.env}-${var.s3_bucket_name}-${count.index + 1}"
        Environment = var.env
    }
}

resource "aws_s3_bucket_versioning" "my-s3-bucket-versioning" {
    count = var.s3_bucket_count
    bucket = aws_s3_bucket.my-s3-bucket[count.index].id
    versioning_configuration {
        status = "Enabled"
}
}
