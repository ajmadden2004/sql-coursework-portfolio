use pubs;
#1. Generate a list of authors who live in the same state as the publisher 'Algodata Infosystems' is located.

SELECT au_lname, au_fname
FROM authors
WHERE state = (
    SELECT state
    FROM publishers
    WHERE pub_name = 'Algodata Infosystems'
);

#2. Which stores have a hyphen in their name?

SELECT stor_name
FROM stores
WHERE stor_name LIKE '%-%';

#3. Which book title(s) start and end with an 's'?

SELECT title
FROM titles
WHERE title like 's%s';

#4. How many books have been sold under each payterm?

SELECT payterms, COUNT(qty) AS books
FROM sales
GROUP BY payterms;