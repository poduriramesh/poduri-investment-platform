CREATE TABLE accounts (
    id UUID PRIMARY KEY,
    account_name VARCHAR(100),
    account_type VARCHAR(50),
    institution VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE positions (
    id UUID PRIMARY KEY,
    account_id UUID,
    ticker VARCHAR(20),
    shares NUMERIC(18,4),
    cost_basis NUMERIC(18,2),
    market_value NUMERIC(18,2),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE tax_lots (
    id UUID PRIMARY KEY,
    account_id UUID,
    ticker VARCHAR(20),
    acquisition_date DATE,
    shares NUMERIC(18,4),
    cost_basis NUMERIC(18,2),
    market_value NUMERIC(18,2),
    unrealized_gain_loss NUMERIC(18,2)
);

CREATE TABLE transactions (
    id UUID PRIMARY KEY,
    account_id UUID,
    ticker VARCHAR(20),
    transaction_type VARCHAR(20),
    trade_date DATE,
    shares NUMERIC(18,4),
    price NUMERIC(18,2)
);

CREATE TABLE recommendations (
    id UUID PRIMARY KEY,
    ticker VARCHAR(20),
    recommendation_type VARCHAR(20),
    confidence NUMERIC(5,2),
    rationale TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE paper_trades (
    id UUID PRIMARY KEY,
    ticker VARCHAR(20),
    trade_type VARCHAR(20),
    shares NUMERIC(18,4),
    simulated_price NUMERIC(18,2),
    trade_date DATE
);

CREATE TABLE portfolio_snapshots (
    id UUID PRIMARY KEY,
    snapshot_date DATE,
    total_value NUMERIC(18,2),
    source VARCHAR(50)
);
