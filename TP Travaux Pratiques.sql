-- Reponse TP PL/SQL

-- Partie 1 – Variables et blocs simples

-- Exercice 1 : Déclarer deux variables (nom, âge), leur affecter des valeurs et les afficher.
DECLARE
  v_nom VARCHAR2(20) := 'Dupont';
  v_age NUMBER := 30;
BEGIN
  DBMS_OUTPUT.PUT_LINE('Je m''appelle ' || v_nom || ' et j''ai ' || v_age || ' ans.');
END;
/

-- Exercice 2 : Calculer le salaire mensuel à partir du salaire annuel.
DECLARE
  v_salaire_annuel NUMBER := 48000;
  v_salaire_mensuel NUMBER;
BEGIN
  v_salaire_mensuel := v_salaire_annuel / 12;
  DBMS_OUTPUT.PUT_LINE('Salaire annuel : ' || v_salaire_annuel);
  DBMS_OUTPUT.PUT_LINE('Salaire mensuel : ' || v_salaire_mensuel);
END;
/

-- Exercice 3 : Calculer un prix TTC à partir d'un prix HT et d'un taux de TVA constant.
DECLARE
  c_taux_tva CONSTANT NUMBER := 0.2;
  v_prix_ht NUMBER := 150;
  v_prix_ttc NUMBER;
BEGIN
  v_prix_ttc := v_prix_ht * (1 + c_taux_tva);
  DBMS_OUTPUT.PUT_LINE('Prix TTC : ' || v_prix_ttc);
END;
/

-- Exercice 4 : Concaténer prénom et nom pour former un nom complet.
DECLARE
  v_prenom VARCHAR2(20) := 'Jean';
  v_nom VARCHAR2(20) := 'Martin';
  v_nom_complet VARCHAR2(50);
BEGIN
  v_nom_complet := v_prenom || ' ' || v_nom;
  DBMS_OUTPUT.PUT_LINE('Nom complet : ' || v_nom_complet);
END;
/

-- Exercice 5 : Afficher un message contenant des apostrophes.
DECLARE
  v_message VARCHAR2(50);
BEGIN
  v_message := 'C''est une phrase avec apostrophe.';
  DBMS_OUTPUT.PUT_LINE(v_message);
END;
/

-- Exercice 6 : Afficher la date du jour et celle de demain.
DECLARE
  v_today DATE := SYSDATE;
  v_tomorrow DATE;
BEGIN
  v_tomorrow := v_today + 1;
  DBMS_OUTPUT.PUT_LINE('Aujourd''hui : ' || TO_CHAR(v_today, 'DD/MM/YYYY'));
  DBMS_OUTPUT.PUT_LINE('Demain : ' || TO_CHAR(v_tomorrow, 'DD/MM/YYYY'));
END;
/

-- Exercice 7 : Calculer un montant avec intérêts.
DECLARE
  v_depot NUMBER := 1000;
  v_apres_un_an NUMBER;
BEGIN
  v_apres_un_an := v_depot * 1.035;
  DBMS_OUTPUT.PUT_LINE('Dépôt initial : ' || v_depot);
  DBMS_OUTPUT.PUT_LINE('Après un an : ' || v_apres_un_an);
END;
/

-- Exercice 8 : Comparer la longueur de CHAR vs VARCHAR2.
DECLARE
  v_code CHAR(5) := 'ABC';
  v_code2 VARCHAR2(5) := 'ABC';
BEGIN
  DBMS_OUTPUT.PUT_LINE('Longueur CHAR : ' || LENGTH(v_code));
  DBMS_OUTPUT.PUT_LINE('Longueur VARCHAR2 : ' || LENGTH(v_code2));
END;
/

-- Exercice 9 : Vérifier la majorité avec un IF.
DECLARE
  v_age NUMBER := 17;
  v_est_majeur BOOLEAN;
BEGIN
  v_est_majeur := v_age >= 18;
  IF v_est_majeur THEN
    DBMS_OUTPUT.PUT_LINE('Majeur');
  ELSE
    DBMS_OUTPUT.PUT_LINE('Mineur');
  END IF;
END;
/

-- Exercice 10 : Utiliser un bloc imbriqué avec variables locales.
DECLARE
  v_x NUMBER := 10;
BEGIN
  DECLARE
    v_y NUMBER := 20;
  BEGIN
    DBMS_OUTPUT.PUT_LINE('v_x (interne) : ' || v_x);
    DBMS_OUTPUT.PUT_LINE('v_y (interne) : ' || v_y);
  END;
  DBMS_OUTPUT.PUT_LINE('v_x (externe) : ' || v_x);
END;
/

-- Partie 2 – SQL dans PL/SQL : SELECT … INTO …

