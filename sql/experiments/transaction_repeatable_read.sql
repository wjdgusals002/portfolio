-- 트랜잭션 시작
START TRANSACTION;

-- 업데이트
UPDATE accounts
SET balance = balance - 10000
WHERE account_id = 1;

-- 커밋
COMMIT;

-- 격리 수준 확인
SELECT @@transaction_isolation;