#!/bin/bash
# Phase 시작 도우미 스크립트
# 사용법: ./scripts/start-phase.sh <phase_number> <step_number>
# 예시: ./scripts/start-phase.sh 0 1

PHASE=$1
STEP=$2

if [ -z "$PHASE" ] || [ -z "$STEP" ]; then
    echo "사용법: ./scripts/start-phase.sh <phase> <step>"
    echo "예시: ./scripts/start-phase.sh 0 1"
    echo ""
    echo "Phase 목록:"
    echo "  0: 기초 체력 (트래픽, DB, Go 기초)"
    echo "  1: 모놀리식 이커머스 구축"
    echo "  2: MSA 전환"
    echo "  3: 가용성과 EDA (Kafka)"
    echo "  4: CQRS + Event Sourcing + Saga"
    echo "  5: CDC + 캐싱 + 집계"
    echo "  6: DB 심화 + 분산 시스템"
    echo "  7: 테스트 + 모니터링 + CI/CD"
    echo "  8: AWS 배포"
    exit 1
fi

echo "=========================================="
echo "  Phase ${PHASE} - Step ${STEP} 시작"
echo "=========================================="
echo ""
echo "Claude에게 다음과 같이 요청하세요:"
echo ""
echo "  \"Phase ${PHASE}, Step ${STEP} 시작하자.\""
echo "  \"먼저 이론부터 설명해줘.\""
echo ""
echo "또는 바로 실습으로:"
echo ""
echo "  \"Phase ${PHASE}.${STEP} 실습 코드 작성하자.\""
echo ""
echo "=========================================="
