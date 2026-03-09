SELECT * FROM tbl_habitat;

SELECT species_name, species_order FROM tbl_species WHERE species_order=3;

SELECT nutrition_type, nutrition_cost FROM tbl_nutrition WHERE nutrition_cost <= 600.00;

SELECT s.species_name, s.species_nutrition
FROM tbl_species s
INNER JOIN tbl_nutrition n ON s.species_nutrition = n.nutrition_id
WHERE n.nutrition_id BETWEEN 2202 AND 2206;

SELECT 
    s.species_name AS [Species Name:],
    n.nutrition_type AS [Nutrition Type:]
FROM tbl_species s
INNER JOIN tbl_nutrition n ON s.species_nutrition = n.nutrition_id;

SELECT specialist_fname AS [First Name:], 
specialist_lname AS [Last Name:], 
specialist_contact AS [Contact:]
FROM tbl_species s 
INNER JOIN tbl_care c ON s.species_care = c.care_id
INNER JOIN tbl_specialist sp ON c.care_specialist = sp.specialist_id
WHERE species_name = 'penguin';