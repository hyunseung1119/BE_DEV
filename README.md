# BE_DEV: 1억 트래픽 이커머스 MSA 마스터 프로젝트

> Monolith → MSA → EDA → CQRS → CDC 진화형 학습 프로젝트
> Claude Code와 함께하는 대용량 트래픽 백엔드 아키텍처 실전 가이드

```
Phase 0        Phase 1         Phase 2        Phase 3       Phase 4       Phase 5
기초 체력  →  모놀리식 구축  →  MSA 전환  →  EDA/Kafka  →  CQRS/Saga  →  CDC
  │              │               │              │             │            │
  │   ┌──────────▼──────────┐    │    ┌─────────▼────────┐    │     ┌──────▼──────┐
  │   │ 주문/결제/상품/유저  │    │    │  Kafka 비동기     │    │     │  Debezium   │
  │   │ 하나의 서버에서 전부 │────▶    │  Circuit Breaker │────▶     │  실시간 CDC │
  │   │ → 병목 체험!        │    │    │  멱등성 보장      │    │     │  집계 최적화│
  │   └─────────────────────┘    │    └──────────────────┘    │     └────────────┘
  ▼                              ▼                            ▼
 DB/트래픽 이론              gRPC/Gateway                Event Sourcing
```

## 이 프로젝트가 특별한 이유

**강의를 듣는 게 아니라, 직접 만들면서 배웁니다.**

- 모놀리식으로 시작해서 **직접 병목을 체험**하고, MSA로 전환하는 "왜"를 체감
- 각 Phase마다 **이론 → 트레이드오프 토론 → TDD 구현 → 부하테스트** 사이클
- Claude Code와 **페어 프로그래밍** — 70% 가이드 + 30% 직접 코딩
- 2026년 기준 실무 기술 스택 (Go, gRPC, Kafka, CDC, k6)

## 빠른 시작

### 1. 환경 준비
```bash
# 필수
go version        # Go 1.22+
docker --version  # Docker 24+
git --version     # Git 2.40+

# Claude Code (학습 파트너)
npm install -g @anthropic-ai/claude-code
```

### 2. 프로젝트 클론
```bash
git clone https://github.com/hyunseung1119/BE_DEV.git
cd BE_DEV
```

### 3. 학습 시작
```bash
# Claude Code 실행
claude

# 그리고 이렇게 말하면 됩니다:
# "Phase 0.1부터 시작하자"
```

## 학습 로드맵

> 각 Phase의 브랜치에서 작업하고, 완료 시 main에 머지합니다.
> `git checkout phase/0-foundations`로 각 Phase의 시작점을 확인할 수 있습니다.

| Phase | 주제 | 핵심 기술 | 브랜치 | 예상 기간 |
|:-----:|------|-----------|--------|:---------:|
| **0** | [기초 체력](./phases/phase-0/README.md) | 트래픽 이론, DB CS, Go 기초 | `phase/0-foundations` | 1-2주 |
| **1** | [모놀리식 구축](./phases/phase-1/README.md) | Clean Arch, REST API, PostgreSQL | `phase/1-monolith` | 2-3주 |
| **2** | [MSA 전환](./phases/phase-2/README.md) | gRPC, API Gateway, 서비스 분리 | `phase/2-msa` | 2-3주 |
| **3** | [EDA + 가용성](./phases/phase-3/README.md) | Kafka, Circuit Breaker, 멱등성 | `phase/3-eda` | 2-3주 |
| **4** | [CQRS + Saga](./phases/phase-4/README.md) | Outbox, Saga, Event Sourcing | `phase/4-cqrs` | 2-3주 |
| **5** | [CDC + 캐싱](./phases/phase-5/README.md) | Debezium, Redis 심화, ETL | `phase/5-cdc` | 2주 |
| **6** | [DB 심화](./phases/phase-6/README.md) | 파티셔닝, 샤딩, 복제, 분산 합의 | `phase/6-distributed` | 2주 |
| **7** | [테스트 + CI/CD](./phases/phase-7/README.md) | GoMock, Jaeger, GitHub Actions | `phase/7-production` | 2주 |
| **8** | [AWS 배포](./phases/phase-8/README.md) | ECS, RDS, MSK, CloudWatch | `phase/8-aws` | 2주 |

## 기술 스택

