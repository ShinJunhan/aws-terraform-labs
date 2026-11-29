# =============================================================================
# 파일: aws-terraform-labs/visitor-api/bootstrap/variables.tf
# 용도: 이 configuration이 밖에서 받는 입력값(input variable)을 선언합니다.
#
# 개념
# - variable 블록: type · default · description · validation · sensitive 등   [4c]
# - default가 있으면 선택, 없으면 필수 → 값이 없으면 plan/apply 때 물어봄
#   (-input=false면 묻지 않고 오류)                                           [4c]
# - 값 우선순위 (낮음 → 높음):
#   default < TF_VAR_이름 환경 변수 < terraform.tfvars < terraform.tfvars.json
#   < *.auto.tfvars(.json) < 명령줄 -var · -var-file (뒤에 적은 것이 이김)       [4c]
# - 참조는 var.이름 (예: var.environment)                                      [4b]
# - *.tfvars 파일은 .gitignore 대상 → 공개 repo에 올리지 않음
# =============================================================================

variable "aws_region" {
  type        = string
  description = "AWS region for the lab"
  default     = "us-east-1"
}

variable "project" {
  type        = string
  description = "Project name used in resource names"
  default     = "visitor-api"
}

variable "environment" {
  type        = string
  description = "Environment name, such as dev"
  # 일부러 default 없음 → 필수 variable (오늘 4c 실험용: 묻기 · -input=false · TF_VAR_ · -var)
}