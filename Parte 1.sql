---PARTE1
--PREGUNTA1
SELECT 
    s.nombre,
    s.sueldo AS sueldo_en_soltera,
    p.sueldo AS sueldo_en_papi,
    s.sueldo + p.sueldo AS sueldo_sumado
FROM reparto_soltera_otra_vez s
JOIN reparto_papi_ricky p ON s.nombre = p.nombre
ORDER BY s.nombre;

--PREGUNTA2
SELECT 
    s.nombre,
    s.sueldo
FROM reparto_soltera_otra_vez s
LEFT JOIN reparto_papi_ricky p ON s.nombre = p.nombre
WHERE p.nombre IS NULL
  AND s.sueldo > 90;

--PREGUNTA3
SELECT s.nombre, s.sueldo, 'soltera_otra_vez' AS teleserie
FROM reparto_soltera_otra_vez s
LEFT JOIN reparto_papi_ricky p ON s.nombre = p.nombre
WHERE p.nombre IS NULL
  AND s.sueldo < 85

UNION

SELECT p.nombre, p.sueldo, 'papi_ricky' AS teleserie
FROM reparto_papi_ricky p
LEFT JOIN reparto_soltera_otra_vez s ON p.nombre = s.nombre
WHERE s.nombre IS NULL
  AND p.sueldo < 85

ORDER BY nombre;