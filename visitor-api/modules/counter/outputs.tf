# ============================================================================
# 경로: aws-terraform-labs/visitor-api/modules/counter/outputs.tf
# 용도: child module의 값을 root로 올려 보낸다
#
# 개념:
#   [5b] 값의 방향: 아래로 = module 블록 인수 · 위로 = output (유일한 방법)
#   [5b] child output은 화면에 안 나옴 → root output이 다시 내보내야 보임
#        root에서 참조: module.counter.table_name
#   [4b] 리소스 속성 참조 = 종류.이름.속성
#   [4e] for_each 리소스는 map → splat([*]) 불가 → for 식으로 모음
#        { for k, p in X : k => p.name } = 변수 둘 · { } → map
#   [4h] parameter value는 provider sensitive → 내보내지 않음 (필요도 없음)
# ============================================================================

# Lambda가 "어느 table에 쓸지" 알기 위한 이름
output "table_name" {
  description = "DynamoDB table name for visit counts."
  value       = aws_dynamodb_table.counts.name
}

# Lambda IAM 권한을 이 table 하나로 좁히기 위한 ARN (최소 권한)
# ARN에는 계정 ID가 들어 있음 → 공유할 때 가리기
output "table_arn" {
  description = "DynamoDB table ARN. Used for least-privilege IAM policies."
  value       = aws_dynamodb_table.counts.arn
}

# 사이트 이름 => parameter 이름 (map이라 사이트 하나를 key로 바로 꺼낼 수 있음)
output "site_parameter_names" {
  description = "Map of site key => SSM parameter name."
  value = {
    for k, p in aws_ssm_parameter.site : k => p.name
  }
}