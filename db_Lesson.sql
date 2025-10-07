mysql -u root -P
****

USE db_lesson;

SHOW TABLES;

Q1
CREATE TABLE departments (
  department_id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, ON UPDATE, CURRENT_TIMESTAMP,
);

DESC departments;

DESC people;

Q2
ALTER TABLE people ADD department_id INT UNSIGNED  AFTER email;

DESC people;

Q3
INSERT INTO departments (department_id, name)
  VALUES
  (1,'営業'),
  (2,'開発'),
  (3,'経理'),
  (4,'人事'),
  (5,'情報システム');

SELECT * FROM departments;

INSERT INTO people (name, email, department_id, age, gender)
  VALUES
  ('運営ほし', 'hoshi@beyond-works.co.jp', 4, 34, 1),
  ('花芽なずな', 'kaganazu@beyond-works.co.jp', 2, 24, 2),
  ('花芽すみれ', 'kagasumi@beyond-works.co.jp', 1, 24, 2),
  ('小雀とと', 'kogara@beyond-works.co.jp', 3, 25, 2),
  ('一ノ瀬うるは', 'itinose@beyond-works.co.jp', 2, 25, 2),
  ('胡桃のあ', 'kurumi@beyond-works.co.jp', 1, 25, 2),
  ('兎咲ミミ', 'tosaki@beyond-works.co.jp', 2, 24, 2),
  ('神成きゅぴ', 'kaminari@beyond-works.co.jp', 5, 25, 2),
  ('空澄セナ', 'asumi@beyond-works.co.jp', 2, 23, 2),
  ('橘ひなの', 'tachibana@beyond-works.co.jp', 1, 46, 2);

INSERT INTO reports (person_id, content)
  VALUES
  (7, 'ぶいすぽっ！ フェスの事前情報番組Vol.3の放送が無事終了した。'),
  (8, 'ぶいすぽっ！ フェスの事前情報番組に、 つな・もか と３人で出演したよ！'),
  (9, '【スプラトゥーン３】ジャイロ久しぶり元気にしてたか？'),
  (10,'【ＴＦＴ】チームＡのみんなであそぶ！'),
  (11,'【Grounded2】ムシムシしてきたぁ～🐜'),
  (12,'【LoL】#LTK 今日は本番です、がんばらせてください'),
  (13,'【LoL】チーム練習　#LTK'),
  (14,'【日本事故物件監視協会 → ８番出口】はなびさんと隣り合わせで監視します'),
  (15,'【League of Legends】#LTK DC無限スクリム'),
  (16,'【League of Legends】2-2-1やり #LTK #STWIN');

Q4
SELECT * FROM people;

UPDATE people SET department_id = '2' WHERE person_id = 1,
UPDATE people SET department_id = '3' WHERE person_id = 2,
UPDATE people SET department_id = '5' WHERE person_id = 3,
UPDATE people SET department_id = '1' WHERE person_id = 4,

SELECT * FROM people WHERE person_id = 1;
SELECT * FROM people WHERE person_id = 2;
SELECT * FROM people WHERE person_id = 3;
SELECT * FROM people WHERE person_id = 4;

Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC; 

Q6
SELECT
'name', 'email', 'age'
SELECT文は、レコードを表示させたいときに使用します。
文法にすると SELECT カラム名 FROM テーブル名 となります。
そのため、上記３つのカラムを用いて表示させる場合
SELECT name, email, age FROM テーブル名 となります。

FROM
'people'
FROM文は、データベース内のどのテーブルからデータを取得したいかを支持する際に使用します。
そのため、上記のテーブル名から取得する場合
SELECT カラム名 FROM people となります。

WHERE
'department_id' = 1
WHERE文は、データを表示させたり、更新する際に、特定の条件に一致するレコードを絞り込むために使用します。
そのため、上記のカラム名を用いた場合
SELECT * FROM テーブル名 WHERE department_id = 1 となります。

ORDER BY
'created_at';
ORDER BY は、データを表示させる際に使用し、レコードの順番を並べ替えるために使用します。
そのため、上記のカラム名を用いた場合
SELECT カラム名 FROM テーブル名 WHERE カラム名 ORDER BY created_at DESC; となります。

なお、デフォルトでは昇順となってるため
SELECT カラム名 FROM テーブル名 WHERE カラム名 ORDER BY created_at;
以上のようにASCやDESCを省略すると昇順となります。

Q7
SELECT name, age, gender FROM people WHERE (age BETWEEN 20 AND 29) AND gender = 2 OR (age BETWEEN 40 AND 49) AND gender = 1;

Q8
SELECT name, age, gender FROM people WHERE department_id = 1 ORDER BY age;

Q9
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 GROUP BY gender = 2;

Q10 
SELECT p.name, d.name, r.content 
  FROM people p
  JOIN departments d
  ON p.department_id = d.department_id
  JOIN reports r
  ON p.person_id = r.person_id;

Q11
SELECT p.person_id, p.name, r.content FROM people p LEFT OUTER JOIN reports r USING (person_id) WHERE content IS NULL;
