## 1️⃣ What is PostgreSQL?

PostgreSQL হলো একটি শক্তিশালী **open-source relational database management system (RDBMS)**। এটি ডেটা সংরক্ষণ, পরিচালনা এবং বিশ্লেষণ করার জন্য ব্যবহৃত হয়। PostgreSQL SQL ভাষা ব্যবহার করে এবং বড় ও জটিল অ্যাপ্লিকেশনের জন্য নির্ভরযোগ্য ডেটাবেস সাপোর্ট প্রদান করে।

---

## 2️⃣ What is the purpose of a database schema in PostgreSQL?

PostgreSQL-এ **schema** হলো ডেটাবেসের ভিতরে একটি লজিক্যাল কাঠামো বা সংগঠন। এটি টেবিল, ভিউ, ফাংশন ইত্যাদি আলাদা করে সাজিয়ে রাখতে সাহায্য করে। এর ফলে একই ডেটাবেসে একাধিক ব্যবহারকারী বা অ্যাপ্লিকেশন আলাদা আলাদা ভাবে ডেটা পরিচালনা করতে পারে।

---

## 3️⃣ Explain the Primary Key and Foreign Key concepts in PostgreSQL

**Primary Key** হলো একটি টেবিলের এমন একটি কলাম যা প্রতিটি রেকর্ডকে ইউনিকভাবে শনাক্ত করে। এতে duplicate বা NULL মান থাকতে পারে না।

**Foreign Key** হলো একটি টেবিলের কলাম যা অন্য একটি টেবিলের Primary Key এর সাথে সম্পর্ক তৈরি করে। এর মাধ্যমে টেবিলগুলোর মধ্যে সম্পর্ক (relationship) বজায় থাকে এবং ডেটার consistency নিশ্চিত হয়।

---

## 4️⃣ What is the difference between the VARCHAR and CHAR data types?

**CHAR** একটি fixed-length data type। অর্থাৎ নির্দিষ্ট সংখ্যক অক্ষর সংরক্ষণ করে।

**VARCHAR** একটি variable-length data type। এটি প্রয়োজন অনুযায়ী অক্ষর সংরক্ষণ করে।

উদাহরণ:

* `CHAR(10)` সবসময় ১০টি অক্ষরের জায়গা নেবে
* `VARCHAR(10)` সর্বোচ্চ ১০টি অক্ষর সংরক্ষণ করতে পারে

---

## 5️⃣ Explain the purpose of the WHERE clause in a SELECT statement

`WHERE` clause ব্যবহার করা হয় নির্দিষ্ট শর্ত অনুযায়ী ডেটা ফিল্টার করার জন্য। এটি শুধুমাত্র সেই রেকর্ডগুলো দেখায় যেগুলো নির্দিষ্ট শর্ত পূরণ করে।

### Example

```sql
SELECT * FROM books
WHERE price > 30;
```

---

## 6️⃣ What are the LIMIT and OFFSET clauses used for?

`LIMIT` ব্যবহার করা হয় কতটি রেকর্ড দেখানো হবে তা নির্ধারণ করতে।

`OFFSET` ব্যবহার করা হয় শুরুতে কতটি রেকর্ড বাদ দিয়ে পরবর্তী রেকর্ড থেকে দেখানো হবে তা নির্ধারণ করতে।

এগুলো সাধারণত **pagination** এর জন্য ব্যবহার করা হয়।

### Example

```sql
SELECT * FROM books
LIMIT 5 OFFSET 10;
```

---

## 7️⃣ How can you modify data using UPDATE statements?

`UPDATE` স্টেটমেন্ট ব্যবহার করে টেবিলের বিদ্যমান ডেটা পরিবর্তন করা যায়।

### Example

```sql
UPDATE books
SET price = 40
WHERE id = 1;
```

এটি `books` টেবিলের নির্দিষ্ট রেকর্ডের price আপডেট করবে।

---

## 8️⃣ What is the significance of the JOIN operation, and how does it work in PostgreSQL?

`JOIN` ব্যবহার করা হয় একাধিক টেবিল থেকে সম্পর্কযুক্ত ডেটা একসাথে বের করার জন্য। এটি সাধারণত **Foreign Key এবং Primary Key** এর মাধ্যমে টেবিলগুলোকে সংযুক্ত করে।

### Example

```sql
SELECT customers.name, orders.quantity
FROM orders
JOIN customers ON orders.customer_id = customers.id;
```

---

## 9️⃣ Explain the GROUP BY clause and its role in aggregation operations

`GROUP BY` clause ব্যবহার করা হয় ডেটাকে নির্দিষ্ট কলামের ভিত্তিতে গ্রুপ করার জন্য। এটি সাধারণত aggregate functions যেমন `COUNT`, `SUM`, `AVG` ইত্যাদির সাথে ব্যবহার করা হয়।

### Example

```sql
SELECT customer_id, COUNT(*)
FROM orders
GROUP BY customer_id;
```

---

## 🔟 How can you calculate aggregate functions like COUNT(), SUM(), and AVG() in PostgreSQL?

PostgreSQL-এ **aggregate functions** ব্যবহার করে ডেটার উপর বিভিন্ন ধরনের হিসাব করা যায়।

* `COUNT()` → মোট রেকর্ডের সংখ্যা বের করে
* `SUM()` → মোট যোগফল বের করে
* `AVG()` → গড় মান বের করে

### Example

```sql
SELECT COUNT(*) FROM orders;
SELECT SUM(price) FROM books;
SELECT AVG(price) FROM books;
```

---
