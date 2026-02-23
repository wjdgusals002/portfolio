# Day 01 — MySQL 트랜잭션 & REPEATABLE READ

### 목적
- MySQL의 기본 격리 수준인 Repeatable Read가 트랜잭션 내부에서 어떻게 동작하는지 직접 확인

### 환경
- MySQL 8.0(Docker 환경)
- Engine: InnoDB
- 기본 격리 수준: Repeatable Read

```sql
SELECT @@transaction_isolation;
- 결과
REPEATABLE-READ

-- 테스트 테이블 구성
CREATE TABLE accounts (
  account_id INT PRIMARY KEY AUTO_INCREMENT,
  owner_name VARCHAR(100) NOT NULL,
  balance INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO accounts (owner_name, balance)
VALUES ('Alice', 100000),
       ('Bob', 50000);


-- commit 전에 가시성을 확인
--세션 1
START TRANSACTION;

UPDATE accounts
SET balance = balance - 10000
WHERE account_id = 1;

-- 세션 
SELECT balance
FROM accounts
WHERE account_id = 1;
-- 결과
100000

-- commit 후에 결과가 바뀌는 것을 확인 함
```

## 핵심 개념
1. 트랜잭션은 commit 전까지 외부에 공개 되지 않음
2. Repeatable read는 **트랜잭션 단위 스냅샷** 을 유지
    - 같은 트랜잭션 안에서는 다른 세션이 commit한 데이터가 보이지 않음
3. 세션 단위가 아닌 트랜잭션 단위
    - repeatable read는 같은 섹션이 아니라 **같은 트랜잭션 안에서 일관성을 보장**
    