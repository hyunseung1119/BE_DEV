# 대용량 트래픽 MSA 이커머스 마스터 프로젝트

> 두 패스트캠퍼스 강의 커리큘럼을 통합한 실전 학습 로드맵
> 목표: CS 이론 + 백엔드 설계 + 인프라 + DB를 모두 챙기며 1억 트래픽 이커머스 시스템 구축

## 프로젝트 개요

- **언어**: Go (주력) + Python (스크립팅/모니터링)
- **아키텍처**: Monolith → MSA → EDA → CQRS → CDC (진화형)
- **인프라**: Docker → Docker Compose → (추후) AWS ECS/EKS
- **DB**: PostgreSQL + Redis + Kafka + (CDC) Debezium
- **도메인**: 이커머스 (사용자/상품/주문/결제/재고)

## 학습 원칙

1. **이론 먼저, 코드 나중** — 각 Phase 시작 시 개념/트레이드오프 토론
2. **점진적 진화** — 모놀리식에서 시작해 MSA로 분리하며 "왜"를 체감
3. **70/30 규칙** — Claude 70% 가이드 + 본인 30% 직접 구현
4. **Phase별 체크포인트** — 부하 테스트로 병목 직접 확인

---

## Phase 0: 기초 체력 (1-2주)
> 📚 커리큘럼 매핑: 강의1-Part1(트래픽 개론), 강의1-Part6(DB CS)

### 학습 목표
- 트래픽의 본질 이해 (TPS, DAU, 병목 유형)
- DB 핵심 개념 (커넥션 풀, 인덱스, 락, 트랜잭션 격리)
- Go 언어 기초 (이미 알면 스킵)

### 세부 내용
| # | 주제 | 핵심 질문 | 산출물 |
|---|------|-----------|--------|
| 0.1 | 트래픽이란 | DAU 안 늘었는데 왜 서버 터져? | `docs/concepts/traffic.md` |
| 0.2 | 병목 유형 | Read/Write/Lock/Cache 병목 | `docs/concepts/bottleneck.md` |
| 0.3 | DB 동시성 | IO vs 동시성 처리, 커넥션 풀 | `docs/concepts/db-concurrency.md` |
| 0.4 | 인덱스와 락 | 인덱스가 락 범위를 줄이는 원리 | `docs/concepts/index-lock.md` |
| 0.5 | 트랜잭션 | Isolation Level, MVCC | `docs/concepts/transaction.md` |
| 0.6 | Go 기초 | goroutine, channel, interface | 간단한 HTTP 서버 |

### 체크포인트
- [ ] 병목 4가지 유형을 설명할 수 있다
- [ ] DB 커넥션 풀 고갈 시나리오를 그릴 수 있다
- [ ] Go로 간단한 REST API를 만들 수 있다

---

## Phase 1: 모놀리식 이커머스 (2-3주)
> 📚 커리큘럼 매핑: 강의1-Part2(모놀리식~MSA), 강의2-Part1~4(환경설정, API)

### 학습 목표
- 클린 아키텍처 기반 Go 프로젝트 셋업
- 모놀리식으로 주문/결제 전체 흐름 구현
- **의도적으로 병목을 체험** → MSA 분리 동기 확보

### 세부 내용
| # | 주제 | 구현 내용 | 키 개념 |
|---|------|-----------|---------|
| 1.1 | 프로젝트 구조 | 클린 아키텍처, 폴더 구조 | DDD, Hexagonal |
| 1.2 | DB 스키마 | 사용자/상품/주문/결제 테이블 | 데이터 모델링, 정규화 |
| 1.3 | 사용자 서비스 | 회원가입, 로그인, JWT | 해싱, 인증/인가 |
| 1.4 | 상품 서비스 | CRUD, 검색 | 인덱싱, 페이지네이션 |
| 1.5 | 주문 API | 주문 생성 (동기 트랜잭션) | ACID, 분산 트랜잭션 문제 |
| 1.6 | 결제 로직 | 결제 처리, 상태 관리 | 상태 머신, 멱등성 |
| 1.7 | 부하 테스트 | k6/vegeta로 병목 재현 | TPS 측정, 프로파일링 |

