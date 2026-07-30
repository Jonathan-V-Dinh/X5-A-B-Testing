DROP TABLE IF EXISTS purchases;
DROP TABLE IF EXISTS uplift_train;
DROP TABLE IF EXISTS clients;

CREATE TABLE clients (
    client_id          TEXT PRIMARY KEY,
    first_issue_date   TIMESTAMP,
    first_redeem_date  TIMESTAMP,       -- Can be Null, some clients never redeemed
    age                INTEGER,
    gender             CHAR(1)          -- 'M', 'F', or 'U'
);

CREATE TABLE uplift_train (
    client_id      TEXT PRIMARY KEY REFERENCES clients(client_id),
    treatment_flg  SMALLINT,
    target         SMALLINT
);

CREATE TABLE purchases (
    client_id                 TEXT REFERENCES clients(client_id),
    transaction_id            TEXT,
    transaction_datetime      TIMESTAMP,
    regular_points_received   NUMERIC,
    express_points_received   NUMERIC,
    regular_points_spent      NUMERIC,
    express_points_spent      NUMERIC,
    purchase_sum              NUMERIC,   -- whole-transaction total, repeated per line item
    store_id                  TEXT,
    product_id                TEXT,
    product_quantity          NUMERIC,
    trn_sum_from_iss          NUMERIC,
    trn_sum_from_red          NUMERIC  
);

CREATE INDEX idx_purchases_client_id ON purchases(client_id);
CREATE INDEX idx_purchases_txn_id ON purchases(transaction_id);