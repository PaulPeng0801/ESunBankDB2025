USE PublicCompany
-- 單獨索引：公司名稱
CREATE NONCLUSTERED INDEX IDX_CompanyName
ON dbo.MonthlyRevenue(CompanyName);

-- 單獨索引：產業別
CREATE NONCLUSTERED INDEX IDX_Industry
ON dbo.MonthlyRevenue(Industry);

-- 複合索引：CompanyName + Industry
CREATE NONCLUSTERED INDEX IDX_CompanyName_Industry
ON dbo.MonthlyRevenue(CompanyName, Industry);

USE PublicCompany
-- 查詢某個資料表的索引
SELECT 
    name AS IndexName,
    type_desc AS IndexType,
    is_unique,
    is_primary_key
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.MonthlyRevenue');