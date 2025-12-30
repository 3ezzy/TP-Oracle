-- Reponse TP6

-- ----------------------------------------------------
-- PARTIE 1 – Création et manipulation de tables
-- ----------------------------------------------------

-- Exercice 1 : Création d'une table DEPT
-- Objectif : Créer et peupler la table des départements

-- 1. Création de la table DEPT
CREATE TABLE DEPT (
    DEPTNO NUMBER(2),
    DNAME VARCHAR2(14),
    LOC VARCHAR2(13)
);

-- 2. Vérification de la structure
DESC DEPT;

-- 3. Insertion des données
INSERT INTO DEPT VALUES (10, 'ACCOUNTING', 'NEW YORK');
INSERT INTO DEPT VALUES (20, 'RESEARCH', 'DALLAS');
INSERT INTO DEPT VALUES (30, 'SALES', 'CHICAGO');
INSERT INTO DEPT VALUES (40, 'OPERATIONS', 'BOSTON');

-- 4. Vérification des données
SELECT * FROM DEPT;

-- Exercice 2 : Création de la table EMP
-- Objectif : Créer et modifier la structure de la table des employés

-- 1. Création de la table EMP
CREATE TABLE EMP (
    EMPNO NUMBER(4),
    ENAME VARCHAR2(15),
    JOB VARCHAR2(10),
    MGR NUMBER(4),
    HIREDATE DATE,
    SAL NUMBER(7,2),
    COMM NUMBER(7,2),
    DEPTNO NUMBER(2)
);

-- 2. Ajout de la colonne EMAIL
ALTER TABLE EMP ADD EMAIL VARCHAR2(30);

-- 3. Modification de la taille de ENAME
ALTER TABLE EMP MODIFY ENAME VARCHAR2(25);

-- 4. Suppression de la colonne COMM
ALTER TABLE EMP DROP COLUMN COMM;

-- 5. Ajout de la colonne GRADE avec valeur par défaut
ALTER TABLE EMP ADD GRADE NUMBER(1) DEFAULT 1;

-- 6. Vérification de la structure finale
DESC EMP;

-- Exercice 3 : Création d'une table EMP_BIS
-- Objectif : Créer une table dérivée d'une sélection
CREATE TABLE EMP_BIS AS
SELECT EMPNO, ENAME, SAL, DEPTNO FROM EMP;

-- Vérification du contenu
SELECT * FROM EMP_BIS;

-- ----------------------------------------------------
-- PARTIE 2 – Contraintes d'intégrité
-- ----------------------------------------------------

-- Exercice 4 : Ajout des contraintes
-- Objectif : Appliquer les règles d'intégrité référentielle

-- 1. Clé primaire sur EMP (EMPNO)
ALTER TABLE EMP ADD CONSTRAINT PK_EMP PRIMARY KEY (EMPNO);

-- 2. Clé primaire sur DEPT (DEPTNO)
ALTER TABLE DEPT ADD CONSTRAINT PK_DEPT PRIMARY KEY (DEPTNO);

-- 3. Clé étrangère entre EMP et DEPT
ALTER TABLE EMP ADD CONSTRAINT FK_EMP_DEPT 
FOREIGN KEY (DEPTNO) REFERENCES DEPT(DEPTNO);

-- 4. Contrainte UNIQUE sur EMAIL
ALTER TABLE EMP ADD CONSTRAINT UNIQUE_EMAIL UNIQUE (EMAIL);

-- 5. Contrainte CHECK pour salaire positif
ALTER TABLE EMP ADD CONSTRAINT CHECK_SAL CHECK (SAL > 0);

-- 6. Contrainte NOT NULL sur ENAME
ALTER TABLE EMP MODIFY ENAME NOT NULL;

-- Exercice 5 : Validation et test des contraintes
-- Objectif : Tester le respect des contraintes

-- 1. Tests d'insertion (à exécuter séparément pour voir les erreurs)

 INSERT INTO EMP (EMPNO, ENAME) VALUES (1, NULL);


INSERT INTO EMP (EMPNO, ENAME, EMAIL) VALUES (2, 'DUPONT', 'test@test.com');
INSERT INTO EMP (EMPNO, ENAME, EMAIL) VALUES (3, 'DURAND', 'test@test.com');


INSERT INTO EMP (EMPNO, ENAME, SAL) VALUES (4, 'MARTIN', -500);


INSERT INTO EMP (EMPNO, ENAME, DEPTNO) VALUES (5, 'LEMAIRE', 99);

-- 2. Consultation des contraintes définies
SELECT CONSTRAINT_NAME, CONSTRAINT_TYPE, SEARCH_CONDITION, STATUS
FROM USER_CONSTRAINTS 
WHERE TABLE_NAME = 'EMP'
ORDER BY CONSTRAINT_TYPE, CONSTRAINT_NAME;

-- Exercice 6 : Suppression et gestion des contraintes
-- Objectif : Gérer les contraintes avec options avancées

