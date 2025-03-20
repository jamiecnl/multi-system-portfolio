-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema m4_dw
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema m4_dw
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `m4_dw` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `m4_dw` ;

-- -----------------------------------------------------
-- Table `m4_dw`.`Locations`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_dw`.`Locations` (
  `LocationKey` INT NOT NULL,
  `Continent` VARCHAR(45) NOT NULL,
  `Country` VARCHAR(45) NOT NULL,
  `Region` VARCHAR(45) NOT NULL,
  `State` VARCHAR(45) NOT NULL,
  `City` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`LocationKey`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `m4_dw`.`Products`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_dw`.`Products` (
  `ProductKey` INT NOT NULL,
  `ProductName` VARCHAR(255) NOT NULL,
  `Category` VARCHAR(45) NOT NULL,
  `Subcategory` VARCHAR(45) NOT NULL,
  `Description` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`ProductKey`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `m4_dw`.`Times`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_dw`.`Times` (
  `TimeKey` INT NOT NULL,
  `Year` INT NOT NULL,
  `Quarter` VARCHAR(45) NOT NULL,
  `Month` INT NOT NULL,
  `Date` DATE NOT NULL,
  `Event` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`TimeKey`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `m4_dw`.`Sales`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_dw`.`Sales` (
  `SalesKey` INT NOT NULL,
  `Price` DECIMAL(10,2) NOT NULL,
  `Cost` DECIMAL(10,2) NOT NULL,
  `Shipping` DECIMAL(10,2) NOT NULL,
  `Quantity` INT NOT NULL,
  `ProductKey` INT NOT NULL,
  `LocationKey` INT NOT NULL,
  `TimeKey` INT NOT NULL,
  PRIMARY KEY (`SalesKey`),
  INDEX `ProductKey` (`ProductKey` ASC) VISIBLE,
  INDEX `LocationKey` (`LocationKey` ASC) VISIBLE,
  INDEX `TimeKey` (`TimeKey` ASC) VISIBLE,
  CONSTRAINT `sales_ibfk_1`
    FOREIGN KEY (`ProductKey`)
    REFERENCES `m4_dw`.`Products` (`ProductKey`),
  CONSTRAINT `sales_ibfk_2`
    FOREIGN KEY (`LocationKey`)
    REFERENCES `m4_dw`.`Locations` (`LocationKey`),
  CONSTRAINT `sales_ibfk_3`
    FOREIGN KEY (`TimeKey`)
    REFERENCES `m4_dw`.`Times` (`TimeKey`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