-- Exercice 11 : Récupérer le nom et prénom de l'employé 100.
DECLARE
  v_nom employees.last_name%TYPE;
  v_prenom employees.first_name%TYPE;
BEGIN
  SELECT first_name, last_name
  INTO v_prenom, v_nom
  FROM employees
  WHERE employee_id = 100;

  DBMS_OUTPUT.PUT_LINE('Employé 100 : ' || v_prenom || ' ' || v_nom);
END;
/

-- Exercice 12 : Récupérer le salaire d'un employé donné.
DECLARE
  v_id employees.employee_id%TYPE := 101;
  v_sal employees.salary%TYPE;
BEGIN
  SELECT salary
  INTO v_sal
  FROM employees
  WHERE employee_id = v_id;

  DBMS_OUTPUT.PUT_LINE('Salaire de l''employé ' || v_id || ' : ' || v_sal);
END;
/

-- Exercice 13 : Calculer l'ancienneté de l'employé 103.
DECLARE
  v_hire_date employees.hire_date%TYPE;
  v_anciennete NUMBER;
BEGIN
  SELECT hire_date
  INTO v_hire_date
  FROM employees
  WHERE employee_id = 103;

  v_anciennete := TRUNC((SYSDATE - v_hire_date) / 365);
  DBMS_OUTPUT.PUT_LINE('Ancienneté de l''employé 103 : ' || v_anciennete || ' années');
END;
/

-- Exercice 14 : Afficher le nom du département 60.
DECLARE
  v_dept_name departments.department_name%TYPE;
BEGIN
  SELECT department_name
  INTO v_dept_name
  FROM departments
  WHERE department_id = 60;

  DBMS_OUTPUT.PUT_LINE('Département 60 : ' || v_dept_name);
END;
/

-- Exercice 15 : Afficher l'intitulé du job 'IT_PROG'.
DECLARE
  v_job_title jobs.job_title%TYPE;
BEGIN
  SELECT job_title
  INTO v_job_title
  FROM jobs
  WHERE job_id = 'IT_PROG';

  DBMS_OUTPUT.PUT_LINE('Intitulé du job IT_PROG : ' || v_job_title);
END;
/

-- Exercice 16 : Récupérer salaire max et min en une seule requête.
DECLARE
  v_max_sal employees.salary%TYPE;
  v_min_sal employees.salary%TYPE;
BEGIN
  SELECT MAX(salary), MIN(salary)
  INTO v_max_sal, v_min_sal
  FROM employees;

  DBMS_OUTPUT.PUT_LINE('Salaire max : ' || v_max_sal);
  DBMS_OUTPUT.PUT_LINE('Salaire min : ' || v_min_sal);
END;
/

-- Exercice 17 : Compter le nombre d'employés.
DECLARE
  v_nb_emp NUMBER;
BEGIN
  SELECT COUNT(*)
  INTO v_nb_emp
  FROM employees;

  DBMS_OUTPUT.PUT_LINE('Nombre d''employés : ' || v_nb_emp);
END;
/

-- Exercice 18 : Joindre DEPARTMENTS et LOCATIONS pour afficher département et ville.
DECLARE
  v_dept_name departments.department_name%TYPE;
  v_city locations.city%TYPE;
BEGIN
  SELECT d.department_name, l.city
  INTO v_dept_name, v_city
  FROM departments d
  JOIN locations l ON d.location_id = l.location_id
  WHERE d.department_id = 50;

  DBMS_OUTPUT.PUT_LINE('Département : ' || v_dept_name || ', Ville : ' || v_city);
END;
/

-- Exercice 19 : Récupérer nom, prénom, salaire de l'employé 120.
DECLARE
  v_prenom employees.first_name%TYPE;
  v_nom employees.last_name%TYPE;
  v_sal employees.salary%TYPE;
BEGIN
  SELECT first_name, last_name, salary
  INTO v_prenom, v_nom, v_sal
  FROM employees
  WHERE employee_id = 120;

  DBMS_OUTPUT.PUT_LINE(v_prenom || ' ' || v_nom || ' gagne ' || v_sal || '€');
END;
/

-- Exercice 20 : Calculer le salaire moyen et afficher un message conditionnel.
DECLARE
  v_moy_sal NUMBER;
BEGIN
  SELECT AVG(salary)
  INTO v_moy_sal
  FROM employees;

  DBMS_OUTPUT.PUT_LINE('Salaire moyen : ' || v_moy_sal);

  IF v_moy_sal > 6000 THEN
    DBMS_OUTPUT.PUT_LINE('Salaire moyen supérieur à 6000');
  ELSE
    DBMS_OUTPUT.PUT_LINE('Salaire moyen inférieur ou égal à 6000');
  END IF;
