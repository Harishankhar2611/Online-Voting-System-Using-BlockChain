CREATE TABLE IF NOT EXISTS voters (
  voter_id TEXT PRIMARY KEY, name TEXT NOT NULL, email TEXT NOT NULL,
  phone TEXT NOT NULL, dob DATE NOT NULL, has_voted BOOLEAN NOT NULL DEFAULT FALSE
);
CREATE TABLE IF NOT EXISTS parties (
  id INTEGER PRIMARY KEY, name TEXT NOT NULL, display_name TEXT NOT NULL,
  image_url TEXT NOT NULL, color TEXT NOT NULL DEFAULT '#4f46e5', votes INTEGER NOT NULL DEFAULT 0
);
CREATE TABLE IF NOT EXISTS elections (
  id UUID PRIMARY KEY, starts_at TIMESTAMPTZ NOT NULL, ends_at TIMESTAMPTZ NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(), CHECK (ends_at > starts_at)
);
CREATE TABLE IF NOT EXISTS otp_codes (
  voter_id TEXT PRIMARY KEY REFERENCES voters(voter_id), code_hash TEXT NOT NULL,
  expires_at TIMESTAMPTZ NOT NULL, used BOOLEAN NOT NULL DEFAULT FALSE
);
CREATE TABLE IF NOT EXISTS votes (
  id UUID PRIMARY KEY, voter_id TEXT UNIQUE NOT NULL REFERENCES voters(voter_id),
  party_id INTEGER NOT NULL REFERENCES parties(id), created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS blocks (
  block_index INTEGER PRIMARY KEY, vote_id UUID, voter_id TEXT, party_id INTEGER,
  prev_hash TEXT NOT NULL, hash TEXT NOT NULL, timestamp TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO voters (voter_id, name, email, phone, dob) VALUES
('VOTER-001','Alice Johnson','alice.johnson@example.com','+1-555-0101','1990-04-12'),
('VOTER-002','Bob Smith','bob.smith@example.com','+1-555-0102','1985-09-23'),
('VOTER-003','Carol Williams','carol.williams@example.com','+1-555-0103','1992-12-05'),
('VOTER-004','David Brown','david.brown@example.com','+1-555-0104','1988-07-18'),
('VOTER-005','Eve Garcia','eve.garcia@example.com','+1-555-0105','1995-01-30')
ON CONFLICT (voter_id) DO NOTHING;

INSERT INTO parties (id, name, display_name, image_url) VALUES
(1,'A','Progress Alliance','https://images.pexels.com/photos/4208443/pexels-photo-4208443.jpeg?auto=compress&cs=tinysrgb&w=640'),
(2,'B','Unity Front','https://images.pexels.com/photos/10022926/pexels-photo-10022926.jpeg?auto=compress&cs=tinysrgb&w=640'),
(3,'C','Green Horizon','https://images.pexels.com/photos/9656151/pexels-photo-9656151.jpeg?auto=compress&cs=tinysrgb&w=640'),
(4,'D','Civic Renewal','https://images.pexels.com/photos/9656150/pexels-photo-9656150.jpeg?auto=compress&cs=tinysrgb&w=640'),
(5,'E','Future Movement','https://images.pexels.com/photos/9656153/pexels-photo-9656153.jpeg?auto=compress&cs=tinysrgb&w=640'),
(6,'F','Heritage Party','https://images.pexels.com/photos/13084563/pexels-photo-13084563.jpeg?auto=compress&cs=tinysrgb&w=640'),
(7,'G','Liberty Coalition','https://images.pexels.com/photos/12699769/pexels-photo-12699769.jpeg?auto=compress&cs=tinysrgb&w=640'),
(8,'H','Prosperity Group','https://images.pexels.com/photos/19894426/pexels-photo-19894426.jpeg?auto=compress&cs=tinysrgb&w=640'),
(9,'I','Reform Bloc','https://images.pexels.com/photos/11621849/pexels-photo-11621849.jpeg?auto=compress&cs=tinysrgb&w=640'),
(10,'J','Solidarity Union','https://images.pexels.com/photos/35366854/pexels-photo-35366854.jpeg?auto=compress&cs=tinysrgb&w=640')
ON CONFLICT (id) DO NOTHING;

INSERT INTO blocks (block_index, prev_hash, hash) VALUES
(0, '0', '0000000000000000000000000000000000000000000000000000000000000000')
ON CONFLICT (block_index) DO NOTHING;
