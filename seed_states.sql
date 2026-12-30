-- Idempotent seed for all 28 Indian States and 8 Union Territories (36 total)
-- Safe to run multiple times without creating duplicate rows.

INSERT INTO `state` (`country_id`, `name`, `status`)
SELECT 101, v.name, 1
FROM (
  SELECT 'Andaman and Nicobar Islands' AS name
  UNION ALL SELECT 'Andhra Pradesh'
  UNION ALL SELECT 'Arunachal Pradesh'
  UNION ALL SELECT 'Assam'
  UNION ALL SELECT 'Bihar'
  UNION ALL SELECT 'Chandigarh'
  UNION ALL SELECT 'Chhattisgarh'
  UNION ALL SELECT 'Dadra and Nagar Haveli and Daman and Diu'
  UNION ALL SELECT 'Delhi'
  UNION ALL SELECT 'Goa'
  UNION ALL SELECT 'Gujarat'
  UNION ALL SELECT 'Haryana'
  UNION ALL SELECT 'Himachal Pradesh'
  UNION ALL SELECT 'Jammu and Kashmir'
  UNION ALL SELECT 'Jharkhand'
  UNION ALL SELECT 'Karnataka'
  UNION ALL SELECT 'Kerala'
  UNION ALL SELECT 'Ladakh'
  UNION ALL SELECT 'Lakshadweep'
  UNION ALL SELECT 'Madhya Pradesh'
  UNION ALL SELECT 'Maharashtra'
  UNION ALL SELECT 'Manipur'
  UNION ALL SELECT 'Meghalaya'
  UNION ALL SELECT 'Mizoram'
  UNION ALL SELECT 'Nagaland'
  UNION ALL SELECT 'Odisha'
  UNION ALL SELECT 'Puducherry'
  UNION ALL SELECT 'Punjab'
  UNION ALL SELECT 'Rajasthan'
  UNION ALL SELECT 'Sikkim'
  UNION ALL SELECT 'Tamil Nadu'
  UNION ALL SELECT 'Telangana'
  UNION ALL SELECT 'Tripura'
  UNION ALL SELECT 'Uttar Pradesh'
  UNION ALL SELECT 'Uttarakhand'
  UNION ALL SELECT 'West Bengal'
) AS v
WHERE NOT EXISTS (
  SELECT 1 FROM `state` s WHERE s.name = v.name
);