### 체크포인트
- [ ] 모놀리식 이커머스가 동작한다
- [ ] 부하 테스트에서 병목 지점을 직접 확인했다
- [ ] "어디서 왜 느려지는지" 설명할 수 있다

---

## Phase 2: MSA 전환 (2-3주)
> 📚 커리큘럼 매핑: 강의1-Part2(MSA 실습), 강의2-Part5~7(사용자/상품/주문 서비스)

### 학습 목표
- 도메인 기반 서비스 분리 원칙
- API Gateway 구현
- 서비스 간 통신 (REST → gRPC)

### 세부 내용
| # | 주제 | 구현 내용 | 키 개념 |
|---|------|-----------|---------|
| 2.1 | 서비스 분리 설계 | Order/Payment/Product/User | Bounded Context, DDD |
| 2.2 | 데이터 분리 | 서비스별 DB 분리 | 데이터 소유권, 결합도 |
| 2.3 | API Gateway | 라우팅, 인증, Rate Limiting | Reverse Proxy, Load Balancing |
| 2.4 | REST 통신 | 서비스 간 HTTP 호출 | 타임아웃, 재시도, 서킷브레이커 |
| 2.5 | gRPC 전환 | User/Payment 서비스 gRPC화 | Protobuf, S2S 통신 |
| 2.6 | 시크릿 관리 | Vault 연동 | 12-Factor App |
| 2.7 | 성능 비교 | 모놀리식 vs MSA 벤치마크 | 레이턴시, 처리량 비교 |

### 체크포인트
- [ ] 4개 서비스가 독립 배포 가능하다
- [ ] gRPC로 서비스 간 통신이 동작한다
- [ ] 모놀리식 대비 성능 차이를 측정했다

---

## Phase 3: 가용성과 EDA (2-3주)
> 📚 커리큘럼 매핑: 강의1-Part3(EDA), 강의2-Part8(결제/Fallback)

### 학습 목표
- 분산 환경의 장애 대응 패턴
- Kafka 기반 이벤트 드리븐 전환
- 멱등성, Idempotency 구현

### 세부 내용
| # | 주제 | 구현 내용 | 키 개념 |
|---|------|-----------|---------|
| 3.1 | 가용성 기초 | Noisy Neighbor, Cascading Failure | SLA, SLO, Error Budget |
| 3.2 | Rate Limiter | Token Bucket / Sliding Window | 알고리즘 선택 트레이드오프 |
| 3.3 | Timeout & CB | 타임아웃 + Circuit Breaker 적용 | Hystrix 패턴, Fail Fast |
| 3.4 | Kafka 도입 | Producer/Consumer 기본 | 파티션, 오프셋, Consumer Group |
| 3.5 | 비동기 결제 | 주문→결제를 Kafka로 분리 | 결합도 완화, 최종 일관성 |
| 3.6 | 멱등성 구현 | Idempotency Key + 재시도 | Exactly-once vs At-least-once |
| 3.7 | Fallback 설계 | 장애 시나리오 대응 | Graceful Degradation |
| 3.8 | 결제 게이트웨이 | 외부 PG 연동 + 웹훅 | 웹훅 보안, 재시도 전략 |

### 체크포인트
- [ ] 외부 서비스 장애 시에도 주문 서비스가 살아있다
- [ ] Kafka 기반 비동기 결제가 동작한다
- [ ] 멱등성 키로 중복 결제를 방지한다

---

## Phase 4: CQRS + Event Sourcing + Saga (2-3주)
> 📚 커리큘럼 매핑: 강의1-Part4(CQRS/Saga), 강의2-Part11(SAGA 패턴)

### 학습 목표
- 분산 트랜잭션 해결 패턴 (Saga, Outbox)
- CQRS로 읽기/쓰기 분리
- Event Sourcing 이해

