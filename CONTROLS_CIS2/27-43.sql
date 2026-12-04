-- CONTROL: 27-43; CAPITOL: 371; CAPITOL_VERS: 2015
-- Tab.1.1, daca rd.1130 col.6 <> 0 atunci rd.1140 col.6 <> 0 si invers
SELECT
    'Tab.1.1 Col.6: Rind.1130 = ' || T.R1130 ||
    ', Rind.1140 = ' || T.R1140 ||
    ' - ambele rinduri trebuie completate simultan' AS REZULTAT
FROM
(
    SELECT
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1130' THEN D.COL6 ELSE 0 END)) AS R1130,
        CIS2.NVAL(SUM(CASE WHEN D.RIND = '1140' THEN D.COL6 ELSE 0 END)) AS R1140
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
) T
WHERE (T.R1130 <> 0 AND T.R1140 = 0)
   OR (T.R1130 = 0 AND T.R1140 <> 0)
