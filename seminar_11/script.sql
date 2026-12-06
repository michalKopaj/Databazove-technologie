CREATE SCHEMA IF NOT EXISTS amazonbooks_dw DEFAULT CHARACTER SET utf8mb4;
USE amazonbooks_dw;

CREATE TABLE sdim_occupation (
    occupation_id   INT NOT NULL,
    occupation_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (occupation_id)
) ENGINE = InnoDB;

CREATE TABLE sdim_education (
    education_id   INT NOT NULL,
    education_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (education_id)
) ENGINE = InnoDB;

CREATE TABLE sdim_author (
    author_id   INT NOT NULL,
    author_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (author_id)
) ENGINE = InnoDB;

CREATE TABLE sdim_publisher (
    publisher_id   INT NOT NULL,
    publisher_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (publisher_id)
) ENGINE = InnoDB;

CREATE TABLE dim_user (
    user_id       INT NOT NULL,
    first_name    VARCHAR(45) NULL,
    last_name     VARCHAR(45) NULL,
    age           INT NULL,
    age_group     VARCHAR(20) NULL,
    gender        CHAR(1) NULL,
    occupation_id INT NOT NULL,
    education_id  INT NOT NULL,
    PRIMARY KEY (user_id),
    INDEX fk_dim_user_occupation_idx (occupation_id),
    INDEX fk_dim_user_education_idx (education_id),
    CONSTRAINT fk_dim_user_occupation
        FOREIGN KEY (occupation_id) REFERENCES sdim_occupation (occupation_id),
    CONSTRAINT fk_dim_user_education
        FOREIGN KEY (education_id) REFERENCES sdim_education (education_id)
) ENGINE = InnoDB;

CREATE TABLE dim_book (
    isbn         VARCHAR(30) NOT NULL,
    title        VARCHAR(255) NOT NULL,
    release_year INT NULL,
    author_id    INT NOT NULL,
    publisher_id INT NOT NULL,
    PRIMARY KEY (isbn),
    INDEX fk_dim_book_author_idx (author_id),
    INDEX fk_dim_book_publisher_idx (publisher_id),
    CONSTRAINT fk_dim_book_author
        FOREIGN KEY (author_id) REFERENCES sdim_author (author_id),
    CONSTRAINT fk_dim_book_publisher
        FOREIGN KEY (publisher_id) REFERENCES sdim_publisher (publisher_id)
) ENGINE = InnoDB;

CREATE TABLE dim_date (
    date_id     INT NOT NULL,
    full_date   DATE NOT NULL,
    day         INT NULL,
    month       INT NULL,
    month_name  VARCHAR(15) NULL,
    quarter     INT NULL,
    year        INT NULL,
    week        INT NULL,
    day_of_week INT NULL,
    day_name    VARCHAR(15) NULL,
    PRIMARY KEY (date_id)
) ENGINE = InnoDB;

CREATE TABLE dim_time (
    time_id     INT NOT NULL,
    full_time   TIME NOT NULL,
    hour        INT NULL,
    minute      INT NULL,
    time_of_day VARCHAR(15) NULL,
    PRIMARY KEY (time_id)
) ENGINE = InnoDB;

CREATE TABLE fact_ratings (
    rating_id INT NOT NULL,
    user_id   INT NOT NULL,
    isbn      VARCHAR(30) NOT NULL,
    date_id   INT NOT NULL,
    time_id   INT NOT NULL,
    rating    DECIMAL(3,1) NOT NULL,
    PRIMARY KEY (rating_id),
    INDEX fk_fact_user_idx (user_id),
    INDEX fk_fact_book_idx (isbn),
    INDEX fk_fact_date_idx (date_id),
    INDEX fk_fact_time_idx (time_id),
    CONSTRAINT fk_fact_user
        FOREIGN KEY (user_id) REFERENCES dim_user (user_id),
    CONSTRAINT fk_fact_book
        FOREIGN KEY (isbn) REFERENCES dim_book (isbn),
    CONSTRAINT fk_fact_date
        FOREIGN KEY (date_id) REFERENCES dim_date (date_id),
    CONSTRAINT fk_fact_time
        FOREIGN KEY (time_id) REFERENCES dim_time (time_id)
) ENGINE = InnoDB;CREATE SCHEMA IF NOT EXISTS amazonbooks_dw DEFAULT CHARACTER SET utf8mb4;
USE amazonbooks_dw;

