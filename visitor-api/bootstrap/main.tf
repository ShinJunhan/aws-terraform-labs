# =============================================================================
# 파일: aws-terraform-labs/visitor-api/bootstrap/main.tf
# 용도: Visitor API의 Terraform state를 넣을 S3 버킷을 만듭니다.
#       (11/28 미니 실습에서는 만들고 당일 destroy · 12/2 영역 6에서 S3 backend로 사용)
#
# 개념
# - resource 블록: Terraform이 만들고 관리하는 객체. 라벨 2개 = 종류 + 로컬 이름  [4a]
#   주소 = aws_s3_bucket.state  (로컬 이름 "state"는 Terraform 안에서만 쓰임)
# - data 블록과 차이: data는 이미 있는 객체를 읽기만 함                          [4a]
# - bucket_prefix: 이름 앞부분만 정하면 AWS가 뒤에 고유한 숫자를 붙임
#   (버킷 이름은 전 세계에서 하나뿐이어야 함 · 코드에 계정 ID를 적지 않아도 됨)
# - "${ }" 문자열 template: 값을 글자 안에 넣음                                  [4e]
# - force_destroy = true: 안에 파일이 있어도 destroy 가능 (실습용 · 실제 state 버킷엔 쓰지 않음)
# - 새 S3 버킷은 기본으로 Block Public Access On · SSE-S3 암호화 적용
# =============================================================================

resource "aws_s3_bucket" "state" {
  # project와 environment 값으로 : "visitor-api-dev-"
  bucket_prefix = "${var.project}-${var.environment}-"

  force_destroy = true
}