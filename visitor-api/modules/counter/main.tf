# ============================================================================
# 경로: aws-terraform-labs/visitor-api/modules/counter/main.tf
# 용도: 방문 수 저장소(DynamoDB)와 사이트별 설정(SSM parameter)을 만든다
#
# 개념:
#   [4e] locals = module 안에서 계산해 쓰는 값 · 참조는 local.이름 (단수)
#   [4e] merge(map, map) = map 합치기 · 같은 key는 뒤의 값이 이김
#   [4e] jsonencode(값) = 값을 JSON 문자열로 바꿈 (SSM은 문자열만 저장)
#   [4e] for_each = map → key마다 리소스 하나 · each.key · each.value
#   [4d] each.value가 object면 each.value.속성 으로 한 번 더 꺼냄
#   [4f] lifecycle 인수(prevent_destroy)는 변수 불가 → 환경마다 다르게 못 함
#        → AWS 쪽 deletion_protection_enabled는 변수 가능 · 콘솔 삭제도 막음
#   [2a] provider 블록 없음 → root의 provider와 default_tags를 물려받음
# 비용: DynamoDB on-demand (요청 없으면 $0) · SSM Standard (무료)
# ============================================================================

# ── 공통 이름 · 태그 ────────────────────────────────────────────────────────
locals {
  # 예: visitor-api-dev
  name_prefix = "${var.project}-${var.environment}"

  # module이 만드는 리소스에만 붙는 태그
  # (Project · ManagedBy는 root provider의 default_tags가 모든 리소스에 붙임)
  common_tags = {
    Environment = var.environment
    Component   = "counter"
  }
}

# ── 방문 수 저장소 ──────────────────────────────────────────────────────────
resource "aws_dynamodb_table" "counts" {
  name = "${local.name_prefix}-counts" # 예: visitor-api-dev-counts

  # on-demand: 요청이 있을 때만 요금 · 요청 없으면 $0 (Cost-Safe)
  billing_mode = "PAY_PER_REQUEST"

  # partition key. 값은 나중에 "사이트#경로" (예: main#/projects)
  # DynamoDB는 키로 쓰는 속성만 선언 (나머지 속성은 자유)
  hash_key = "pk"

  attribute {
    name = "pk"
    type = "S" # S = 문자열
  }

  # AWS 쪽 삭제 보호: 변수 가능 (dev = false · prod = true)
  # 켜져 있으면 plan은 통과하고 apply(destroy) 때 AWS API가 거절
  deletion_protection_enabled = var.enable_deletion_protection

  tags = local.common_tags
}

# ── 사이트별 설정 ───────────────────────────────────────────────────────────
resource "aws_ssm_parameter" "site" {
  # [4e] map의 key(사이트 이름)마다 parameter 하나
  #      주소 = aws_ssm_parameter.site["main"] · 사이트를 빼면 그것만 삭제
  for_each = var.sites

  # 예: /visitor-api/dev/sites/main  (경로 모양 → 경로 아래를 한 번에 읽기 가능)
  name = "/${var.project}/${var.environment}/sites/${each.key}"
  type = "String"

  # SSM 값은 문자열 하나 → object를 JSON 문자열로
  # set(string)은 Terraform이 정렬해서 다루므로 JSON 순서가 매번 같음
  value = jsonencode({
    # [4d] each.value = 지금 사이트의 object → .origin 으로 속성 꺼냄
    origin        = each.value.origin
    allowed_paths = each.value.allowed_paths
  })

  # 공통 태그 + 이 parameter의 사이트 이름
  tags = merge(local.common_tags, { Site = each.key })
}