### 세부 내용
| # | 주제 | 구현 내용 | 키 개념 |
|---|------|-----------|---------|
| 4.1 | 분산 트랜잭션 | 2PC의 문제점 | CAP 정리, BASE |
| 4.2 | Outbox Pattern | 이벤트 발행 보장 | 트랜잭셔널 아웃박스 |
| 4.3 | Saga Pattern | 주문→결제→재고 보상 트랜잭션 | Choreography vs Orchestration |
| 4.4 | CQRS 설계 | 조회 전용 모델 분리 | Command/Query 분리 원칙 |
| 4.5 | CQRS 구현 | 주문 조회 최적화 | Materialized View, Read Replica |
| 4.6 | Event Sourcing | 이벤트 저장소 구현 | 이벤트 리플레이, 스냅샷 |
| 4.7 | 통합 실습 | 주문-결제-재고 정합성 보장 | End-to-End Saga Flow |

### 체크포인트
- [ ] Saga로 주문-결제-재고 정합성이 보장된다
- [ ] CQRS로 조회 성능이 10배+ 향상됐다
- [ ] 보상 트랜잭션이 올바르게 동작한다

---

## Phase 5: CDC + 캐싱 + 집계 최적화 (2주)
> 📚 커리큘럼 매핑: 강의1-Part5(CDC/Redis/ETL)

### 학습 목표
- CDC(Change Data Capture)로 실시간 데이터 동기화
- Redis 캐싱 전략 심화
- Aggregate Table로 통계/집계 최적화

### 세부 내용
| # | 주제 | 구현 내용 | 키 개념 |
|---|------|-----------|---------|
| 5.1 | Redis 심화 | 캐시 전략 (Aside/Through/Behind) | 캐시 스탬피드, TTL 설계 |
| 5.2 | CDC 기본 | Debezium + Kafka Connect | Log-based CDC, Binlog |
| 5.3 | CDC + Outbox | Outbox 테이블 CDC 연동 | 이벤트 발행 보장 강화 |
| 5.4 | CDC + CQRS | 읽기 모델 자동 동기화 | Eventually Consistent |
| 5.5 | ETL Pipeline | 일/시간별 집계 테이블 | Aggregate Table, 배치 vs 스트림 |
| 5.6 | 대시보드 | 실시간 통계 조회 API | 집계 쿼리 최적화 |

### 체크포인트
- [ ] CDC로 DB 변경이 실시간으로 다른 서비스에 반영된다
- [ ] Aggregate Table로 통계 쿼리가 100ms 이하다
- [ ] 캐시 전략이 명확히 문서화되어 있다

---

## Phase 6: DB 심화 + 분산 시스템 (2주)
> 📚 커리큘럼 매핑: 강의1-Part6(파티셔닝~분산시스템)

### 학습 목표
- 파티셔닝/샤딩 전략
- 복제 (리더/팔로워, 멀티 리더)
- 분산 시스템 합의 알고리즘

### 세부 내용
| # | 주제 | 구현 내용 | 키 개념 |
|---|------|-----------|---------|
| 6.1 | 파티셔닝 | 테이블 파티셔닝 적용 | Range/Hash/List Partitioning |
| 6.2 | Kafka 파티셔닝 | 파티션 키 설계 | 순서 보장, 리밸런싱 |
| 6.3 | 샤딩 | DB 샤딩 설계 | Consistent Hashing |
| 6.4 | 복제 | Read Replica 구성 | Replication Lag, 읽기 일관성 |
| 6.5 | 분산 합의 | Raft 알고리즘 이해 | Leader Election, Split Brain |
| 6.6 | 분산 트랜잭션 | 2PC vs Saga 심화 비교 | FLP Impossibility |

### 체크포인트
- [ ] 주문 테이블이 월별로 파티셔닝되어 있다
- [ ] Read Replica로 읽기 부하가 분산된다
- [ ] CAP 정리를 실제 시스템에 매핑할 수 있다

---

## Phase 7: 테스트 + 모니터링 + CI/CD (2주)
> 📚 커리큘럼 매핑: 강의2-Part10(테스트/트레이싱), 강의2-Part12(CI/CD)

