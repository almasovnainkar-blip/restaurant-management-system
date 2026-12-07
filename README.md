# Мейрамхананы басқару жүйесі (Restaurant Management System — CASE 05)

SQL және деректер қорын басқару пәні бойынша қорытынды жоба. ДҚБЖ: PostgreSQL | Жоба тақырыбы: Restaurant Management System | Филиалдар саны: 4 | Қызметкерлер саны: 7 | Үстелдер саны: 8 | Клиенттер саны: 5 | Тапсырыстар саны: 5

## Жобаның мақсаты

Мейрамхананың күнделікті жұмысын басқару, тапсырыстарды тіркеу, сатылымды есептеу, қоймадағы өнімдерді бақылау және клиенттер туралы ақпаратты PostgreSQL деректер қоры арқылы талдау.

## Жоба құрылымы

```text
restaurant-management-system/
├── README.md
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_constraints.sql
│   └── 04_queries.sql
├── docs/
├── queries/
├── results/
└── presentation/
```

## Іске қосу реті (pgAdmin 4)

1. `restaurant_management` деректер қорын құру.
2. `01_create_tables.sql` файлын орындау.
3. `02_insert_data.sql` файлын орындау.
4. `03_constraints.sql` файлын орындау.
5. `04_queries.sql` файлын орындау.
6. Сұраныстар нәтижелерін тексеру.

## Деректер қорының құрылымы

Барлығы 17 кесте: branches – филиалдар, customers – клиенттер, tables – үстелдер, reservations – брондау, categories – санаттар, menu_items – мәзір, ingredients – ингредиенттер, recipes – рецептер, suppliers – жеткізушілер, inventory – қойма, stock_movements – өнім қозғалысы, employees – қызметкерлер, orders – тапсырыстар, order_items – тапсырыс құрамы, payments – төлемдер, deliveries – жеткізілімдер, customer_feedback – клиент пікірлері.

## Деректер көлемі

branches – 4 | customers – 5 | tables – 8 | reservations – 5 | categories – 5 | menu_items – 7 | ingredients – 7 | recipes – 7 | suppliers – 3 | inventory – 28 | stock_movements – 4 | employees – 7 | orders – 5 | order_items – 12 | payments – 4 | deliveries – 4 | customer_feedback – 4.

**Барлығы: 17 кесте.**

## Қолданылған SQL командалары

CREATE TABLE, INSERT INTO, ALTER TABLE, CHECK, CREATE INDEX, SELECT, JOIN, GROUP BY, HAVING, ORDER BY, SUBQUERY және VIEW.

## Жобаның нәтижесі

PostgreSQL жүйесінде мейрамхананы басқаруға арналған 17 кестеден тұратын деректер қоры құрылды. Кестелер өзара байланыстырылып, тест деректері енгізілді. Деректерді тексеру, сақтау және талдау үшін SQL сұраныстары, шектеулер мен индекстер қолданылды.
