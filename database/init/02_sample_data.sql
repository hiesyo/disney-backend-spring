-- Sample data for Disney SNS
USE disney_db;

-- Insert sample characters
INSERT INTO characters (name, japanese_name, description, debut_year, franchise, icon_url) VALUES
('Mickey Mouse', 'ミッキーマウス', 'The iconic Disney mascot with big round ears', 1928, 'Classic', '/icons/mickey.png'),
('Minnie Mouse', 'ミニーマウス', 'Mickey\'s girlfriend with polka dot dress', 1928, 'Classic', '/icons/minnie.png'),
('Donald Duck', 'ドナルドダック', 'The sailor duck with a fiery temper', 1934, 'Classic', '/icons/donald.png'),
('Goofy', 'グーフィー', 'The clumsy but lovable dog', 1932, 'Classic', '/icons/goofy.png'),
('Elsa', 'エルサ', 'The Snow Queen from Frozen', 2013, 'Frozen', '/icons/elsa.png'),
('Anna', 'アナ', 'The princess from Frozen', 2013, 'Frozen', '/icons/anna.png'),
('Buzz Lightyear', 'バズ・ライトイヤー', 'Space Ranger action figure from Toy Story', 1995, 'Toy Story', '/icons/buzz.png'),
('Woody', 'ウッディ', 'Cowboy doll from Toy Story', 1995, 'Toy Story', '/icons/woody.png'),
('Belle', 'ベル', 'The bookworm princess from Beauty and the Beast', 1991, 'Princess', '/icons/belle.png'),
('Ariel', 'アリエル', 'The mermaid princess from The Little Mermaid', 1989, 'Princess', '/icons/ariel.png');

-- Insert sample users (パスワードは'password123'のハッシュ値)
INSERT INTO users (username, email, password_hash, display_name, bio) VALUES
('disney_fan_1', 'fan1@example.com', '$2a$10$rPpPzZYKU8PNGQw7L7vQ.urjhQ8M1RRvq0pM.kBsT1gQ9.XMNwb.2', 'ディズニー大好きユーザー', 'ディズニーパークが大好きです！年パス持ちです🏰'),
('mickey_lover', 'mickey@example.com', '$2a$10$rPpPzZYKU8PNGQw7L7vQ.urjhQ8M1RRvq0pM.kBsT1gQ9.XMNwb.2', 'ミッキー愛好家', 'ミッキーマウスが世界で一番好きです！'),
('princess_dreams', 'princess@example.com', '$2a$10$rPpPzZYKU8PNGQw7L7vQ.urjhQ8M1RRvq0pM.kBsT1gQ9.XMNwb.2', 'プリンセス好き', 'ディズニープリンセスたちに憧れています✨'),
('adventure_seeker', 'adventure@example.com', '$2a$10$rPpPzZYKU8PNGQw7L7vQ.urjhQ8M1RRvq0pM.kBsT1gQ9.XMNwb.2', 'アドベンチャー好き', 'スリル系アトラクションが大好きです！');

-- Insert sample memories
INSERT INTO memories (user_id, title, content, park_name, location_detail, visit_date, magic_rating) VALUES
(1, '最高のクリスマス体験！', 'クリスマスシーズンのディズニーランドは本当に魔法的でした。イルミネーションが美しく、パレードも感動的でした。', '東京ディズニーランド', 'ファンタジーランド', '2024-12-25', 5),
(2, 'ミッキーとの特別な出会い', 'グリーティングでミッキーと写真を撮れました！ミッキーの優しさに心が温まりました。', '東京ディズニーランド', 'ミートミッキー', '2024-12-20', 5),
(3, 'プリンセスドレスでパーク巡り', 'ベルのドレスを着てパークを回りました。たくさんのキャストさんが声をかけてくれて嬉しかったです。', '東京ディズニーランド', 'ファンタジーランド', '2024-12-18', 4),
(4, 'センター・オブ・ジ・アースの興奮', '久しぶりにセンター・オブ・ジ・アースに乗りました。相変わらずスリル満点で最高でした！', '東京ディズニーシー', 'ミステリアスアイランド', '2024-12-15', 5),
(1, '雨の日のパーク散策', '雨の日でも楽しめるディズニーの魔法。室内アトラクションを中心に回りました。', '東京ディズニーランド', 'トゥーンタウン', '2024-12-10', 3);

-- Insert sample memory tags
INSERT INTO memory_tags (memory_id, tag_name) VALUES
(1, 'クリスマス'), (1, 'イルミネーション'), (1, 'パレード'),
(2, 'ミッキー'), (2, 'グリーティング'), (2, '写真'),
(3, 'プリンセス'), (3, 'コスプレ'), (3, 'ベル'),
(4, 'アトラクション'), (4, 'スリル'), (4, 'ディズニーシー'),
(5, '雨'), (5, '室内'), (5, 'トゥーンタウン');

-- Insert sample plans
INSERT INTO plans (user_id, title, description, park_name, visit_date, duration_days, budget) VALUES
(1, '完璧なディズニーランド1日プラン', '朝から夜まで効率よく回るプランです。人気アトラクションを中心に組み立てました。', '東京ディズニーランド', '2025-01-15', 1, 15000.00),
(2, 'ミッキー三昧デート', 'ミッキーに会えるスポットを中心としたデートプランです。', '東京ディズニーランド', '2025-01-20', 1, 12000.00),
(3, 'プリンセス体験ツアー', 'プリンセス関連のアトラクションとグリーティングを楽しむプランです。', '東京ディズニーランド', '2025-01-25', 1, 18000.00);

-- Insert sample plan items
INSERT INTO plan_items (plan_id, time_slot, activity_name, activity_type, estimated_duration, priority, item_order) VALUES
(1, '09:00:00', '開園待ち', 'other', 30, 'high', 1),
(1, '09:30:00', 'スペースマウンテン', 'attraction', 45, 'high', 2),
(1, '10:30:00', '美女と野獣"魔法のものがたり"', 'attraction', 60, 'high', 3),
(1, '12:00:00', 'プラザレストラン', 'restaurant', 90, 'medium', 4),
(1, '14:00:00', 'クリスマスパレード', 'show', 45, 'high', 5),
(2, '10:00:00', 'ミートミッキー', 'attraction', 30, 'high', 1),
(2, '11:00:00', 'ミッキーのフィルハーマジック', 'attraction', 20, 'high', 2),
(2, '13:00:00', 'ミッキー型パンケーキランチ', 'restaurant', 60, 'medium', 3);

-- Insert sample follows
INSERT INTO follows (follower_id, following_id) VALUES
(1, 2), (1, 3), (2, 1), (2, 3), (3, 1), (4, 1), (4, 2);

-- Insert sample character follows
INSERT INTO character_follows (user_id, character_id) VALUES
(1, 1), (1, 2), (2, 1), (3, 9), (3, 10), (4, 7), (4, 8);

-- Insert sample likes
INSERT INTO likes (user_id, memory_id) VALUES
(2, 1), (3, 1), (4, 1), (1, 2), (3, 2), (1, 3), (2, 3), (1, 4), (2, 4);

-- Insert sample comments
INSERT INTO comments (user_id, memory_id, content) VALUES
(2, 1, '素敵なクリスマス体験ですね！私も今度行ってみたいです✨'),
(3, 1, 'イルミネーションの写真、とても綺麗です！'),
(1, 2, 'ミッキーとの写真、最高ですね！羨ましいです🐭'),
(4, 4, 'センター・オブ・ジ・アース、私も大好きです！'),
(2, 3, 'プリンセスドレス、とてもお似合いです👑');
