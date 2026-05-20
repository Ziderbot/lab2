CREATE TABLE books (
    inventory_number SERIAL PRIMARY KEY,
    author VARCHAR(100) NOT NULL,
    title VARCHAR(150) NOT NULL,

    section VARCHAR(20) NOT NULL
    CHECK (section IN ('технічна', 'художня', 'економічна')),

    publish_year INT CHECK (publish_year > 1900),

    pages INT CHECK (pages > 0),

    price NUMERIC(10,2) CHECK (price > 0),

    type VARCHAR(30) NOT NULL
    CHECK (type IN ('посібник', 'книга', 'періодичне видання')),

    copies INT DEFAULT 1 CHECK (copies >= 0),

    max_days INT DEFAULT 14 CHECK (max_days > 0)
);

CREATE TABLE readers (
    ticket_number SERIAL PRIMARY KEY,

    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,

    phone VARCHAR(20)
    CHECK (phone ~ '^\+380[0-9]{9}$'),

    address VARCHAR(150),

    course INT
    CHECK (course BETWEEN 1 AND 4),

    student_group VARCHAR(20)
);

CREATE TABLE book_loans (
    loan_id SERIAL PRIMARY KEY,

    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,

    ticket_number INT REFERENCES readers(ticket_number)
    ON DELETE CASCADE,

    inventory_number INT REFERENCES books(inventory_number)
    ON DELETE CASCADE
);

INSERT INTO books
(author, title, section, publish_year, pages, price, type, copies, max_days)
VALUES
('Іван Франко', 'Основи програмування', 'технічна', 2010, 350, 450.50, 'посібник', 5, 30),

('Тарас Шевченко', 'Кобзар', 'художня', 2005, 500, 320.00, 'книга', 3, 20),

('Леся Українка', 'Лісова пісня', 'художня', 2008, 240, 250.00, 'книга', 4, 20),

('Микола Амосов', 'Алгоритми', 'технічна', 2015, 600, 780.00, 'посібник', 6, 40),

('Стівен Кові', '7 звичок', 'економічна', 2018, 430, 520.00, 'книга', 2, 25),

('Джоан Роулінг', 'Harry Potter', 'художня', 2003, 700, 600.00, 'книга', 5, 25),

('Річард Бренсон', 'Бізнес', 'економічна', 2019, 390, 450.00, 'посібник', 2, 30),

('Computer World', 'IT Magazine', 'технічна', 2022, 120, 180.00, 'періодичне видання', 10, 7),

('Finance UA', 'Economics Today', 'економічна', 2021, 95, 140.00, 'періодичне видання', 8, 7),

('Данте Аліг’єрі', 'Божественна комедія', 'художня', 2002, 480, 390.00, 'книга', 2, 20),

('Мартін Фаулер', 'Refactoring', 'технічна', 2017, 560, 950.00, 'посібник', 4, 35),

('Роберт Мартін', 'Clean Code', 'технічна', 2014, 450, 870.00, 'посібник', 4, 35),

('Адам Сміт', 'Багатство народів', 'економічна', 2001, 510, 430.00, 'книга', 2, 25),

('Tech Monthly', 'Programming News', 'технічна', 2023, 85, 120.00, 'періодичне видання', 12, 7);

INSERT INTO readers
(last_name, first_name, phone, address, course, student_group)
VALUES
('Іваненко', 'Петро', '+380991112233', 'Київ', 1, 'КН-11'),
('Петренко', 'Олена', '+380671234567', 'Львів', 2, 'КН-21'),
('Сидоренко', 'Андрій', '+380931234567', 'Одеса', 3, 'КН-31'),
('Коваль', 'Марія', '+380661112233', 'Харків', 4, 'КН-41'),
('Бондар', 'Ігор', '+380501234567', 'Дніпро', 2, 'КН-22'),
('Ткаченко', 'Юлія', '+380971112233', 'Полтава', 1, 'КН-12'),
('Мельник', 'Сергій', '+380631234567', 'Черкаси', 3, 'КН-32'),
('Кравчук', 'Анна', '+380681111111', 'Тернопіль', 4, 'КН-42'),
('Шевчук', 'Василь', '+380991111111', 'Вінниця', 2, 'КН-23');

INSERT INTO book_loans
(issue_date, ticket_number, inventory_number)
VALUES
('2026-05-01', 1, 1),
('2026-05-02', 2, 4),
('2026-05-03', 3, 5),
('2026-05-04', 4, 8),
('2026-05-05', 5, 11),
('2026-05-06', 6, 12),
('2026-05-07', 7, 7),
('2026-05-08', 8, 2),
('2026-05-09', 9, 3),
('2026-05-10', 1, 9),
('2026-05-11', 2, 14);