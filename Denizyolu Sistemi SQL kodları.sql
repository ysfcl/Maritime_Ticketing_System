CREATE TABLE Denizyolu_Ulasim_Firmasi(
    firma_id INT PRIMARY KEY AUTO_INCREMENT,
    firma_adi VARCHAR(30) NOT NULL,
    firma_merkezi VARCHAR(30)
);

CREATE TABLE Iskele(
    iskele_id INT PRIMARY KEY AUTO_INCREMENT,
    iskele_adi VARCHAR(30),
    kalkis_iskele VARCHAR(30),
    varis_iskele VARCHAR(30),
    firma_id INT,
    FOREIGN KEY (firma_id) REFERENCES Denizyolu_Ulasim_Firmasi (firma_id)
);

CREATE TABLE Gemi(
    gemi_id INT PRIMARY KEY AUTO_INCREMENT,
    gemi_ad VARCHAR(30) NOT NULL,
    seri_no VARCHAR(10) UNIQUE,
    kapasite INT,
    firma_id INT,
    iskele_id INT,
    FOREIGN KEY (firma_id) REFERENCES Denizyolu_Ulasim_Firmasi(firma_id),
    FOREIGN KEY (iskele_id) REFERENCES Iskele(iskele_id)
);

CREATE TABLE Murettebat(
    murettebat_id INT PRIMARY KEY AUTO_INCREMENT,
    ad_soyad VARCHAR(30) NOT NULL,
    gorev VARCHAR(30),
    telefon VARCHAR(11) UNIQUE,
    firma_id INT,
    gemi_id INT,
    FOREIGN KEY (firma_id) REFERENCES Denizyolu_Ulasim_Firmasi(firma_id),
    FOREIGN KEY (gemi_id) REFERENCES Gemi(gemi_id)
);

CREATE TABLE Sefer(
    sefer_id INT PRIMARY KEY AUTO_INCREMENT,
    gemi_id INT,
    firma_id INT,
    kalkis_iskele VARCHAR(20),
    varis_iskele VARCHAR(20),
    tarih DATE,
    saat TIME,
    FOREIGN KEY (gemi_id) REFERENCES Gemi(gemi_id),
    FOREIGN KEY (firma_id) REFERENCES Denizyolu_Ulasim_Firmasi(firma_id)
);

CREATE TABLE Yolcu(
    yolcu_id INT PRIMARY KEY AUTO_INCREMENT,
    ad_soyad VARCHAR(30) NOT NULL,
    kimlik_no VARCHAR(11) NOT NULL UNIQUE,
    dogum_tarihi DATE NOT NULL,
    telefon VARCHAR(11) NOT NULL UNIQUE,
    email VARCHAR(30) UNIQUE
);

CREATE TABLE Bilet(
    bilet_id INT PRIMARY KEY AUTO_INCREMENT,
    pnr_no INT NOT NULL,
    fiyat INT,
    koltuk_no INT NOT NULL,
    yolcu_id INT,
    firma_id INT,
    FOREIGN KEY (yolcu_id) REFERENCES Yolcu(yolcu_id),
    FOREIGN KEY (firma_id) REFERENCES Denizyolu_Ulasim_Firmasi(firma_id)
);

CREATE TABLE sefer_yolcu(
    sefer_id INT,
    yolcu_id INT,
    PRIMARY KEY (sefer_id,yolcu_id),
    FOREIGN KEY (sefer_id) REFERENCES Sefer (sefer_id),
    FOREIGN KEY (yolcu_id) REFERENCES Yolcu (yolcu_id)
);

CREATE TABLE firma_yolcu(
    firma_id INT,
    yolcu_id INT,
    PRIMARY KEY (firma_id,yolcu_id),
    FOREIGN KEY (firma_id) REFERENCES Denizyolu_Ulasim_Firmasi(firma_id),
    FOREIGN KEY (yolcu_id) REFERENCES Yolcu(yolcu_id)
);

