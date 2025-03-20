-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema m4_gsstore
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema m4_gsstore
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `m4_gsstore` DEFAULT CHARACTER SET utf8 ;
USE `m4_gsstore` ;

-- -----------------------------------------------------
-- Table `m4_gsstore`.`Customer`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_gsstore`.`Customer` (
  `CustomerID` INT NOT NULL,
  `FullName` VARCHAR(255) NOT NULL,
  `ContactNumber` INT NOT NULL,
  `Email` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`CustomerID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `m4_gsstore`.`Product`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_gsstore`.`Product` (
  `ProductID` INT NOT NULL,
  `ProductName` VARCHAR(255) NOT NULL,
  `Category` VARCHAR(255) NOT NULL,
  `SubCategory` VARCHAR(255) NOT NULL,
  `BuyPrice` DECIMAL(10,2) NOT NULL,
  `SellPrice` DECIMAL(10,2) NOT NULL,
  `AmountInStock` INT NOT NULL,
  PRIMARY KEY (`ProductID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `m4_gsstore`.`Address`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_gsstore`.`Address` (
  `AddressID` INT NOT NULL,
  `Street` VARCHAR(255) NOT NULL,
  `City` VARCHAR(45) NOT NULL,
  `State` VARCHAR(45) NOT NULL,
  `PostalCode` VARCHAR(45) NOT NULL,
  `Country` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`AddressID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `m4_gsstore`.`Shipping`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_gsstore`.`Shipping` (
  `ShipID` INT NOT NULL,
  `ShipDate` DATE NOT NULL,
  `ShipMode` VARCHAR(45) NOT NULL,
  `ShipCost` DECIMAL(10,2) NOT NULL,
  `ShipStatus` VARCHAR(45) NOT NULL,
  `AddressID` INT NOT NULL,
  PRIMARY KEY (`ShipID`),
  INDEX `AddressID_idx` (`AddressID` ASC) VISIBLE,
  CONSTRAINT `AddressID`
    FOREIGN KEY (`AddressID`)
    REFERENCES `m4_gsstore`.`Address` (`AddressID`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `m4_gsstore`.`Orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `m4_gsstore`.`Orders` (
  `OrderID` INT NOT NULL,
  `OrderDate` DATE NOT NULL,
  `CustomerID` INT NOT NULL,
  `ProductID` INT NOT NULL,
  `Quantity` INT NOT NULL,
  `Discout` DECIMAL(10,2) NOT NULL,
  `TotalCost` DECIMAL(10,2) NOT NULL,
  `OrderPriority` VARCHAR(45) NOT NULL,
  `ShipID` INT NOT NULL,
  PRIMARY KEY (`OrderID`),
  INDEX `ProductID_idx` (`ProductID` ASC) VISIBLE,
  INDEX `CustomerID_idx` (`CustomerID` ASC) VISIBLE,
  INDEX `ShipID_idx` (`ShipID` ASC) VISIBLE,
  CONSTRAINT `ProductID`
    FOREIGN KEY (`ProductID`)
    REFERENCES `m4_gsstore`.`Product` (`ProductID`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `CustomerID`
    FOREIGN KEY (`CustomerID`)
    REFERENCES `m4_gsstore`.`Customer` (`CustomerID`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `ShipID`
    FOREIGN KEY (`ShipID`)
    REFERENCES `m4_gsstore`.`Shipping` (`ShipID`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
