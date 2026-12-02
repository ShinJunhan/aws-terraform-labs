# ============================================================================
# 경로: aws-terraform-labs/visitor-api/envs/dev/variables.tf
# 용도: root(dev)가 받을 변수 선언. 실제 값은 terraform.tfvars (commit 안 함)
#
# 개념:
#   [4c] 선언(variables.tf) vs 값(terraform.tfvars) 분리
#   [4c] terraform.tfvars = 정확한 이름이면 자동으로 읽힘 (-var-file 불필요)
#   [5b] root의 var.environment와 child의 var.environment는 서로 다른 변수
#        → module 블록이 연결 (module마다 자기 범위)
#   validation은 child에만: module은 자기 입력을 스스로 지킴 (중복 방지)
#   타입은 child와 같게: 다르면 넘길 때 타입 에러
# ============================================================================

variable "environment" {
  type        = string
  description = "Environment name passed to the counter module."
}

variable "sites" {
  description = "Sites passed to the counter module. Key = site key."
  type = map(object({
    origin        = string
    allowed_paths = optional(set(string), ["/"])
  }))
}

variable "enable_deletion_protection" {
  type        = bool
  default     = false
  description = "Turn on DynamoDB deletion protection. Use true for prod."
}