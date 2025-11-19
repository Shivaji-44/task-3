SELECT * FROM products.`marketing_campaign (1)`;
select 
    id,
    income,
    budget
from 
  markwting_compains
where
    status='active'
order by 
   Year_Birth desc;
select 
channel;

count(id)as  
number of campaigns
GROUP BY 
          channel
HAVING
   COUNT(campaign_id)>5
   ORDER BY 
      number of income DESC;
      SELECT 
    c.campaign_name, 
    SUM(t.transaction_amount) AS TotalRevenue 
FROM 
    Campaigns c 
INNER JOIN 
    Transactions t ON c.campaign_id = t.campaign_id 
GROUP BY 
    c.campaign_name 
ORDER BY 
    TotalRevenue DESC;
SELECT 
    c.campaign_name, 
    cm.impressions, 
    cm.clicks 
FROM 
    Campaigns c 
LEFT JOIN 
    Campaign_Metrics cm ON c.campaign_id = cm.campaign_id 
ORDER BY 
    c.campaign_name;
 SELECT 
    campaign_name, 
    budget 
FROM 
    Campaigns 
WHERE 
    budget > (
        -- Subquery to find the average budget
        SELECT 
            AVG(budget) 
        FROM 
            Campaigns
    );

SELECT DISTINCT
    customer_id,
    customer_name
FROM
    Customers
WHERE
    campaign_id = (
        -- Subquery to find the campaign_id with the MAX conversions
        SELECT
            campaign_id
        FROM
            Campaign_Metrics
        ORDER BY
            conversions DESC
LIMIT 1 );
SELECT 
    c.channel, 
    AVG(cm.cost / cm.clicks) AS AverageCPC, 
    SUM(cm.cost) AS TotalSpend 
FROM 
    Campaigns c 
JOIN 
    Campaign_Metrics cm ON c.campaign_id = cm.campaign_id 
GROUP BY 
    c.channel 
ORDER BY 
    TotalSpend DESC;
SELECT 
    SUM(conversions) AS TotalConversions, 
    MAX(clicks / impressions) AS MaxCTR 
FROM 
    Campaign_Metrics 
WHERE 
    impressions > 0; -- Avoid division by zero
    CREATE VIEW Campaign_ROI_Summary AS 
SELECT 
    c.campaign_id, 
    c.campaign_name, 
    c.budget, 
    SUM(t.transaction_amount) AS TotalRevenue, 
    cm.cost AS ActualCost,
    -- Formula: (Revenue - Cost) / Cost
    (SUM(t.transaction_amount) - cm.cost) / cm.cost AS ROI 
FROM 
    Campaigns c 
JOIN 
    Campaign_Metrics cm ON c.campaign_id = cm.campaign_id 
JOIN 
    Transactions t ON c.campaign_id = t.campaign_id 
GROUP BY 
    c.campaign_id, c.campaign_name, c.budget, cm.cost;

-- Example usage:
-- SELECT campaign_name, ROI FROM Campaign_ROI_Summary ORDER BY ROI DESC;
CREATE INDEX idx_transactions_campaign_id ON Transactions (campaign_id);
CREATE INDEX idx_campaigns_channel_status ON Campaigns (channel, status);
   
   