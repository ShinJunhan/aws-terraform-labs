# ============================================================================
# 경로: aws-terraform-labs/visitor-api/envs/dev/backend.tf
# 용도: dev 환경의 state를 S3에 저장 (bootstrap이 만든 버킷)
#
# 개념:
#   [6a] backend 블록이 없으면 local backend (이 폴더의 terraform.tfstate)
#   [6c] backend 블록은 init이 가장 먼저 읽음 → 변수 · locals 불가
#        → partial configuration: 환경마다 다른 값(bucket · key · region)은
#          backend.hcl에 두고 terraform init -backend-config=backend.hcl 로 넘김
#   [6b] use_lockfile = true → 같은 버킷에 <key>.tflock 잠금 파일
#        (DynamoDB 잠금 방식은 deprecated)
#   backend 블록은 전체에서 하나만 · terraform 블록은 여러 파일에 나눠도 됨
# ============================================================================

terraform {
  backend "s3" {
    # bucket · key · region은 backend.hcl (commit 안 함)
    use_lockfile = true # 모든 환경 공통: 동시 실행 막기
    encrypt      = true # 모든 환경 공통: state 암호화 저장
  }
}