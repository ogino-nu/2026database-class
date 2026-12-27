-- cities に無い都市を入れるとエラーになる（外部キーの確認）
INSERT INTO weather VALUES ('Berkeley', 45, 53, 0.0, '1994-11-29');

SELECT * FROM weather;
