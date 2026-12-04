CREATE TABLE campaigns (
    channel VARCHAR(50) PRIMARY KEY,
    marketing_spend DECIMAL(14,2) NOT NULL,
    visits INT NOT NULL,
    new_customers INT NOT NULL,
    attributed_revenue DECIMAL(14,2) NOT NULL
);

INSERT INTO campaigns VALUES
    ('Google Search', 300000, 30000, 1200, 1440000),
    ('Meta Ads', 250000, 50000, 1000, 1000000),
    ('Email Marketing', 100000, 20000, 800, 960000),
    ('Affiliate Marketing', 150000, 15000, 450, 540000),
    ('Display Ads', 200000, 40000, 400, 400000);

SET @margin = 0.40;

SELECT channel, marketing_spend, visits, new_customers, attributed_revenue,
    ROUND(100.0 * new_customers / NULLIF(visits, 0), 2) AS conversion_rate_pct,
    ROUND(marketing_spend / NULLIF(new_customers, 0), 2) AS cac,
    ROUND(attributed_revenue / NULLIF(marketing_spend, 0), 2) AS roas,
    ROUND(attributed_revenue * @margin - marketing_spend, 2) AS net_contribution,
    ROUND(100 * (attributed_revenue * @margin - marketing_spend) /
        NULLIF(marketing_spend, 0), 2) AS roi_pct
FROM campaigns
ORDER BY roi_pct DESC;

SELECT SUM(marketing_spend) AS spend,
    SUM(new_customers) AS customers,
    SUM(attributed_revenue) AS revenue,
    ROUND(100.0 * SUM(new_customers) / NULLIF(SUM(visits), 0), 2) AS conversion_rate_pct,
    ROUND(SUM(marketing_spend) / NULLIF(SUM(new_customers), 0), 2) AS cac,
    ROUND(100 * (SUM(attributed_revenue) * @margin - SUM(marketing_spend)) /
        NULLIF(SUM(marketing_spend), 0), 2) AS roi_pct
FROM campaigns;
