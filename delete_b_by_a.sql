-- ============================================================
-- Aテーブルの条件抽出でBテーブルのレコードを削除するSQL
-- ============================================================

-- ■ 方法1: JOIN を使う方法（推奨）
-- AテーブルとBテーブルを結合し、Aテーブルの条件に一致するBテーブルのレコードを削除する
DELETE B
FROM B
INNER JOIN A ON A.id = B.a_id
WHERE A.status = '無効';

-- ■ 方法2: サブクエリ (IN) を使う方法
-- Aテーブルから条件に合うIDを取得し、それに一致するBテーブルのレコードを削除する
DELETE FROM B
WHERE a_id IN (
    SELECT id FROM A WHERE status = '無効'
);

-- ■ 方法3: EXISTS を使う方法
-- Aテーブルに条件を満たすレコードが存在する場合にBテーブルのレコードを削除する
DELETE FROM B
WHERE EXISTS (
    SELECT 1 FROM A WHERE A.id = B.a_id AND A.status = '無効'
);

-- ============================================================
-- 実用例: テーブル定義と具体的なシナリオ
-- ============================================================

-- テーブル例:
--   A: ユーザーテーブル (id, name, status)
--   B: 注文テーブル     (id, a_id, order_date, amount)

-- 例1: 退会済みユーザーの注文データを削除
DELETE B
FROM B
INNER JOIN A ON A.id = B.a_id
WHERE A.status = '退会済み';

-- 例2: 複数条件での削除（退会済み かつ 最終ログインが1年以上前）
DELETE B
FROM B
INNER JOIN A ON A.id = B.a_id
WHERE A.status = '退会済み'
  AND A.last_login < DATE_SUB(NOW(), INTERVAL 1 YEAR);

-- 例3: LEFT JOIN で Aテーブルに存在しない孤立レコードを削除
DELETE B
FROM B
LEFT JOIN A ON A.id = B.a_id
WHERE A.id IS NULL;

-- ============================================================
-- 削除前の確認用SELECT（本番実行前に必ず確認すること）
-- ============================================================

-- 削除対象のレコードを事前に確認する
SELECT B.*
FROM B
INNER JOIN A ON A.id = B.a_id
WHERE A.status = '無効';
