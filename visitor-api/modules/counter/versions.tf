# ============================================================================
# 경로: aws-terraform-labs/visitor-api/modules/counter/versions.tf
# 용도: 이 child module이 필요로 하는 Terraform · provider 버전 선언
#
# 개념:
#   [5b] child module에는 provider 블록을 두지 않음
#        → root의 provider 설정(region · 자격 증명 · default_tags)을 물려받음
#        → provider 블록이 있으면 module 블록에 count · for_each · depends_on 불가
#   [2a] required_providers = 출처(source)와 버전 조건 선언 (설정이 아님)
#   [2a] child = 최소 조건(>=) · root = 실제 범위(~>) · lock 파일 = 정확한 버전
#   [2a] Terraform은 root와 모든 child의 조건을 함께 만족하는 버전을 고름
# ============================================================================

terraform {
  # optional() 기본값은 1.3+ · 시험 기준 버전에 맞춤
  required_version = ">= 1.12.0"

  required_providers {
    aws = {
      source = "hashicorp/aws"

      # [2a] >= = 최소 버전만 정함 (child module 관례 · 범위 고정은 root의 ~>)
      version = ">= 6.0"
    }
  }
}