### 학습 목표
- 단위/통합/E2E 테스트 (80%+ 커버리지)
- 분산 트레이싱 (Jaeger)
- CI/CD 파이프라인

### 세부 내용
| # | 주제 | 구현 내용 | 키 개념 |
|---|------|-----------|---------|
| 7.1 | 단위 테스트 | GoMock 기반 테스트 | Table-driven Tests, Mock |
| 7.2 | 통합 테스트 | Testcontainers 활용 | DB/Kafka 통합 테스트 |
| 7.3 | 분산 트레이싱 | Jaeger + OpenTelemetry | Span, Trace, 전파 |
| 7.4 | 로깅 전략 | 구조화된 로그, 요청 ID | Correlation ID |
| 7.5 | CI/CD | GitHub Actions 파이프라인 | 빌드/테스트/배포 자동화 |
| 7.6 | 부하 테스트 | k6로 1억 트래픽 시뮬레이션 | 성능 기준선, SLA 검증 |

### 체크포인트
- [ ] 테스트 커버리지 80%+ 달성
- [ ] Jaeger에서 주문→결제 전체 흐름이 추적된다
- [ ] PR merge → 자동 배포 파이프라인이 동작한다

---

## Phase 8: AWS 배포 + 운영 (추후 - AWS 계정 확보 후)
> 📚 실전 운영 환경 배포

### 세부 내용
| # | 주제 | 구현 내용 |
|---|------|-----------|
| 8.1 | 컨테이너화 | 서비스별 Dockerfile, Multi-stage Build |
| 8.2 | ECS/EKS | 서비스 오케스트레이션 |
| 8.3 | RDS + ElastiCache | Managed DB + Redis |
| 8.4 | MSK | Managed Kafka |
| 8.5 | ALB + Route53 | 로드밸런서 + DNS |
| 8.6 | CloudWatch + X-Ray | 모니터링 + 트레이싱 |
| 8.7 | 비용 최적화 | Reserved Instance, Spot |

---

## 기술 스택 전체 맵

```
┌─────────────────────────────────────────────────────┐
│                    Client (k6 부하테스트)              │
└───────────────────────┬─────────────────────────────┘
                        │
┌───────────────────────▼─────────────────────────────┐
│              API Gateway (Go)                        │
│         Rate Limiting, Auth, Routing                 │
└──┬──────────┬──────────┬──────────┬─────────────────┘
   │          │          │          │
┌──▼──┐  ┌───▼──┐  ┌───▼───┐  ┌──▼─────┐
│User │  │Product│  │ Order │  │Payment │  ← Go 마이크로서비스
│Svc  │  │ Svc  │  │  Svc  │  │  Svc   │
└──┬──┘  └──┬───┘  └──┬────┘  └──┬─────┘
   │        │         │          │
   │    gRPC/REST     Kafka      Kafka     ← 통신
   │        │         │          │
┌──▼──┐  ┌──▼──┐  ┌──▼──┐  ┌───▼──┐
│PG DB│  │PG DB│  │PG DB│  │PG DB │     ← 서비스별 DB
└─────┘  └──┬──┘  └──┬──┘  └──────┘
            │        │
         ┌──▼────────▼──┐
         │  Debezium CDC │  → Kafka → CQRS Read Model
         └───────────────┘
                │
         ┌──────▼──────┐
         │ Redis Cache  │  ← 캐싱 레이어
         └─────────────┘
```

## 진행 방식

각 Phase는 다음 사이클로 진행:
1. **📖 이론 세션** — Claude와 개념/트레이드오프 토론
2. **🏗️ 설계 세션** — 아키텍처/스키마/인터페이스 설계
3. **💻 구현 세션** — TDD로 코딩 (70% Claude + 30% 직접)
4. **🔍 리뷰 세션** — 코드 리뷰 + 부하 테스트
5. **📝 회고** — 배운 점 정리, 다음 Phase 연결

## 예상 총 기간: 14-20주 (하루 2-3시간 기준)
