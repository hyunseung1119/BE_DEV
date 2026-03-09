#!/usr/bin/env python3
"""BE_DEV 학습 진행 상황 뷰어"""
import re
import os
import sys
import io

# Force UTF-8 output on Windows
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

# Colors (ANSI)
G = '\033[0;32m'   # Green
Y = '\033[1;33m'   # Yellow
B = '\033[0;34m'   # Blue
C = '\033[0;36m'   # Cyan
BOLD = '\033[1m'
NC = '\033[0m'     # Reset

def main():
    # Find PROGRESS.md
    script_dir = os.path.dirname(os.path.abspath(__file__))
    proj_root = os.path.dirname(script_dir)
    progress_file = os.path.join(proj_root, 'PROGRESS.md')

    if not os.path.exists(progress_file):
        print("PROGRESS.md not found. Run from project root.")
        return

    with open(progress_file, 'r', encoding='utf-8') as f:
        content = f.read()
        lines = content.split('\n')

    # Count statuses
    done = content.count('✅')
    in_progress = content.count('🔄')
    waiting = content.count('⬜')
    total = done + in_progress + waiting
    percent = (done * 100 // total) if total > 0 else 0

    # Current phase
    current = "0 (기초 체력)"
    for line in lines:
        if "현재 Phase:" in line:
            current = line.split("현재 Phase:")[1].strip()
            break

    # Header
    print()
    print(f"{BOLD}{C}╔══════════════════════════════════════════════════╗{NC}")
    print(f"{BOLD}{C}║   BE_DEV: 1억 트래픽 MSA 마스터 프로젝트        ║{NC}")
    print(f"{BOLD}{C}╚══════════════════════════════════════════════════╝{NC}")
    print()

    # Progress bar
    bar_w = 40
    filled = percent * bar_w // 100
    bar = f"{G}{'█' * filled}{NC}{'░' * (bar_w - filled)}"
    print(f"  진행률: {bar} {BOLD}{percent}%{NC}")
    print()
    print(f"  {G}✅ 완료: {done}{NC}  |  {Y}🔄 진행중: {in_progress}{NC}  |  ⬜ 대기: {waiting}  |  📊 전체: {total}")
    print()
    print(f"  {BOLD}현재 Phase: {B}{current}{NC}")
    print()

    # Phase breakdown
    phases = [
        ("0", "기초 체력"),
        ("1", "모놀리식"),
        ("2", "MSA 전환"),
        ("3", "EDA+가용성"),
        ("4", "CQRS+Saga"),
        ("5", "CDC+캐싱"),
        ("6", "DB 심화"),
        ("7", "테스트/CICD"),
        ("8", "AWS 배포"),
    ]

    print(f"  {BOLD}Phase별 진행:{NC}")
    print(f"  ┌────────────────────────────────────────────┐")

    for num, name in phases:
        # Find section and count
        pattern = rf"Phase {num}:"
        section_lines = []
        capturing = False
        for line in lines:
            if re.search(pattern, line):
                capturing = True
                section_lines = []
                continue
            if capturing:
                if line.startswith('## Phase') and f"Phase {num}:" not in line:
                    break
                section_lines.append(line)

        p_done = sum(1 for l in section_lines if '✅' in l)
        p_prog = sum(1 for l in section_lines if '🔄' in l)
        p_wait = sum(1 for l in section_lines if '⬜' in l)
        p_total = p_done + p_prog + p_wait
        p_pct = (p_done * 100 // p_total) if p_total > 0 else 0

        # Status icon
        if p_pct == 100:
            status = f"{G}✅{NC}"
        elif p_pct > 0:
            status = f"{Y}🔄{NC}"
        else:
            status = "⬜"

        # Mini bar
        mini_w = 12
        mini_filled = p_pct * mini_w // 100
        mini_bar = f"{G}{'▓' * mini_filled}{NC}{'░' * (mini_w - mini_filled)}"

        print(f"  │ {status} Phase {num}: {name:<12s} {mini_bar} {p_pct:3d}% │")

    print(f"  └────────────────────────────────────────────┘")
    print()

    # Tip
    print(f"  {C}💡 다음: claude 실행 → \"Phase {current.split()[0]} 시작하자\"{NC}")
    print()

if __name__ == '__main__':
    main()
