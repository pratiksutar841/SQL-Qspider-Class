# 1. WAQTD DNAME OF JONES
SELECT DNAME
FROM DEPT
WHERE DEPTNO = (SELECT DEPTNO
				FROM EMP
				WHERE ENAME = 'JONES');
                
# 2. SMITH LOC
SELECT LOC
FROM DEPT
WHERE DEPTNO = (SELECT DEPTNO
				FROM EMP
				WHERE ENAME = 'SMITH');
                
                
# 3. LOC OF EMP WHOS NAME END WITH CHAR G
SELECT LOC
FROM DEPT
WHERE DEPTNO = (SELECT DEPTNO
				FROM EMP
				WHERE ENAME LIKE '%G');   
                
# 4 . DETAILS OF EMP WORKING IN ACCOUNTING
SELECT * 
FROM EMP
WHERE DEPTNO = (SELECT DEPTNO
				FROM DEPT
				WHERE DNAME = 'ACCOUNTING');
                
# 5. WAQTD ALL DETAILS OF EMP WHOSE SAL > 1500 AND WORK IN ACCOUNTING
SELECT * 
FROM EMP
WHERE SAL > 1500 AND DEPTNO = (SELECT DEPTNO
FROM DEPT
WHERE DNAME = 'ACCOUNTING');

# 6. WAQTD NUMBER OF EMPLOYEE WORKING AS A CLERK IN RESEARCH DEPT
SELECT COUNT(*)
FROM EMP
WHERE DEPTNO IN (SELECT DEPTNO
FROM DEPT
WHERE DNAME ='REARCH' AND JOB = 'CLERK');
								
                
# 7. WAQTD DETAILS OF THE EMP HIRED AFETR SMITH AND ACCOUNTING DEPT
SELECT *
FROM EMP
WHERE HIREDATE > (SELECT HIREDATE
					FROM EMP
					WHERE ENAME = 'SMITH') AND DEPTNO IN(SELECT DEPTNO
														FROM DEPT
														WHERE DNAME = 'ACCOUNTING');
	
# 8. WAQTD DEPARTMENT NAME OF THE EMPLOYEE WHOSE ANEM IS SMITH,KING,MILLER
SELECT DNAME
FROM DEPT
WHERE DEPTNO IN (SELECT DEPTNO
				FROM EMP
				WHERE ENAME IN ('SMITH','KING','MILLER'));
								
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                