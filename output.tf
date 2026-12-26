##output "roas_bucket_id" {
##  description = "The name/ID of the ROAS raw s3 bucket"
##  value       = aws_s3_bucket.roas_raw_bucket.id

#}

##output "roas_bucket_arn" {
##  description = "the ARN of roas raw S3 bucket"
##  value       = aws_s3_bucket.roas_raw_bucket.arn
##}


output "data_lake_bucket_arns" {
  description = "Map of data lake layer names to their to s3 bucket ARNs"
  value       = { for layer, bucket in aws_s3_bucket.data_lake : layer => bucket.arn }
}


output "etl_tracker_table_name" {
  description = "Name of the dynamoDB ETL metadata table"
  value       = aws_dynamodb_table.etl_metadata.name
}

output "etl_tracker_table_arn" {
  description = "ARN of dynamic ETL metadata table"
  value       = aws_dynamodb_table.etl_metadata.arn
}
