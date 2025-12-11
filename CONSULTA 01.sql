SELECT 
-- AVALIAÇÃO DO CANDIDATO
 FirstName             AS 'Nome',
 EnglishEducation      AS 'Escolaridade',
 EnglishOccupation     AS 'Ocupacao (EN)',
 SpanishOccupation     AS 'Ocupacao (ES)',
  SpanishEducation     AS 'Educacao (ES)',
 DateFirstPurchase     AS 'Data Dde contratação',
 MaritalStatus         AS  'STATUS' 

FROM DimCustomer
WHERE EnglishEducation  IN ('Bachelors', 'High School', 'Graduate Degree')
  AND EnglishOccupation IN ('Professional', 'Skilled Manual', 'Management')
  AND SpanishOccupation IN ('Administrativo', 'Profesional', 'Obrero especializado')
  AND DateFirstPurchase BETWEEN '2011-01-01' AND '2013-12-31'
  --AND  FirstName LIKE 'B%'  PROCURANDO NOME COM A LETRA "B"

  -- AVALIAÇÃO DO CANDIDATO

  -- VENDA DOS VENDEDORES
  SELECT 
EmployeeKey,
SUM (ExtendedAmount) AS VENDA,
CASE
WHEN SUM (ExtendedAmount) < 2000000                   THEN  'RUIM'
WHEN SUM (ExtendedAmount) BETWEEN  2000000 AND 500000 THEN 'MEDIO'

ELSE 'PROMOÇÃO' 
END AS 'VENDEDOR'


FROM FactResellerSales
GROUP BY EmployeeKey
ORDER BY EmployeeKey
 -- VENDA DOS VENDEDORES
 


 --- AGRUPAMENTO DE VENDAS 
 SELECT  
    EnglishProductSubcategoryName AS 'SUB CATEGORIA',

    CASE 
        -- Grupo BICICLETA
        WHEN EnglishProductSubcategoryName IN (
            'Mountain Bikes',
            'Road Bikes',
            'Touring Bikes',
            'Brakes',
            'Cranksets',
            'Derailleurs',
            'Forks',
            'Headsets',
            'Mountain Frames',
            'Road Frames',
            'Touring Frames',
            'Wheels',
            'Tires and Tubes',
            'Pedals'
        ) THEN 'BICICLETA'

        -- Grupo CASA
        WHEN EnglishProductSubcategoryName IN (
            'Bottom Brackets',
            'Chains'
        ) THEN 'Casa'

        -- Tudo que não estiver acima
        ELSE 'SEM CATEGORIA'
    END AS Categoria
FROM DimProductSubcategory
ORDER BY EnglishProductSubcategoryName

 --- AGRUPAMENTO DE VENDAS 