-- 1. Suppression de la contrainte de clé étrangère
ALTER TABLE EMP DROP CONSTRAINT FK_EMP_DEPT;

-- 2. Recréation avec ON DELETE CASCADE (suppression en cascade)
ALTER TABLE EMP ADD CONSTRAINT FK_EMP_DEPT 
FOREIGN KEY (DEPTNO) REFERENCES DEPT(DEPTNO)
ON DELETE CASCADE;

-- 3. Suppression de la clé primaire avec CASCADE (supprime aussi les FK dépendantes)
ALTER TABLE DEPT DROP PRIMARY KEY CASCADE;

-- 4. Désactivation et réactivation de la contrainte CHECK sur SAL
ALTER TABLE EMP DISABLE CONSTRAINT CHECK_SAL;

-- Vérification du statut
SELECT CONSTRAINT_NAME, STATUS 
FROM USER_CONSTRAINTS 
WHERE CONSTRAINT_NAME = 'CHECK_SAL';

-- Réactivation
ALTER TABLE EMP ENABLE CONSTRAINT CHECK_SAL;

-- ----------------------------------------------------
-- PARTIE 3 – Les vues
-- ----------------------------------------------------

-- Exercice 7 : Vue simple EMP_VU
-- Objectif : Créer une vue simplifiée sur la table EMP

CREATE OR REPLACE VIEW EMP_VU AS
SELECT EMPNO, ENAME, JOB, SAL, DEPTNO FROM EMP;

-- Affichage des données via la vue
SELECT * FROM EMP_VU;

-- Consultation de la définition de la vue
SELECT VIEW_NAME, TEXT 
FROM USER_VIEWS 
WHERE VIEW_NAME = 'EMP_VU';

-- Exercice 8 : Vue avec contrainte EMP_RECHERCHE
-- Objectif : Créer une vue restreinte avec vérification d'intégrité

CREATE OR REPLACE VIEW EMP_RECHERCHE AS
SELECT EMPNO, ENAME, JOB, SAL, DEPTNO FROM EMP
WHERE DEPTNO = 20
WITH CHECK OPTION CONSTRAINT emp_rech_ck;

-- Test de modification via la vue (doit échouer car DEPTNO ≠ 20)
-- Note: Remplacer 123 par un EMPNO valide du département 20
UPDATE EMP_RECHERCHE SET DEPTNO = 20 WHERE EMPNO = 20;

-- Exercice 9 : Vue complexe DEPT_SALARY_VU
-- Objectif : Créer une vue agrégée avec jointure

CREATE OR REPLACE VIEW DEPT_SALARY_VU AS
SELECT 
    D.DNAME AS NOM_DEPARTEMENT,
    MIN(E.SAL) AS SALAIRE_MIN,
    MAX(E.SAL) AS SALAIRE_MAX,
    ROUND(AVG(E.SAL), 2) AS SALAIRE_MOYEN,
    COUNT(E.EMPNO) AS NOMBRE_EMPLOYES
FROM EMP E
JOIN DEPT D ON E.DEPTNO = D.DEPTNO
GROUP BY D.DNAME;

-- Affichage des statistiques par département
SELECT * FROM DEPT_SALARY_VU ORDER BY NOM_DEPARTEMENT;

-- ----------------------------------------------------
-- PARTIE 4 – Synthèse
-- ----------------------------------------------------

-- Exercice 10 : Manipulations globales
-- Objectif : Synthèse des opérations sur les objets de base de données

-- 1. Création d'une table de test
CREATE TABLE EMP_TEST AS SELECT * FROM EMP;

-- Vérification de la création
SELECT COUNT(*) AS NB_LIGNES_EMP_TEST FROM EMP_TEST;

-- 2. Ajout d'un commentaire sur la table
COMMENT ON TABLE EMP_TEST IS 'Table de test pour les exercices sur les employés';

-- Consultation des commentaires
SELECT TABLE_NAME, COMMENTS 
FROM USER_TAB_COMMENTS 
WHERE TABLE_NAME = 'EMP_TEST';

-- 3. Vidage de la table (suppression de toutes les lignes)
TRUNCATE TABLE EMP_TEST;

-- Vérification après TRUNCATE
SELECT COUNT(*) AS NB_LIGNES_APRES_TRUNCATE FROM EMP_TEST;

-- 4. Suppression de la table
DROP TABLE EMP_TEST;

-- Vérification que la table n'existe plus
SELECT TABLE_NAME FROM USER_TABLES WHERE TABLE_NAME = 'EMP_TEST';

-- 5. Création d'une vue TOP3_SALAIRES
CREATE OR REPLACE VIEW TOP3_SALAIRES AS
SELECT 
    ROWNUM AS RANG,
    ENAME AS NOM,
    SAL AS SALAIRE
FROM (
    SELECT ENAME, SAL 
    FROM EMP 
    WHERE SAL IS NOT NULL
    ORDER BY SAL DESC
)
WHERE ROWNUM <= 3;

-- Affichage du top 3 des salaires
SELECT * FROM TOP3_SALAIRES;

