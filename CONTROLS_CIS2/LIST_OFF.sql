SELECT *

FROM
  CIS2.VW_DATA_ALL D                           


WHERE
  (D.PERIOADA=:PERIOADA          ) AND
  (D.FORM = :FORM               ) 
