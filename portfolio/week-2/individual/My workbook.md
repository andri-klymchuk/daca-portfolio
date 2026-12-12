<p align="right">08.12.26, 09.12.26, 12.12.26
</p>

# My findings
### All duplicates are at the end of the sales table 
There are sales IDs in the right order (1 to 10118) from row 1 to row 10118. There are duplicates after that from row 10120 to row 15234. 

# Table of numbers

| Where | What you counted | My result |
|---|---|---|
|U0 step 4  |  rows in the sales table | 15234 | 
| U0 step 7	| customers, products | 3150, 362 | 
| U1 step 2	| rows, invoices, copies | 15234, 10118, 5116	| 
| U1 step 6	| copies with ROW_NUMBER | 5116 | 	
| U2 step 1	| customers, email missing	| 3150, 380	| 
| U2 step 6	| guest rows (customer_id is empty) | 1487	| 
| U3 step 3	| cities after making them consistent | 12	| 
| U3 step 8	| wrong dates	| 50 | 

# My numbers 
sales: 15234 rows, 10118 invoices, 5116 copies 
customers with an existed email: 2770 
54 spellings are really 12 cities. Tallinn has 1238 customers, which is 39.3% 
There are 50 wrong dates. The UrbanStyle sales data ends in February 2025. A later date is a data error, not a real sale. 
