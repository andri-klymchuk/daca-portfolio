How many duplicates are there? 
Our table has 15234 rows, and 5116 of them are duplicates.

Are there any empty values? 
1487 sales rows have no customer.

What are the 10 largest sales? 
The largest sale was 2170.40 euros and it is in the table 2 times.

| sale_id | customer_id | total_price |
| ------- | ----------- | ----------- |
| 2407    | 2073        | 2170.40     |
| 2407    | null        | 2170.40     |
| 3805    | 2889        | 2013.10     |
| 8271    | 4053        | 1881.65     |
| 1157    | 3247        | 1881.65     |
| 8495    | 3618        | 1876.70     |
| 8379    | 2712        | 1872.70     |
| 8379    | 2712        | 1872.70     |
| 1925    | 3470        | 1858.95     |
| 3441    | 2707        | 1858.95     |

How many sales are 0 euros or less? 
There are 305 rows and 302 invoices with 0 euros sales or less.
But it is not really true. 
Simple check shows that the sales amounts with negative profit correspond to the prices of the goods multiplied by the quantity. Accordingly, the value with a minus is likely false. Deeper verification is needed
