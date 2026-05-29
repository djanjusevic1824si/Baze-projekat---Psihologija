-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema test_baza
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema test_baza
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `test_baza` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `test_baza` ;

-- -----------------------------------------------------
-- Table `test_baza`.`laboratorija`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`laboratorija` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`laboratorija` (
  `id_laboratorija` INT NOT NULL,
  `naziv` VARCHAR(100) NOT NULL,
  `adresa` VARCHAR(100) NOT NULL,
  `grad` VARCHAR(45) NOT NULL,
  `tip` VARCHAR(100) NOT NULL,
  `kapacitet` INT NOT NULL,
  PRIMARY KEY (`id_laboratorija`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`alat`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`alat` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`alat` (
  `id_alat` INT NOT NULL,
  `naziv` VARCHAR(100) NOT NULL,
  `tip` VARCHAR(100) NOT NULL,
  `stanje` VARCHAR(100) NOT NULL,
  `opis` VARCHAR(1000) NOT NULL,
  `id_laboratorija` INT NOT NULL,
  PRIMARY KEY (`id_alat`),
  INDEX `fk_Alat_Laboratorija1_idx` (`id_laboratorija` ASC) VISIBLE,
  CONSTRAINT `fk_Alat_Laboratorija1`
    FOREIGN KEY (`id_laboratorija`)
    REFERENCES `test_baza`.`laboratorija` (`id_laboratorija`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`istrazivac`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`istrazivac` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`istrazivac` (
  `id_istrazivac` INT NOT NULL,
  `ime` VARCHAR(100) NOT NULL,
  `prezime` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `zvanje` VARCHAR(100) NOT NULL,
  `oblast` VARCHAR(1000) NOT NULL,
  `kvalifikacije` VARCHAR(1000) NOT NULL,
  `iskustvo` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_istrazivac`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`izvodjac`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`izvodjac` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`izvodjac` (
  `id_istrazivac` INT NOT NULL,
  `sertifikat` VARCHAR(1000) NOT NULL,
  `dozvola_za_sprovodjenje` VARCHAR(1000) NOT NULL,
  PRIMARY KEY (`id_istrazivac`),
  INDEX `fk_Izvodjac_Istrazivac1_idx` (`id_istrazivac` ASC) VISIBLE,
  CONSTRAINT `fk_Izvodjac_Istrazivac1`
    FOREIGN KEY (`id_istrazivac`)
    REFERENCES `test_baza`.`istrazivac` (`id_istrazivac`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`ekspriment`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`ekspriment` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`ekspriment` (
  `id_ekspriment` INT NOT NULL,
  `naziv` VARCHAR(100) NOT NULL,
  `opis` VARCHAR(1000) NOT NULL,
  `cilj` VARCHAR(1000) NOT NULL,
  `tip` VARCHAR(100) NOT NULL,
  `trajanje` INT NOT NULL,
  `br_ucesnika` INT NOT NULL,
  `oblast` VARCHAR(1000) NOT NULL,
  `hipoteza` VARCHAR(1000) NOT NULL,
  PRIMARY KEY (`id_ekspriment`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`izvodjenje`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`izvodjenje` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`izvodjenje` (
  `rb_izvodjenja` INT NOT NULL,
  `datum` DATE NOT NULL,
  `trajanje` INT NOT NULL,
  `status` VARCHAR(100) NOT NULL,
  `beleske` VARCHAR(1000) NOT NULL,
  `id_ekspriment` INT NOT NULL,
  `id_laboratorija` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`),
  INDEX `fk_Izvodjenje_Ekspriment1_idx` (`id_ekspriment` ASC) VISIBLE,
  INDEX `fk_Izvodjenje_Laboratorija1_idx` (`id_laboratorija` ASC) VISIBLE,
  CONSTRAINT `fk_Izvodjenje_Ekspriment1`
    FOREIGN KEY (`id_ekspriment`)
    REFERENCES `test_baza`.`ekspriment` (`id_ekspriment`),
  CONSTRAINT `fk_Izvodjenje_Laboratorija1`
    FOREIGN KEY (`id_laboratorija`)
    REFERENCES `test_baza`.`laboratorija` (`id_laboratorija`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`angazovanje_izvodjaca`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`angazovanje_izvodjaca` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`angazovanje_izvodjaca` (
  `id_istrazivac` INT NOT NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  PRIMARY KEY (`id_istrazivac`, `rb_izvodjenja`, `id_ekspriment`),
  INDEX `fk_Angazovanje_izvodjaca_Izvodjenje1_idx` (`rb_izvodjenja` ASC, `id_ekspriment` ASC) VISIBLE,
  CONSTRAINT `fk_Angazovanje_izvodjaca_Izvodjac1`
    FOREIGN KEY (`id_istrazivac`)
    REFERENCES `test_baza`.`izvodjac` (`id_istrazivac`),
  CONSTRAINT `fk_Angazovanje_izvodjaca_Izvodjenje1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment`)
    REFERENCES `test_baza`.`izvodjenje` (`rb_izvodjenja` , `id_ekspriment`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`dizajner`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`dizajner` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`dizajner` (
  `id_istrazivac` INT NOT NULL,
  `oblast_dizajna` VARCHAR(1000) NOT NULL,
  `specijalizacija` VARCHAR(1000) NOT NULL,
  PRIMARY KEY (`id_istrazivac`),
  INDEX `fk_Dizajner_Istrazivac_idx` (`id_istrazivac` ASC) VISIBLE,
  CONSTRAINT `fk_Dizajner_Istrazivac`
    FOREIGN KEY (`id_istrazivac`)
    REFERENCES `test_baza`.`istrazivac` (`id_istrazivac`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`dizajnira`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`dizajnira` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`dizajnira` (
  `id_istrazivac` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  PRIMARY KEY (`id_istrazivac`, `id_ekspriment`),
  INDEX `fk_Dizajnira_Dizajner1_idx` (`id_istrazivac` ASC) VISIBLE,
  INDEX `fk_Dizajnira_Ekspriment1_idx` (`id_ekspriment` ASC) VISIBLE,
  CONSTRAINT `fk_Dizajnira_Dizajner1`
    FOREIGN KEY (`id_istrazivac`)
    REFERENCES `test_baza`.`dizajner` (`id_istrazivac`),
  CONSTRAINT `fk_Dizajnira_Ekspriment1`
    FOREIGN KEY (`id_ekspriment`)
    REFERENCES `test_baza`.`ekspriment` (`id_ekspriment`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`resurs`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`resurs` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`resurs` (
  `id_resurs` INT NOT NULL,
  `naziv` VARCHAR(100) NOT NULL,
  `tip` VARCHAR(100) NOT NULL,
  `opis` VARCHAR(1000) NULL DEFAULT NULL,
  PRIMARY KEY (`id_resurs`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`dostupni_resursi`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`dostupni_resursi` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`dostupni_resursi` (
  `id_laboratorija` INT NOT NULL,
  `id_resurs` INT NOT NULL,
  `kolicina` INT NOT NULL,
  PRIMARY KEY (`id_laboratorija`, `id_resurs`),
  INDEX `fk_Dostupni_resursi_Resurs1_idx` (`id_resurs` ASC) VISIBLE,
  CONSTRAINT `fk_Dostupni_resursi_Laboratorija1`
    FOREIGN KEY (`id_laboratorija`)
    REFERENCES `test_baza`.`laboratorija` (`id_laboratorija`),
  CONSTRAINT `fk_Dostupni_resursi_Resurs1`
    FOREIGN KEY (`id_resurs`)
    REFERENCES `test_baza`.`resurs` (`id_resurs`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`pacijent`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`pacijent` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`pacijent` (
  `id_pacijent` INT NOT NULL,
  `ime` VARCHAR(100) NOT NULL,
  `prezime` VARCHAR(100) NOT NULL,
  `dob` DATE NOT NULL,
  `pol` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_pacijent`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`potrebni_alati`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`potrebni_alati` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`potrebni_alati` (
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  `id_alat` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`, `id_alat`),
  INDEX `fk_table1_alat1_idx` (`id_alat` ASC) VISIBLE,
  CONSTRAINT `fk_table1_alat1`
    FOREIGN KEY (`id_alat`)
    REFERENCES `test_baza`.`alat` (`id_alat`),
  CONSTRAINT `fk_table1_izvodjenje`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment`)
    REFERENCES `test_baza`.`izvodjenje` (`rb_izvodjenja` , `id_ekspriment`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `test_baza`.`potrebni_resursi`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`potrebni_resursi` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`potrebni_resursi` (
  `id_resurs` INT NOT NULL,
  `izvodjenje_rb_izvodjenja` INT NOT NULL,
  `izvodjenje_id_ekspriment` INT NOT NULL,
  `kolicina` INT NOT NULL,
  PRIMARY KEY (`id_resurs`, `izvodjenje_rb_izvodjenja`, `izvodjenje_id_ekspriment`),
  INDEX `fk_Potrebni_resursi_Resurs1_idx` (`id_resurs` ASC) VISIBLE,
  INDEX `fk_potrebni_resursi_izvodjenje1_idx` (`izvodjenje_rb_izvodjenja` ASC, `izvodjenje_id_ekspriment` ASC) VISIBLE,
  CONSTRAINT `fk_potrebni_resursi_izvodjenje1`
    FOREIGN KEY (`izvodjenje_rb_izvodjenja` , `izvodjenje_id_ekspriment`)
    REFERENCES `test_baza`.`izvodjenje` (`rb_izvodjenja` , `id_ekspriment`),
  CONSTRAINT `fk_Potrebni_resursi_Resurs1`
    FOREIGN KEY (`id_resurs`)
    REFERENCES `test_baza`.`resurs` (`id_resurs`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`rezultat_eksprimenta`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`rezultat_eksprimenta` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`rezultat_eksprimenta` (
  `zakljucak` VARCHAR(1000) NOT NULL,
  `prosecna_vrednost` DECIMAL(5,2) NOT NULL,
  `datum_formiranja` DATE NOT NULL,
  `napomena` VARCHAR(1000) NULL DEFAULT NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`),
  CONSTRAINT `fk_Rezultat_eksprimenta_Izvodjenje1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment`)
    REFERENCES `test_baza`.`izvodjenje` (`rb_izvodjenja` , `id_ekspriment`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`sesija`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`sesija` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`sesija` (
  `rb_sesije` INT NOT NULL,
  `datum` DATE NOT NULL,
  `vr_pocetka` TIME NOT NULL,
  `vr_kraja` TIME NOT NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`, `rb_sesije`),
  CONSTRAINT `fk_Sesija_Izvodjenje1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment`)
    REFERENCES `test_baza`.`izvodjenje` (`rb_izvodjenja` , `id_ekspriment`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`rezultat_sesije`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`rezultat_sesije` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`rezultat_sesije` (
  `rb_rez_sesije` INT NOT NULL,
  `ostvarene_vrednosti` DECIMAL(6,2) NOT NULL,
  `opis` VARCHAR(1000) NOT NULL,
  `datum_unosa` DATE NOT NULL,
  `napomena` VARCHAR(1000) NULL DEFAULT NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  `rb_sesije` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`, `rb_sesije`, `rb_rez_sesije`),
  CONSTRAINT `fk_Rezultat_sesije_Sesija1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment` , `rb_sesije`)
    REFERENCES `test_baza`.`sesija` (`rb_izvodjenja` , `id_ekspriment` , `rb_sesije`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `test_baza`.`ucestvovanje`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `test_baza`.`ucestvovanje` ;

CREATE TABLE IF NOT EXISTS `test_baza`.`ucestvovanje` (
  `status` VARCHAR(100) NOT NULL,
  `prisustvo` VARCHAR(100) NOT NULL,
  `napomena` VARCHAR(1000) NULL DEFAULT NULL,
  `razlog_izostanka` VARCHAR(1000) NULL DEFAULT NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  `rb_sesije` INT NOT NULL,
  `id_pacijent` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`, `rb_sesije`, `id_pacijent`),
  INDEX `fk_Ucestvovanje_Pacijent1_idx` (`id_pacijent` ASC) VISIBLE,
  CONSTRAINT `fk_Ucestvovanje_Pacijent1`
    FOREIGN KEY (`id_pacijent`)
    REFERENCES `test_baza`.`pacijent` (`id_pacijent`),
  CONSTRAINT `fk_Ucestvovanje_Sesija1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment` , `rb_sesije`)
    REFERENCES `test_baza`.`sesija` (`rb_izvodjenja` , `id_ekspriment` , `rb_sesije`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

