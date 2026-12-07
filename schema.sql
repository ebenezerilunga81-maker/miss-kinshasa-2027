CREATE TABLE IF NOT EXISTS candidates (
 id BIGSERIAL PRIMARY KEY,
 number INTEGER NOT NULL UNIQUE CHECK (number > 0),
 full_name VARCHAR(160) NOT NULL,
 biography TEXT NOT NULL DEFAULT '',
 photo_url TEXT,
 active BOOLEAN NOT NULL DEFAULT TRUE,
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
-- Votes et recettes ne seront ajoutés qu'à partir d'une transaction M-PESA
-- vérifiée côté serveur et protégée contre les notifications dupliquées.
CREATE TABLE IF NOT EXISTS payment_transactions (
 id BIGSERIAL PRIMARY KEY,
 candidate_id BIGINT NOT NULL REFERENCES candidates(id),
 provider VARCHAR(40) NOT NULL DEFAULT 'VODACOM_MPESA_RDC',
 provider_reference VARCHAR(160) UNIQUE NOT NULL,
 payer_phone VARCHAR(30) NOT NULL,
 amount_cdf BIGINT NOT NULL CHECK (amount_cdf > 0),
 vote_quantity INTEGER NOT NULL CHECK (vote_quantity > 0),
 status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING','CONFIRMED','FAILED','CANCELLED')),
 confirmed_at TIMESTAMPTZ,
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_transactions_candidate ON payment_transactions(candidate_id);
CREATE INDEX IF NOT EXISTS idx_transactions_status ON payment_transactions(status);
