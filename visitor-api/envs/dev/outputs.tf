# ============================================================================
# 경로: aws-terraform-labs/visitor-api/envs/dev/outputs.tf
# 용도: child module의 output을 화면에 다시 내보낸다
#
# 개념:
#   [5b] child output은 화면에 안 나옴 → root output이 다시 내보내야 보임
#   [5b] 참조 모양 = module.모듈이름.output이름 (child 안의 리소스 직접 참조 불가)
#   table_arn은 내보내지 않음: 계정 ID 포함 · 화면에 필요 없음
#        (root 안에서 필요하면 module.counter.table_arn 으로 사용)
# ============================================================================

output "table_name" {
  description = "DynamoDB table name for visit counts."
  value       = module.counter.table_name
}

output "site_parameter_names" {
  description = "Map of site key => SSM parameter name."
  value       = module.counter.site_parameter_names
}