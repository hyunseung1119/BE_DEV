# Phase 0: 기초 체력

> 트래픽, DB, Go — 본격적인 구현 전에 탄탄한 기초를 쌓습니다.

## 학습 목표

코드를 작성하기 전에, **"왜 이 구조가 필요한지"**를 이해하는 것이 목표입니다.

- 트래픽이란 무엇이고, 왜 시스템을 복잡하게 만드는가?
- DB에서 진짜 병목은 어디서 발생하는가?
- Go로 간단한 HTTP 서버를 만들 수 있는가?

## 스텝별 가이드

### Step 0.1: 트래픽의 본질
```
Claude에게: "Phase 0.1 시작하자. 트래픽이 뭔지부터 알려줘"
```

**핵심 질문들:**
- DAU가 안 늘었는데 왜 서버가 터질 수 있을까?
- 기능 하나 추가했을 뿐인데 트래픽이 3배가 된다고?
- 평균 TPS는 왜 의미 없는 지표인가?

**산출물:** `docs/concepts/traffic.md`

### Step 0.2: 병목의 4가지 유형
```
Claude에게: "Phase 0.2 병목 유형 알려줘"
```

**핵심 질문들:**
- Read 병목 vs Write 병목의 차이는?
- Lock Contention이란 무엇이고 왜 기하급수적으로 증가하는가?
- 캐시 부재 시 어떤 일이 벌어지는가?

**산출물:** `docs/concepts/bottleneck.md`

### Step 0.3: DB 동시성의 본질
```
Claude에게: "Phase 0.3 DB 성능의 본질 알려줘"
```

**핵심 질문들:**
- DB 성능 = IO가 아니라 동시성 처리 능력?
- 커넥션 풀이 왜 항상 병목의 시작인가?
- 병목은 왜 선형이 아니라 기하급수적인가?

**산출물:** `docs/concepts/db-concurrency.md`

### Step 0.4: 인덱스와 락
```
Claude에게: "Phase 0.4 인덱스가 락 범위를 줄이는 원리 설명해줘"
```

**산출물:** `docs/concepts/index-lock.md`

### Step 0.5: 트랜잭션 격리 수준
```
Claude에게: "Phase 0.5 트랜잭션 Isolation Level 설명해줘"
```

**산출물:** `docs/concepts/transaction.md`

### Step 0.6: Go 기초 + 첫 HTTP 서버
```
Claude에게: "Phase 0.6 Go로 간단한 REST API 만들어보자"
```

**산출물:** `phases/phase-0/main.go` — 간단한 Hello World API

## 체크포인트

Phase 0 완료 조건 — 아래 질문에 답할 수 있어야 합니다:

- [ ] "트래픽 증가가 시스템에 미치는 영향을 3가지 이상 설명할 수 있다"
- [ ] "DB 병목의 4가지 유형을 설명할 수 있다"
- [ ] "인덱스가 성능에 도움이 되는 진짜 이유를 설명할 수 있다"
- [ ] "Go로 HTTP 서버를 만들고 JSON 응답을 반환할 수 있다"

## 다음 Phase로
```
Claude에게: "Phase 0 완료! Phase 1로 넘어가자"
```
