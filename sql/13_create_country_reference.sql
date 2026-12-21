USE GoogleRemovals;
GO
-- Reference table: U.S. and peer countries (G20 members rated Free, Freedom House 2026)
-- Population and internet use: World Bank, 2024 (checked December 17, 2026)
--   IT.NET.USER.ZS (Individuals using the Internet, % of population; source: ITU)
--   SP.POP.TOTL (Population, total)
-- Legal regime: data protection law and AI law status (checked December 18, 2026)
--   AI law source: IAPP Global AI Law and Policy Tracker
--   Note: Italy also has a national AI law (Law No. 132/2025, in force October 10, 2025);
--   its label matches Germany and France so the three EU countries group together.

DROP TABLE IF EXISTS dbo.country_reference;
GO

CREATE TABLE dbo.country_reference (
    country_code         nvarchar(10)  NOT NULL PRIMARY KEY,
    country_name         nvarchar(100) NOT NULL,
    is_peer              bit           NOT NULL,
    population           bigint        NOT NULL,
    internet_users_pct   decimal(5,2)  NOT NULL,
    data_year            int           NOT NULL,
    has_national_dp_law  bit           NOT NULL,
    dp_law_name          nvarchar(150) NOT NULL,
    ai_law_status        nvarchar(100) NOT NULL
);
GO

INSERT INTO dbo.country_reference
    (country_code, country_name, is_peer, population, internet_users_pct, data_year,
     has_national_dp_law, dp_law_name, ai_law_status)
VALUES
    ('US', 'United States',  0, 340003797, 94.69, 2024, 0, 'None at federal level',                     'No comprehensive AI law'),
    ('GB', 'United Kingdom', 1,  69281000, 95.47, 2024, 1, 'UK GDPR / Data Protection Act 2018',        'No comprehensive AI law'),
    ('DE', 'Germany',        1,  83516593, 93.50, 2024, 1, 'EU GDPR',                                   'Comprehensive law, phased in (EU AI Act)'),
    ('FR', 'France',         1,  68775952, 88.65, 2024, 1, 'EU GDPR',                                   'Comprehensive law, phased in (EU AI Act)'),
    ('IT', 'Italy',          1,  58957347, 89.22, 2024, 1, 'EU GDPR',                                   'Comprehensive law, phased in (EU AI Act)'),
    ('CA', 'Canada',         1,  41262329, 94.35, 2024, 1, 'PIPEDA',                                    'No comprehensive AI law'),
    ('JP', 'Japan',          1, 123975371, 85.54, 2024, 1, 'APPI',                                      'Light-touch promotion law (2025)'),
    ('KR', 'South Korea',    1,  51751065, 97.90, 2024, 1, 'PIPA',                                      'Comprehensive law in force (2026)'),
    ('AU', 'Australia',      1,  27194286, 96.13, 2024, 1, 'Privacy Act 1988',                          'No comprehensive AI law'),
    ('BR', 'Brazil',         1, 211998573, 84.46, 2024, 1, 'LGPD',                                      'Bill pending'),
    ('AR', 'Argentina',      1,  45696159, 89.67, 2024, 1, 'Personal Data Protection Law (Law 25,326)', 'Bill pending'),
    ('ZA', 'South Africa',   1,  64007187, 78.36, 2024, 1, 'POPIA',                                     'No comprehensive AI law');
GO

-- Check: expect 12 rows; US is the only row with has_national_dp_law = 0
SELECT country_code, has_national_dp_law, dp_law_name, ai_law_status
FROM dbo.country_reference
ORDER BY country_code;