```
Backend:    Go 1.22+ | Gin/Echo | gRPC | Clean Architecture
Database:   PostgreSQL 16 | Redis 7 | MongoDB (optional)
Messaging:  Apache Kafka | Debezium (CDC)
Infra:      Docker | Docker Compose | GitHub Actions
Cloud:      AWS (ECS, RDS, ElastiCache, MSK)
Testing:    GoMock | Testcontainers | k6 (부하테스트)
Observability: Jaeger | OpenTelemetry | Prometheus + Grafana
```

## 프로젝트 구조

```
BE_DEV/
├── README.md                    # 이 파일
├── ROADMAP.md                   # 상세 로드맵
├── PROGRESS.md                  # 진행 트래커
├── docs/
│   ├── concepts/                # 이론 정리 (트래픽, DB, 분산시스템)
│   ├── decisions/               # ADR (Architecture Decision Records)
│   └── diagrams/                # 아키텍처 다이어그램
├── phases/
│   ├── phase-0/                 # 기초 체력
│   ├── phase-1/                 # 모놀리식
│   ├── phase-2/                 # MSA
│   └── ...
├── services/                    # (Phase 2+) 마이크로서비스들
│   ├── gateway/
│   ├── user-service/
│   ├── product-service/
│   ├── order-service/
│   └── payment-service/
├── infra/
│   ├── docker/                  # Dockerfile들
│   ├── docker-compose.yml       # 로컬 개발 환경
│   └── aws/                     # (Phase 8) Terraform/CDK
├── scripts/
│   └── start-phase.sh           # Phase 시작 도우미
└── tests/
    ├── load/                    # k6 부하 테스트
    └── e2e/                     # E2E 테스트
```

## 학습 방식: Claude Code 페어 프로그래밍

각 Phase는 이 사이클로 진행합니다:

```
 ┌─────────────────────────────────────────────────────┐
 │                                                     │
 │   1. 이론 세션                                       │
 │   "Phase X.Y 시작하자. 먼저 이론부터 설명해줘"       │
 │          │                                          │
 │          ▼                                          │
 │   2. 트레이드오프 토론                               │
 │   "이 방식의 장단점은? 다른 선택지는?"               │
 │          │                                          │
 │          ▼                                          │
 │   3. 설계                                           │
 │   "인터페이스/스키마부터 설계하자"                    │
 │          │                                          │
 │          ▼                                          │
 │   4. TDD 구현                                       │
 │   "테스트 먼저 작성해줘, 구현은 내가 해볼게"         │
 │          │                                          │
 │          ▼                                          │
 │   5. 리뷰 + 부하테스트                              │
 │   "코드 리뷰해줘" / "부하 테스트 돌려보자"           │
 │          │                                          │
 │          ▼                                          │
 │   6. 회고 + 커밋                                    │
 │   자동으로 학습 로그 업데이트                        │
 │                                                     │
 └─────────────────────────────────────────────────────┘
```

### 유용한 프롬프트 모음

| 상황 | Claude에게 말하기 |
|------|-------------------|
| Phase 시작 | "Phase 0.1 시작하자" |
| 이론 먼저 | "이론부터 설명해줘. 트레이드오프 위주로" |
| 직접 해보기 | "테스트만 작성해줘, 구현은 내가 할게" |
| 모르겠을 때 | "이 코드 설명해줘" |
| 병목 확인 | "부하 테스트 돌려서 병목 찾아보자" |
| 진행 확인 | "현재 진행 상황 보여줘" |
| 개념 정리 | "방금 배운 거 docs에 정리해줘" |

## 누가 이 프로젝트를 해야 하나요?

- 백엔드 주니어~미드 레벨 개발자
- MSA/대용량 트래픽을 **이론만 아는** 상태에서 **직접 구현**해보고 싶은 분
- 면접에서 "트래픽 많은 시스템 설계해보셨나요?"에 대답하고 싶은 분
- Go 언어로 실무급 프로젝트를 경험하고 싶은 분

## 라이선스

MIT License - 자유롭게 학습/수정/공유 가능

## 참고 자료

이 프로젝트는 아래 교육 커리큘럼을 참고하여 재구성했습니다:
- 패스트캠퍼스 "프로젝트로 완성하는 대용량 트래픽 4대 아키텍처 초격차: MSA, EDA, CDC, CQRS"
- 패스트캠퍼스 "Golang으로 완성하는 MSA 커머스: 1억 트래픽 실전 아키텍처"

---

**Ready?** `claude`를 실행하고 "Phase 0.1 시작하자"라고 말해보세요.
