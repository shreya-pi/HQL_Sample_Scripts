-- File: generate_contact_list.hql
-- Purpose: Create an enriched contact list for a marketing campaign.

USE default; -- Or your database name

-- Query: Generate a contact list for customers with a '.com' email address.
-- Add a 'priority' field based on whether their website uses HTTPS.
SELECT '--- Generated Contact List for ".com" Domain Customers ---';
SELECT
    customer_id,
    concat(first_name, ' ', last_name) AS full_name,
    company,
    email,
    phone_1,
    -- Use a CASE statement to create a new "contact_priority" column.
    CASE
        WHEN lower(website) LIKE 'https://%' THEN 'High (Secure Site)'
        WHEN lower(website) LIKE 'http://%' THEN 'Normal (Standard Site)'
        ELSE 'Unknown'
    END AS contact_priority
FROM
    cust
WHERE
    -- Find all customers with a .com email address.
    lower(email) LIKE '%.com'
    AND load_date = '2025-06-02'
ORDER BY
    contact_priority, full_name;