CREATE TABLE sdim_occupation (
    occupation_id   INT NOT NULL,
    occupation_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (occupation_id)
) ENGINE = InnoDB;

CREATE TABLE sdim_education (
    education_id   INT NOT NULL,
    education_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (education_id)
) ENGINE = InnoDB;

CREATE TABLE sdim_author (
    author_id   INT NOT NULL,
    author_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (author_id)
) ENGINE = InnoDB;

CREATE TABLE sdim_publisher (
    publisher_id   INT NOT NULL,
    publisher_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (publisher_id)
) ENGINE = InnoDB;

CREATE TABLE dim_user (
    user_id       INT NOT NULL,
    first_name    VARCHAR(45) NULL,
    last_name     VARCHAR(45) NULL,
    age           INT NULL,
    age_group     VARCHAR(20) NULL,
    gender        CHAR(1) NULL,
    occupation_id INT NOT NULL,
    education_id  INT NOT NULL,
    PRIMARY KEY (user_id),
    INDEX fk_dim_user_occupation_idx (occupation_id),
    INDEX fk_dim_user_education_idx (education_id),
    CONSTRAINT fk_dim_user_occupation
        FOREIGN KEY (occupation_id) REFERENCES sdim_occupation (occupation_id),
    CONSTRAINT fk_dim_user_education
        FOREIGN KEY (education_id) REFERENCES sdim_education (education_id)
) ENGINE = InnoDB;

CREATE TABLE dim_book (
    isbn         VARCHAR(30) NOT NULL,
    title        VARCHAR(255) NOT NULL,
    release_year INT NULL,
    author_id    INT NOT NULL,
    publisher_id INT NOT NULL,
    PRIMARY KEY (isbn),
    INDEX fk_dim_book_author_idx (author_id),
    INDEX fk_dim_book_publisher_idx (publisher_id),
    CONSTRAINT fk_dim_book_author
        FOREIGN KEY (author_id) REFERENCES sdim_author (author_id),
    CONSTRAINT fk_dim_book_publisher
        FOREIGN KEY (publisher_id) REFERENCES sdim_publisher (publisher_id)
) ENGINE = InnoDB;

CREATE TABLE dim_date (
    date_id     INT NOT NULL,
    full_date   DATE NOT NULL,
    day         INT NULL,
    month       INT NULL,
    month_name  VARCHAR(15) NULL,
    quarter     INT NULL,
    year        INT NULL,
    week        INT NULL,
    day_of_week INT NULL,
    day_name    VARCHAR(15) NULL,
    PRIMARY KEY (date_id)
) ENGINE = InnoDB;

CREATE TABLE dim_time (
    time_id     INT NOT NULL,
    full_time   TIME NOT NULL,
    hour        INT NULL,
    minute      INT NULL,
    time_of_day VARCHAR(15) NULL,
    PRIMARY KEY (time_id)
) ENGINE = InnoDB;

CREATE TABLE fact_ratings (
    rating_id INT NOT NULL,
    user_id   INT NOT NULL,
    isbn      VARCHAR(30) NOT NULL,
    date_id   INT NOT NULL,
    time_id   INT NOT NULL,
    rating    DECIMAL(3,1) NOT NULL,
    PRIMARY KEY (rating_id),
    INDEX fk_fact_user_idx (user_id),
    INDEX fk_fact_book_idx (isbn),
    INDEX fk_fact_date_idx (date_id),
    INDEX fk_fact_time_idx (time_id),
    CONSTRAINT fk_fact_user
        FOREIGN KEY (user_id) REFERENCES dim_user (user_id),
    CONSTRAINT fk_fact_book
        FOREIGN KEY (isbn) REFERENCES dim_book (isbn),
    CONSTRAINT fk_fact_date
        FOREIGN KEY (date_id) REFERENCES dim_date (date_id),
    CONSTRAINT fk_fact_time
        FOREIGN KEY (time_id) REFERENCES dim_time (time_id)
) ENGINE = InnoDB;

