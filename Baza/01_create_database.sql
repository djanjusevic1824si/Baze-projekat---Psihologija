-- MySQL Workbench Forward Engineering

DROP DATABASE IF EXISTS `mydb`;
CREATE DATABASE `mydb` DEFAULT CHARACTER SET utf8;
USE `mydb`;

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Laboratorija`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Laboratorija` (
  `id_laboratorija` INT NOT NULL,
  `naziv` VARCHAR(100) NULL,
  `lokacija` VARCHAR(100) NULL,
  `tip` VARCHAR(100) NULL,
  `kapacitet` INT NULL,
  PRIMARY KEY (`id_laboratorija`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Alat`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Alat` (
  `id_alat` INT NOT NULL,
  `naziv` VARCHAR(100) NULL,
  `tip` VARCHAR(100) NULL,
  `stanje` VARCHAR(100) NULL,
  `opis` VARCHAR(100) NULL,
  `Laboratorija_id_laboratorija` INT NOT NULL,
  PRIMARY KEY (`id_alat`),
  INDEX `fk_Alat_Laboratorija1_idx` (`Laboratorija_id_laboratorija` ASC) VISIBLE,
  CONSTRAINT `fk_Alat_Laboratorija1`
    FOREIGN KEY (`Laboratorija_id_laboratorija`)
    REFERENCES `mydb`.`Laboratorija` (`id_laboratorija`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Resurs`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Resurs` (
  `id_resurs` INT NOT NULL,
  `naziv` VARCHAR(100) NULL,
  `tip` VARCHAR(100) NULL,
  `kolicina` INT NULL,
  `opis` VARCHAR(100) NULL,
  PRIMARY KEY (`id_resurs`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Ekspriment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Ekspriment` (
  `id_ekspriment` INT NOT NULL,
  `naziv` VARCHAR(100) NULL,
  `opis` VARCHAR(100) NULL,
  `cilj` VARCHAR(100) NULL,
  `tip` VARCHAR(100) NULL,
  `trajanje` INT NULL,
  `br_ucesnika` INT NULL,
  `oblast` VARCHAR(100) NULL,
  `hipoteza` VARCHAR(100) NULL,
  PRIMARY KEY (`id_ekspriment`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Istrazivac`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Istrazivac` (
  `id_istrazivac` INT NOT NULL,
  `ime` VARCHAR(100) NULL,
  `prezime` VARCHAR(100) NULL,
  `email` VARCHAR(100) NULL,
  `zvanje` VARCHAR(100) NULL,
  `oblast` VARCHAR(100) NULL,
  `kvalifikacije` VARCHAR(100) NULL,
  `iskustvo` VARCHAR(100) NULL,
  PRIMARY KEY (`id_istrazivac`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Pacijent`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Pacijent` (
  `id_pacijent` INT NOT NULL,
  `ime` VARCHAR(100) NULL,
  `prezime` VARCHAR(100) NULL,
  `dob` DATE NULL,
  `pol` VARCHAR(100) NULL,
  PRIMARY KEY (`id_pacijent`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Izvodjenje`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Izvodjenje` (
  `rb_izvodjenja` INT NOT NULL,
  `datum` DATE NULL,
  `trajanje` INT NULL,
  `status` VARCHAR(100) NULL,
  `beleske` VARCHAR(100) NULL,
  `id_ekspriment` INT NOT NULL,
  `id_laboratorija` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`),
  INDEX `fk_Izvodjenje_Ekspriment1_idx` (`id_ekspriment` ASC) VISIBLE,
  INDEX `fk_Izvodjenje_Laboratorija1_idx` (`id_laboratorija` ASC) VISIBLE,
  CONSTRAINT `fk_Izvodjenje_Ekspriment1`
    FOREIGN KEY (`id_ekspriment`)
    REFERENCES `mydb`.`Ekspriment` (`id_ekspriment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Izvodjenje_Laboratorija1`
    FOREIGN KEY (`id_laboratorija`)
    REFERENCES `mydb`.`Laboratorija` (`id_laboratorija`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Dizajner`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Dizajner` (
  `id_istrazivac` INT NOT NULL,
  `oblast_dizajna` VARCHAR(100) NULL,
  `specijalizacija` VARCHAR(100) NULL,
  PRIMARY KEY (`id_istrazivac`),
  INDEX `fk_Dizajner_Istrazivac_idx` (`id_istrazivac` ASC) VISIBLE,
  CONSTRAINT `fk_Dizajner_Istrazivac`
    FOREIGN KEY (`id_istrazivac`)
    REFERENCES `mydb`.`Istrazivac` (`id_istrazivac`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Izvodjac`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Izvodjac` (
  `id_istrazivac` INT NOT NULL,
  `sertifikat` VARCHAR(100) NULL,
  `dozvola_za_sprovodjenje` VARCHAR(100) NULL,
  PRIMARY KEY (`id_istrazivac`),
  INDEX `fk_Izvodjac_Istrazivac1_idx` (`id_istrazivac` ASC) VISIBLE,
  CONSTRAINT `fk_Izvodjac_Istrazivac1`
    FOREIGN KEY (`id_istrazivac`)
    REFERENCES `mydb`.`Istrazivac` (`id_istrazivac`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Sesija`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Sesija` (
  `rb_sesije` INT NOT NULL,
  `datum` DATE NULL,
  `vr_pocetka` TIME NULL,
  `vr_kraja` TIME NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`, `rb_sesije`),
  CONSTRAINT `fk_Sesija_Izvodjenje1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment`)
    REFERENCES `mydb`.`Izvodjenje` (`rb_izvodjenja` , `id_ekspriment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Ucestvovanje`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Ucestvovanje` (
  `status` VARCHAR(100) NULL,
  `prisustvo` VARCHAR(100) NULL,
  `napomena` VARCHAR(100) NULL,
  `razlog_izostanka` VARCHAR(100) NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  `rb_sesije` INT NOT NULL,
  `id_pacijent` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`, `rb_sesije`, `id_pacijent`),
  INDEX `fk_Ucestvovanje_Pacijent1_idx` (`id_pacijent` ASC) VISIBLE,
  CONSTRAINT `fk_Ucestvovanje_Sesija1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment` , `rb_sesije`)
    REFERENCES `mydb`.`Sesija` (`rb_izvodjenja` , `id_ekspriment` , `rb_sesije`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Ucestvovanje_Pacijent1`
    FOREIGN KEY (`id_pacijent`)
    REFERENCES `mydb`.`Pacijent` (`id_pacijent`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Rezultat_sesije`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Rezultat_sesije` (
  `rb_rez_sesije` INT NOT NULL,
  `ostvarene_vrednosti` VARCHAR(100) NULL,
  `opis` VARCHAR(100) NULL,
  `datum_unosa` DATE NULL,
  `napomena` VARCHAR(100) NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  `rb_sesije` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`, `rb_sesije`, `rb_rez_sesije`),
  CONSTRAINT `fk_Rezultat_sesije_Sesija1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment` , `rb_sesije`)
    REFERENCES `mydb`.`Sesija` (`rb_izvodjenja` , `id_ekspriment` , `rb_sesije`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Rezultat_eksprimenta`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Rezultat_eksprimenta` (
  `zakljucak` VARCHAR(100) NULL,
  `prosecna_vrednost` DECIMAL(5,2) NULL,
  `datum_formiranja` DATE NULL,
  `napomena` VARCHAR(100) NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  PRIMARY KEY (`rb_izvodjenja`, `id_ekspriment`),
  CONSTRAINT `fk_Rezultat_eksprimenta_Izvodjenje1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment`)
    REFERENCES `mydb`.`Izvodjenje` (`rb_izvodjenja` , `id_ekspriment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `mydb`.`Dizajnira`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Dizajnira` (
  `id_istrazivac` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  PRIMARY KEY (`id_istrazivac`, `id_ekspriment`),
  INDEX `fk_Dizajnira_Dizajner1_idx` (`id_istrazivac` ASC) VISIBLE,
  INDEX `fk_Dizajnira_Ekspriment1_idx` (`id_ekspriment` ASC) VISIBLE,
  CONSTRAINT `fk_Dizajnira_Dizajner1`
    FOREIGN KEY (`id_istrazivac`)
    REFERENCES `mydb`.`Dizajner` (`id_istrazivac`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Dizajnira_Ekspriment1`
    FOREIGN KEY (`id_ekspriment`)
    REFERENCES `mydb`.`Ekspriment` (`id_ekspriment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Angazovanje_izvodjaca`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Angazovanje_izvodjaca` (
  `id_istrazivac` INT NOT NULL,
  `rb_izvodjenja` INT NOT NULL,
  `id_ekspriment` INT NOT NULL,
  PRIMARY KEY (`id_istrazivac`, `rb_izvodjenja`, `id_ekspriment`),
  INDEX `fk_Angazovanje_izvodjaca_Izvodjenje1_idx` (`rb_izvodjenja` ASC, `id_ekspriment` ASC) VISIBLE,
  CONSTRAINT `fk_Angazovanje_izvodjaca_Izvodjac1`
    FOREIGN KEY (`id_istrazivac`)
    REFERENCES `mydb`.`Izvodjac` (`id_istrazivac`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Angazovanje_izvodjaca_Izvodjenje1`
    FOREIGN KEY (`rb_izvodjenja` , `id_ekspriment`)
    REFERENCES `mydb`.`Izvodjenje` (`rb_izvodjenja` , `id_ekspriment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Potrebni_resursi`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Potrebni_resursi` (
  `id_ekspriment` INT NOT NULL,
  `id_resurs` INT NOT NULL,
  PRIMARY KEY (`id_ekspriment`, `id_resurs`),
  INDEX `fk_Potrebni_resursi_Resurs1_idx` (`id_resurs` ASC) VISIBLE,
  CONSTRAINT `fk_Potrebni_resursi_Ekspriment1`
    FOREIGN KEY (`id_ekspriment`)
    REFERENCES `mydb`.`Ekspriment` (`id_ekspriment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Potrebni_resursi_Resurs1`
    FOREIGN KEY (`id_resurs`)
    REFERENCES `mydb`.`Resurs` (`id_resurs`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Potrebni_alati`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Potrebni_alati` (
  `id_ekspriment` INT NOT NULL,
  `id_alat` INT NOT NULL,
  PRIMARY KEY (`id_ekspriment`, `id_alat`),
  INDEX `fk_Potrebni_alati_Alat1_idx` (`id_alat` ASC) VISIBLE,
  CONSTRAINT `fk_Potrebni_alati_Ekspriment1`
    FOREIGN KEY (`id_ekspriment`)
    REFERENCES `mydb`.`Ekspriment` (`id_ekspriment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Potrebni_alati_Alat1`
    FOREIGN KEY (`id_alat`)
    REFERENCES `mydb`.`Alat` (`id_alat`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Dostupni_resursi`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Dostupni_resursi` (
  `id_laboratorija` INT NOT NULL,
  `id_resurs` INT NOT NULL,
  PRIMARY KEY (`id_laboratorija`, `id_resurs`),
  INDEX `fk_Dostupni_resursi_Resurs1_idx` (`id_resurs` ASC) VISIBLE,
  CONSTRAINT `fk_Dostupni_resursi_Laboratorija1`
    FOREIGN KEY (`id_laboratorija`)
    REFERENCES `mydb`.`Laboratorija` (`id_laboratorija`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Dostupni_resursi_Resurs1`
    FOREIGN KEY (`id_resurs`)
    REFERENCES `mydb`.`Resurs` (`id_resurs`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;