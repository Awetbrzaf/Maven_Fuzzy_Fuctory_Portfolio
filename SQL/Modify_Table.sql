\COPY order_item_refunds FROM 'C:\Maven_Fuzzy_Fuctory_Portfolio\Raw_Data\order_item_refunds.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\COPY order_items FROM 'C:\Maven_Fuzzy_Fuctory_Portfolio\Raw_Data\order_items.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\COPY orders FROM 'C:\Maven_Fuzzy_Fuctory_Portfolio\Raw_Data\orders.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\COPY products FROM 'C:\Maven_Fuzzy_Fuctory_Portfolio\Raw_Data\products.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\COPY website_pageviews FROM 'C:\Maven_Fuzzy_Fuctory_Portfolio\Raw_Data\website_pageviews.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\COPY website_sessions FROM 'C:\Maven_Fuzzy_Fuctory_Portfolio\Raw_Data\website_sessions.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');