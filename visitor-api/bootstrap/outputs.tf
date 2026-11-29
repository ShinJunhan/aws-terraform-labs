# =============================================================================
# 파일: aws-terraform-labs/visitor-api/bootstrap/outputs.tf
# 용도: apply 뒤에 보여 줄 값을 선언합니다 (12/2 backend 설정 때 버킷 이름을 여기서 가져감).
#
# 개념
# - output 블록: apply 뒤 값을 출력 · terraform output 으로 나중에 state에서 다시 봄 [4c]
# - child module에서는 output이 부모에게 값을 넘기는 유일한 방법                   [4c · 5b]
# - resource 속성 참조 = 종류.로컬이름.속성 (예: aws_s3_bucket.state.arn)          [4b]
# - id · arn 같은 속성은 apply 뒤에야 알 수 있음 → plan에는 (known after apply)    [4b]
# =============================================================================

output "bucket_name" {
  description = "Name of the state bucket"
  value       = aws_s3_bucket.state.id # 버킷 이름 (속성 id 또는 bucket)
}

output "bucket_arn" {
  description = "ARN of the state bucket"
  value       = aws_s3_bucket.state.arn # 버킷 ARN
}

output "region" {
  description = "Region where the bucket lives"
  value       = var.aws_region # variable 참조
}