CREATE TABLE IF NOT EXISTS voters (
  voter_id TEXT PRIMARY KEY, name TEXT NOT NULL, email TEXT NOT NULL,
  phone TEXT NOT NULL, dob TEXT NOT NULL CHECK (dob ~ '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'), has_voted BOOLEAN NOT NULL DEFAULT FALSE
);

-- Convert an existing DATE column to the required DD/MM/YYYY text format.
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema = 'public' AND table_name = 'voters'
      AND column_name = 'dob' AND data_type = 'date'
  ) THEN
    ALTER TABLE voters ALTER COLUMN dob TYPE TEXT
      USING TO_CHAR(dob, 'DD/MM/YYYY');
  END IF;
END $$;
CREATE TABLE IF NOT EXISTS parties (
  id INTEGER PRIMARY KEY, name TEXT NOT NULL, display_name TEXT NOT NULL,
  image_url TEXT NOT NULL, color TEXT NOT NULL DEFAULT '#4f46e5', votes INTEGER NOT NULL DEFAULT 0
);
CREATE TABLE IF NOT EXISTS otp_codes (
  voter_id TEXT PRIMARY KEY REFERENCES voters(voter_id), code_hash TEXT NOT NULL,
  expires_at TIMESTAMPTZ NOT NULL, used BOOLEAN NOT NULL DEFAULT FALSE
);

INSERT INTO voters (voter_id, name, email, phone, dob) VALUES
('VOTER-001','Alice Johnson','alice.johnson@example.com','+1-555-0101','12/04/1990'),
('VOTER-002','Bob Smith','bob.smith@example.com','+1-555-0102','23/09/1985'),
('VOTER-003','Carol Williams','carol.williams@example.com','+1-555-0103','05/12/1992'),
('VOTER-004','David Brown','david.brown@example.com','+1-555-0104','18/07/1988'),
('VOTER-005','Eve Garcia','eve.garcia@example.com','+1-555-0105','30/01/1995')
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

