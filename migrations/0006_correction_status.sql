-- 新增狀態 4 = 待訂正（交了，但要訂正），和未交（1 未交／2 再催／3 嚴重）分開
-- SQLite 不能直接改 CHECK，所以重建資料表，資料原樣搬過去
CREATE TABLE card_status_new (
  card_id     INTEGER NOT NULL REFERENCES cards (id),
  seat        INTEGER NOT NULL CHECK (seat >= 1),
  status      INTEGER NOT NULL CHECK (status BETWEEN 1 AND 4),
  updated_at  INTEGER NOT NULL,
  updated_by  TEXT,
  prev_status INTEGER NOT NULL DEFAULT 0,
  carried     INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (card_id, seat)
);
INSERT INTO card_status_new (card_id, seat, status, updated_at, updated_by, prev_status, carried)
  SELECT card_id, seat, status, updated_at, updated_by, prev_status, carried FROM card_status;
DROP TABLE card_status;
ALTER TABLE card_status_new RENAME TO card_status;
