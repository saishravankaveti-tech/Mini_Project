/*
SQLyog Ultimate v12.09 (32 bit)
MySQL - 5.5.30 : Database - MJCC11_2024
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`MJCC11_2024` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `MJCC11_2024`;

/*Table structure for table `ownerreg` */

DROP TABLE IF EXISTS `ownerreg`;

CREATE TABLE `ownerreg` (
  `ownername` varchar(250) NOT NULL,
  `password` varchar(250) DEFAULT NULL,
  `confirmpwd` varchar(250) DEFAULT NULL,
  `gender` varchar(250) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`ownername`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `ownerreg` */

/*Table structure for table `uploadfile` */

DROP TABLE IF EXISTS `uploadfile`;

CREATE TABLE `uploadfile` (
  `ownername` varchar(250) DEFAULT NULL,
  `filename` varchar(250) NOT NULL,
  `filetype` varchar(250) DEFAULT NULL,
  `filesize` varchar(250) DEFAULT NULL,
  `filecontent` varchar(900) DEFAULT NULL,
  `encrypteddata` varchar(900) DEFAULT NULL,
  `filekey` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`filename`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `uploadfile` */

/*Table structure for table `userreg` */

DROP TABLE IF EXISTS `userreg`;

CREATE TABLE `userreg` (
  `username` varchar(250) NOT NULL,
  `password` varchar(250) DEFAULT NULL,
  `confirmpwd` varchar(250) DEFAULT NULL,
  `gender` varchar(250) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  `publickey` varchar(250) DEFAULT NULL,
  `secretkey` varchar(250) DEFAULT NULL,
  `status` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `userreg` */

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
