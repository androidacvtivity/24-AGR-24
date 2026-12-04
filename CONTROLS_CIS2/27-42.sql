-- CONTROL: 27-42; CAPITOL: 371; CAPITOL_VERS: 2015
-- Tab.1.1, daca rd.1130 col.(1,3,4,5) <> 0 atunci rd.1140 pe aceleasi coloane <> 0 si invers
WITH T AS
(
    SELECT D.CUIIO, D.CUIIO_VERS,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1130' THEN D.COL1 ELSE 0 END)) AS R1130_C1,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1140' THEN D.COL1 ELSE 0 END)) AS R1140_C1,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1130' THEN D.COL3 ELSE 0 END)) AS R1130_C3,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1140' THEN D.COL3 ELSE 0 END)) AS R1140_C3,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1130' THEN D.COL4 ELSE 0 END)) AS R1130_C4,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1140' THEN D.COL4 ELSE 0 END)) AS R1140_C4,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1130' THEN D.COL5 ELSE 0 END)) AS R1130_C5,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1140' THEN D.COL5 ELSE 0 END)) AS R1140_C5
    FROM CIS2.VW_DATA_ALL_TEMP D
    WHERE
        (D.PERIOADA = :PERIOADA) AND
        (D.CUIIO = :CUIIO) AND
        (D.CUIIO_VERS = :CUIIO_VERS OR :CUIIO_VERS = -1) AND
        (D.FORM = :FORM) AND
        (D.FORM_VERS = :FORM_VERS) AND
        (D.CAPITOL = :CAPITOL OR :CAPITOL = -1) AND
        (D.CAPITOL_VERS = :CAPITOL_VERS OR :CAPITOL_VERS = -1) AND
        (:ID_MD = :ID_MD OR :ID_MD = -1) AND
        D.FORM = 27 AND
        D.CAPITOL = 371 AND
        D.CAPITOL_VERS = 2015 AND
        D.RIND IN ('1130', '1140')
    GROUP BY D.CUIIO, D.CUIIO_VERS
)
SELECT 'Tab.1.1 Col.1: Rind.1130 = ' || T.R1130_C1 ||
       ', Rind.1140 = ' || T.R1140_C1 ||
       ' - ambele rinduri trebuie completate simultan' AS REZULTAT
FROM T
WHERE (T.R1130_C1 <> 0 AND T.R1140_C1 = 0)
   OR (T.R1130_C1 = 0 AND T.R1140_C1 <> 0)
UNION ALL
SELECT 'Tab.1.1 Col.3: Rind.1130 = ' || T.R1130_C3 ||
       ', Rind.1140 = ' || T.R1140_C3 ||
       ' - ambele rinduri trebuie completate simultan' AS REZULTAT
FROM T
WHERE (T.R1130_C3 <> 0 AND T.R1140_C3 = 0)
   OR (T.R1130_C3 = 0 AND T.R1140_C3 <> 0)
UNION ALL
SELECT 'Tab.1.1 Col.4: Rind.1130 = ' || T.R1130_C4 ||
       ', Rind.1140 = ' || T.R1140_C4 ||
       ' - ambele rinduri trebuie completate simultan' AS REZULTAT
FROM T
WHERE (T.R1130_C4 <> 0 AND T.R1140_C4 = 0)
   OR (T.R1130_C4 = 0 AND T.R1140_C4 <> 0)
UNION ALL
SELECT 'Tab.1.1 Col.5: Rind.1130 = ' || T.R1130_C5 ||
       ', Rind.1140 = ' || T.R1140_C5 ||
       ' - ambele rinduri trebuie completate simultan' AS REZULTAT
FROM T
WHERE (T.R1130_C5 <> 0 AND T.R1140_C5 = 0)
   OR (T.R1130_C5 = 0 AND T.R1140_C5 <> 0)
