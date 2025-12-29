# 1. 4TH MAX SAL
SELECT MAX(SAL)
FROM EMP
WHERE SAL < ( SELECT MAX(SAL)
			  FROM EMP
		      WHERE SAL < (SELECT MAX(SAL)
					       FROM EMP
					       WHERE SAL < ( SELECT MAX(SAL)
						                 FROM EMP)));

# 2. 4TH MIN SAL
SELECT MIN(SAL)
FROM EMP
WHERE SAL > ( SELECT MIN(SAL)
			  FROM EMP
		      WHERE SAL > (SELECT MIN(SAL)
					       FROM EMP
					       WHERE SAL > ( SELECT MIN(SAL)
						                 FROM EMP)));