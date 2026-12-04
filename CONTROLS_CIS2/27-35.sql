-- CONTROL: 27-35; CAPITOL: 371; CAPITOL_VERS: 2015
-- Tab.1.1, daca rd.1110 col.9 <> 0 atunci rd.1120 col.9 <> 0 si invers
SELECT
    'Tab.1.1 Col.9: Rind.1110 = ' || T.R1110 ||
    ', Rind.1120 = ' || T.R1120 ||
    ' - ambele rinduri trebuie completate simultan' AS REZULTAT
FROM
(
    SELECT
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1110' THEN D.COL9 ELSE 0 END)) AS R1110,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1120' THEN D.COL9 ELSE 0 END)) AS R1120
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
        D.RIND IN ('1110', '1120')
    GROUP BY D.CUIIO, D.CUIIO_VERS
) T
WHERE (T.R1110 <> 0 AND T.R1120 = 0)
   OR (T.R1110 = 0 AND T.R1120 <> 0)
