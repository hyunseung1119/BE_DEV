#!/bin/bash
# ==========================================
#  BE_DEV 학습 진행 상황 뷰어
#  사용법: bash scripts/progress.sh
# ==========================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

PROGRESS_FILE="PROGRESS.md"

if [ ! -f "$PROGRESS_FILE" ]; then
    echo "PROGRESS.md not found. Run from project root."
    exit 1
fi

# Count statuses
TOTAL=$(grep -c "⬜\|🔄\|✅" "$PROGRESS_FILE" 2>/dev/null || echo 0)
DONE=$(grep -c "✅" "$PROGRESS_FILE" 2>/dev/null || echo 0)
IN_PROGRESS=$(grep -c "🔄" "$PROGRESS_FILE" 2>/dev/null || echo 0)
WAITING=$((TOTAL - DONE - IN_PROGRESS))

if [ "$TOTAL" -gt 0 ]; then
    PERCENT=$((DONE * 100 / TOTAL))
else
    PERCENT=0
fi

# Progress bar
BAR_WIDTH=40
FILLED=$((PERCENT * BAR_WIDTH / 100))
EMPTY=$((BAR_WIDTH - FILLED))

echo ""
echo -e "${BOLD}${CYAN}╔══════════════════════════════════════════════════╗${NC}"
echo -e "${BOLD}${CYAN}║    BE_DEV: 1억 트래픽 MSA 마스터 프로젝트       ║${NC}"
echo -e "${BOLD}${CYAN}╚══════════════════════════════════════════════════╝${NC}"
echo ""

# Progress bar
printf "  진행률: ${GREEN}"
for ((i=0; i<FILLED; i++)); do printf "█"; done
printf "${NC}"
for ((i=0; i<EMPTY; i++)); do printf "░"; done
printf " ${BOLD}%d%%${NC}\n" "$PERCENT"

echo ""
echo -e "  ${GREEN}✅ 완료: ${DONE}${NC}  |  ${YELLOW}🔄 진행중: ${IN_PROGRESS}${NC}  |  ⬜ 대기: ${WAITING}  |  📊 전체: ${TOTAL}"
echo ""

# Current phase
CURRENT_PHASE=$(grep "현재 Phase:" "$PROGRESS_FILE" | head -1 | sed 's/.*: //')
echo -e "  ${BOLD}현재 Phase: ${BLUE}${CURRENT_PHASE}${NC}"
echo ""

# Phase breakdown
echo -e "  ${BOLD}Phase별 진행:${NC}"
echo -e "  ┌──────────────────────────────────────────┐"

PHASES=("0:기초 체력" "1:모놀리식" "2:MSA 전환" "3:EDA+가용성" "4:CQRS+Saga" "5:CDC+캐싱" "6:DB 심화" "7:테스트/CICD" "8:AWS 배포")

for phase_info in "${PHASES[@]}"; do
    NUM="${phase_info%%:*}"
    NAME="${phase_info#*:}"

    # Count for this phase section
    P_DONE=$(grep -A 20 "Phase ${NUM}:" "$PROGRESS_FILE" | grep -c "✅" 2>/dev/null || echo 0)
    P_TOTAL=$(grep -A 20 "Phase ${NUM}:" "$PROGRESS_FILE" | grep -c "⬜\|🔄\|✅" 2>/dev/null || echo 0)

    if [ "$P_TOTAL" -gt 0 ]; then
        P_PCT=$((P_DONE * 100 / P_TOTAL))
    else
        P_PCT=0
    fi

    # Mini bar
    MINI_WIDTH=15
    MINI_FILLED=$((P_PCT * MINI_WIDTH / 100))

    if [ "$P_PCT" -eq 100 ]; then
        STATUS="${GREEN}✅${NC}"
    elif [ "$P_PCT" -gt 0 ]; then
        STATUS="${YELLOW}🔄${NC}"
    else
        STATUS="⬜"
    fi

    printf "  │ ${STATUS} Phase %s: %-12s " "$NUM" "$NAME"
    printf "${GREEN}"
    for ((i=0; i<MINI_FILLED; i++)); do printf "▓"; done
    printf "${NC}"
    for ((i=MINI_FILLED; i<MINI_WIDTH; i++)); do printf "░"; done
    printf " %3d%% │\n" "$P_PCT"
done

echo -e "  └──────────────────────────────────────────┘"
echo ""
echo -e "  ${CYAN}다음 단계: claude 실행 후 \"Phase ${CURRENT_PHASE} 시작하자\" 입력${NC}"
echo ""