END;
/

-- Partie 3 – DML en PL/SQL + curseur implicite

-- Exercice 21 : Insérer un nouvel employé.
BEGIN
  INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary)
  VALUES (999, 'Paul', 'Durand', 'pdurand', SYSDATE, 'IT_PROG', 3500);
END;
/

-- Exercice 22 : Afficher le nombre de lignes insérées avec SQL%ROWCOUNT.
BEGIN
  INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary)
  VALUES (999, 'Paul', 'Durand', 'pdurand', SYSDATE, 'IT_PROG', 3500);
  DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' ligne(s) insérée(s).');
END;
/

-- Exercice 23 : Augmenter les salaires des 'IT_PROG' de 10%.
BEGIN
  UPDATE employees
  SET salary = salary * 1.10
  WHERE job_id = 'IT_PROG';
  DBMS_OUTPUT.PUT_LINE('Nombre de salaires mis à jour : ' || SQL%ROWCOUNT);
END;
/

-- Exercice 24 : Supprimer les employés avec salaire < 3000 et afficher un message adapté.
BEGIN
  DELETE FROM employees
  WHERE salary < 3000;

  IF SQL%ROWCOUNT = 0 THEN
    DBMS_OUTPUT.PUT_LINE('Aucune ligne supprimée');
  ELSE
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' ligne(s) supprimée(s)');
  END IF;
END;
/

-- Exercice 25 : Insérer, mettre à jour, puis supprimer un département.
DECLARE
  v_dept_id NUMBER := 999;
BEGIN
  INSERT INTO departments (department_id, department_name)
  VALUES (v_dept_id, 'Test');
  DBMS_OUTPUT.PUT_LINE('INSERT : ' || SQL%ROWCOUNT);

  UPDATE departments
  SET department_name = 'Test Modifié'
  WHERE department_id = v_dept_id;
  DBMS_OUTPUT.PUT_LINE('UPDATE : ' || SQL%ROWCOUNT);

  DELETE FROM departments
  WHERE department_id = v_dept_id;
  DBMS_OUTPUT.PUT_LINE('DELETE : ' || SQL%ROWCOUNT);
END;
/

-- Exercice 26 : Augmenter les salaires du département 90 de 500.
BEGIN
  UPDATE employees
  SET salary = salary + 500
  WHERE department_id = 90;

  IF SQL%ROWCOUNT = 0 THEN
    DBMS_OUTPUT.PUT_LINE('Aucun salaire modifié');
  END IF;
END;
/

-- Exercice 27 : Insérer un employé et annuler avec ROLLBACK.
BEGIN
  INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary)
  VALUES (888, 'Luc', 'Martin', 'lmartin', SYSDATE, 'IT_PROG', 4000);

  DBMS_OUTPUT.PUT_LINE('Employé inséré (mais pas encore confirmé)');

  ROLLBACK;

  DBMS_OUTPUT.PUT_LINE('Insertion annulée');
END;
/

-- Exercice 28 : Supprimer l'employé 176 et utiliser SQL%FOUND/NOTFOUND.
BEGIN
  DELETE FROM employees
  WHERE employee_id = 176;

  IF SQL%FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Employé 176 supprimé.');
  END IF;

  IF SQL%NOTFOUND THEN
    DBMS_OUTPUT.PUT_LINE('Employé 176 inexistant.');
  END IF;
END;
/

-- Exercice 29 : Augmenter de 15% les salaires entre 4000 et 6000.
BEGIN
  UPDATE employees
  SET salary = salary * 1.15
  WHERE salary BETWEEN 4000 AND 6000;

  IF SQL%ROWCOUNT = 0 THEN
    DBMS_OUTPUT.PUT_LINE('Aucun salaire modifié');
  ELSE
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' ligne(s) mise(s) à jour');
  END IF;
END;
/

-- Exercice 30 : Mini script de gestion (INSERT → UPDATE → DELETE).
DECLARE
  v_emp_id NUMBER := 777;
BEGIN
  INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary)
  VALUES (v_emp_id, 'Claire', 'Leroy', 'cleroy', SYSDATE, 'IT_PROG', 5000);
  DBMS_OUTPUT.PUT_LINE('INSERT : ' || SQL%ROWCOUNT);

  UPDATE employees
  SET salary = salary + 1000
  WHERE employee_id = v_emp_id;
  DBMS_OUTPUT.PUT_LINE('UPDATE : ' || SQL%ROWCOUNT);

  DELETE FROM employees
  WHERE employee_id = v_emp_id;
  DBMS_OUTPUT.PUT_LINE('DELETE : ' || SQL%ROWCOUNT);
END;
/