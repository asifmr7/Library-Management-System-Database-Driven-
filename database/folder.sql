-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 09, 2023 at 06:02 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `folder`
--

-- --------------------------------------------------------

--
-- Table structure for table `authors`
--

CREATE TABLE `authors` (
  `Author_ID` int(11) NOT NULL,
  `Author_name` varchar(255) DEFAULT NULL,
  `nationality` varchar(255) DEFAULT NULL,
  `Author_biography` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`Author_ID`, `Author_name`, `nationality`, `Author_biography`) VALUES
(213456, 'Janet Asiumov', 'American', 'scince-fiction writer');

-- --------------------------------------------------------

--
-- Table structure for table `au_category`
--

CREATE TABLE `au_category` (
  `Category_name` varchar(255) NOT NULL,
  `Author_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `au_category`
--

INSERT INTO `au_category` (`Category_name`, `Author_ID`) VALUES
('Novel', 213456);

-- --------------------------------------------------------

--
-- Table structure for table `au_published`
--

CREATE TABLE `au_published` (
  `Publisher_name` varchar(255) NOT NULL,
  `Author_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `au_published`
--

INSERT INTO `au_published` (`Publisher_name`, `Author_ID`) VALUES
('Westland Publications', 213456);

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `ISBN` int(13) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `publication_date` date DEFAULT NULL,
  `publisher_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`ISBN`, `title`, `publication_date`, `publisher_name`) VALUES
(22234, 'Brave New World', '2012-12-12', 'Westland Publications');

-- --------------------------------------------------------

--
-- Table structure for table `book_category`
--

CREATE TABLE `book_category` (
  `ISBN` int(13) NOT NULL,
  `Category_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_category`
--

INSERT INTO `book_category` (`ISBN`, `Category_name`) VALUES
(22234, 'Novel');

-- --------------------------------------------------------

--
-- Table structure for table `book_copies`
--

CREATE TABLE `book_copies` (
  `Book_copy_ID` int(11) NOT NULL,
  `ISBN` int(13) DEFAULT NULL,
  `Availability_status` varchar(50) DEFAULT NULL,
  `librarian_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_copies`
--

INSERT INTO `book_copies` (`Book_copy_ID`, `ISBN`, `Availability_status`, `librarian_ID`) VALUES
(2410, 22234, 'YES', 173284);

-- --------------------------------------------------------

--
-- Table structure for table `book_language`
--

CREATE TABLE `book_language` (
  `ISBN` int(13) NOT NULL,
  `Language_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_language`
--

INSERT INTO `book_language` (`ISBN`, `Language_name`) VALUES
(22234, 'English');

-- --------------------------------------------------------

--
-- Table structure for table `book_returns`
--

CREATE TABLE `book_returns` (
  `return_date` date NOT NULL,
  `return_time` time DEFAULT NULL,
  `Book_copy_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_returns`
--

INSERT INTO `book_returns` (`return_date`, `return_time`, `Book_copy_ID`) VALUES
('2023-12-12', '00:00:00', 2410);

-- --------------------------------------------------------

--
-- Table structure for table `borrow_return_books`
--

CREATE TABLE `borrow_return_books` (
  `Borrow_ID` int(11) NOT NULL,
  `Due_date` date DEFAULT NULL,
  `Member_ID` int(11) DEFAULT NULL,
  `Book_copy_ID` int(11) DEFAULT NULL,
  `return_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `borrow_return_books`
--

INSERT INTO `borrow_return_books` (`Borrow_ID`, `Due_date`, `Member_ID`, `Book_copy_ID`, `return_date`) VALUES
(812734, '2023-12-03', 49638, 2410, '2023-10-10');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_name` varchar(255) NOT NULL,
  `content_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_name`, `content_description`) VALUES
('Novel', 'The content of a short story');

-- --------------------------------------------------------

--
-- Table structure for table `education`
--

CREATE TABLE `education` (
  `Member_ID` int(11) NOT NULL,
  `degree` varchar(255) DEFAULT NULL,
  `institute` varchar(255) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `result` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `education`
--

INSERT INTO `education` (`Member_ID`, `degree`, `institute`, `year`, `result`) VALUES
(29694, 'CSE', 'North South Univercity', 2022, 0);

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `Member_ID` int(11) NOT NULL,
  `Job_role` varchar(255) DEFAULT NULL,
  `salary` int(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`Member_ID`, `Job_role`, `salary`) VALUES
(17381, 'liberian', 45000);

-- --------------------------------------------------------

--
-- Table structure for table `language`
--

CREATE TABLE `language` (
  `language_name` varchar(255) NOT NULL,
  `about_language` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `language`
--

INSERT INTO `language` (`language_name`, `about_language`) VALUES
('English', 'Spoken language');

-- --------------------------------------------------------

--
-- Table structure for table `librarians`
--

CREATE TABLE `librarians` (
  `Librarian_ID` int(11) NOT NULL,
  `Librarian_name` varchar(255) DEFAULT NULL,
  `Contact_info` int(15) DEFAULT NULL,
  `Job_role` varchar(255) DEFAULT NULL,
  `salary` int(100) DEFAULT NULL,
  `work_hour` int(11) DEFAULT NULL,
  `Branch_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `librarians`
--

INSERT INTO `librarians` (`Librarian_ID`, `Librarian_name`, `Contact_info`, `Job_role`, `salary`, `work_hour`, `Branch_ID`) VALUES
(173284, 'Mohammad Kabir', 175555555, 'Ordering Books', 35000, 8, 29269);

-- --------------------------------------------------------

--
-- Table structure for table `library_branches`
--

CREATE TABLE `library_branches` (
  `Branch_ID` int(11) NOT NULL,
  `Branch_address` varchar(255) DEFAULT NULL,
  `contact_info` int(15) DEFAULT NULL,
  `details` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `library_branches`
--

INSERT INTO `library_branches` (`Branch_ID`, `Branch_address`, `contact_info`, `details`) VALUES
(29269, 'Bashundhara R/A', 12000000, 'Public libaray');

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

CREATE TABLE `members` (
  `Member_ID` int(11) NOT NULL,
  `Member_name` varchar(255) DEFAULT NULL,
  `F_name` varchar(255) DEFAULT NULL,
  `M_name` varchar(255) DEFAULT NULL,
  `NID` int(50) DEFAULT NULL,
  `contact_info` int(15) DEFAULT NULL,
  `membership_status` varchar(50) DEFAULT NULL,
  `Reg_date` date DEFAULT NULL,
  `Pres_add_appt_no` int(10) DEFAULT NULL,
  `Pres_add_street` varchar(255) DEFAULT NULL,
  `Pres_add_city` varchar(255) DEFAULT NULL,
  `Per_add_appt_no` int(10) DEFAULT NULL,
  `Per_add_street` varchar(255) DEFAULT NULL,
  `Per_add_city` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`Member_ID`, `Member_name`, `F_name`, `M_name`, `NID`, `contact_info`, `membership_status`, `Reg_date`, `Pres_add_appt_no`, `Pres_add_street`, `Pres_add_city`, `Per_add_appt_no`, `Per_add_street`, `Per_add_city`) VALUES
(17381, 'Niloy', 'Noyon ahamed ', 'Rahima akter', 454664, 8734563, 'Valid', '2023-05-01', 79, 'Road no 08', 'Dhaka', 79, 'Road no 08', 'Dhaka'),
(29694, 'shakib', 'Nayem Ahamed', 'Farjan Akter', 55231856, 989910, 'Valid', '2023-12-01', 23, 'Road no.5', 'Dhaka', 23, 'Road no.5', 'Dhaka'),
(49638, 'Anas', 'Fahid Ahamed', 'Nilima Akter', 5523879, 989897, 'Valid', '2023-09-01', 69, 'Road no.6', 'Dhaka', 69, 'Road no.6', 'Dhaka'),
(241883, 'shawon', 'Abdur Rahim', 'Fatema Akter', 55231867, 999910, 'Valid', '2023-12-01', 67, 'Road no.4', 'Dhaka', 67, 'Road no.4', 'Dhaka');

-- --------------------------------------------------------

--
-- Table structure for table `others`
--

CREATE TABLE `others` (
  `Member_ID` int(11) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `others`
--

INSERT INTO `others` (`Member_ID`, `description`) VALUES
(17381, 'Temporary');

-- --------------------------------------------------------

--
-- Table structure for table `professionals`
--

CREATE TABLE `professionals` (
  `Member_ID` int(11) NOT NULL,
  `Job_type` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `professionals`
--

INSERT INTO `professionals` (`Member_ID`, `Job_type`) VALUES
(49638, 'Permanent');

-- --------------------------------------------------------

--
-- Table structure for table `publishers`
--

CREATE TABLE `publishers` (
  `publisher_name` varchar(255) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `contact_info` int(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `publishers`
--

INSERT INTO `publishers` (`publisher_name`, `location`, `contact_info`) VALUES
('Westland Publications', 'United States', 555);

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `reserved_book_ID` int(11) NOT NULL,
  `reservation_date` date DEFAULT NULL,
  `Member_ID` int(11) DEFAULT NULL,
  `Book_copy_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`reserved_book_ID`, `reservation_date`, `Member_ID`, `Book_copy_ID`) VALUES
(8074, '2023-04-06', 49638, 2410);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `ISBN` int(13) NOT NULL,
  `Member_ID` int(11) NOT NULL,
  `review_text` text DEFAULT NULL,
  `rating` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`ISBN`, `Member_ID`, `review_text`, `rating`) VALUES
(22234, 49638, 'Avarage', 3);

-- --------------------------------------------------------

--
-- Table structure for table `shelves`
--

CREATE TABLE `shelves` (
  `shelf_ID` int(11) NOT NULL,
  `shelf_location` varchar(255) DEFAULT NULL,
  `shelf_Type` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shelves`
--

INSERT INTO `shelves` (`shelf_ID`, `shelf_location`, `shelf_Type`) VALUES
(783, 'NORTHERN SIDE', 'Floting wall shelves');

-- --------------------------------------------------------

--
-- Table structure for table `stored`
--

CREATE TABLE `stored` (
  `Book_copy_ID` int(11) NOT NULL,
  `Shelf_ID` int(11) NOT NULL,
  `Branch_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stored`
--

INSERT INTO `stored` (`Book_copy_ID`, `Shelf_ID`, `Branch_ID`) VALUES
(2410, 783, 29269);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `Member_ID` int(11) NOT NULL,
  `department` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`Member_ID`, `department`) VALUES
(29694, 'CSE');

-- --------------------------------------------------------

--
-- Table structure for table `writen_language`
--

CREATE TABLE `writen_language` (
  `Language_name` varchar(255) NOT NULL,
  `Author_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `writen_language`
--

INSERT INTO `writen_language` (`Language_name`, `Author_ID`) VALUES
('English', 213456);

-- --------------------------------------------------------

--
-- Table structure for table `writes`
--

CREATE TABLE `writes` (
  `ISBN` int(13) NOT NULL,
  `Author_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `writes`
--

INSERT INTO `writes` (`ISBN`, `Author_ID`) VALUES
(22234, 213456);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`Author_ID`);

--
-- Indexes for table `au_category`
--
ALTER TABLE `au_category`
  ADD PRIMARY KEY (`Category_name`,`Author_ID`),
  ADD KEY `Author_ID` (`Author_ID`);

--
-- Indexes for table `au_published`
--
ALTER TABLE `au_published`
  ADD PRIMARY KEY (`Publisher_name`,`Author_ID`),
  ADD KEY `Author_ID` (`Author_ID`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`ISBN`),
  ADD KEY `publisher_name` (`publisher_name`);

--
-- Indexes for table `book_category`
--
ALTER TABLE `book_category`
  ADD PRIMARY KEY (`ISBN`,`Category_name`),
  ADD KEY `Category_name` (`Category_name`);

--
-- Indexes for table `book_copies`
--
ALTER TABLE `book_copies`
  ADD PRIMARY KEY (`Book_copy_ID`),
  ADD KEY `ISBN` (`ISBN`),
  ADD KEY `librarian_ID` (`librarian_ID`);

--
-- Indexes for table `book_language`
--
ALTER TABLE `book_language`
  ADD PRIMARY KEY (`ISBN`,`Language_name`),
  ADD KEY `Language_name` (`Language_name`);

--
-- Indexes for table `book_returns`
--
ALTER TABLE `book_returns`
  ADD PRIMARY KEY (`return_date`),
  ADD KEY `Book_copy_ID` (`Book_copy_ID`);

--
-- Indexes for table `borrow_return_books`
--
ALTER TABLE `borrow_return_books`
  ADD PRIMARY KEY (`Borrow_ID`),
  ADD KEY `Member_ID` (`Member_ID`),
  ADD KEY `Book_copy_ID` (`Book_copy_ID`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_name`);

--
-- Indexes for table `education`
--
ALTER TABLE `education`
  ADD PRIMARY KEY (`Member_ID`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`Member_ID`);

--
-- Indexes for table `language`
--
ALTER TABLE `language`
  ADD PRIMARY KEY (`language_name`);

--
-- Indexes for table `librarians`
--
ALTER TABLE `librarians`
  ADD PRIMARY KEY (`Librarian_ID`),
  ADD KEY `Branch_ID` (`Branch_ID`);

--
-- Indexes for table `library_branches`
--
ALTER TABLE `library_branches`
  ADD PRIMARY KEY (`Branch_ID`);

--
-- Indexes for table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`Member_ID`);

--
-- Indexes for table `others`
--
ALTER TABLE `others`
  ADD PRIMARY KEY (`Member_ID`);

--
-- Indexes for table `professionals`
--
ALTER TABLE `professionals`
  ADD PRIMARY KEY (`Member_ID`);

--
-- Indexes for table `publishers`
--
ALTER TABLE `publishers`
  ADD PRIMARY KEY (`publisher_name`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`reserved_book_ID`),
  ADD KEY `Member_ID` (`Member_ID`),
  ADD KEY `Book_copy_ID` (`Book_copy_ID`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`ISBN`,`Member_ID`),
  ADD KEY `Member_ID` (`Member_ID`);

--
-- Indexes for table `shelves`
--
ALTER TABLE `shelves`
  ADD PRIMARY KEY (`shelf_ID`);

--
-- Indexes for table `stored`
--
ALTER TABLE `stored`
  ADD PRIMARY KEY (`Book_copy_ID`,`Shelf_ID`,`Branch_ID`),
  ADD KEY `Shelf_ID` (`Shelf_ID`),
  ADD KEY `Branch_ID` (`Branch_ID`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`Member_ID`);

--
-- Indexes for table `writen_language`
--
ALTER TABLE `writen_language`
  ADD PRIMARY KEY (`Language_name`,`Author_ID`),
  ADD KEY `Author_ID` (`Author_ID`);

--
-- Indexes for table `writes`
--
ALTER TABLE `writes`
  ADD PRIMARY KEY (`ISBN`,`Author_ID`),
  ADD KEY `Author_ID` (`Author_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `au_category`
--
ALTER TABLE `au_category`
  ADD CONSTRAINT `au_category_ibfk_1` FOREIGN KEY (`Category_name`) REFERENCES `categories` (`category_name`),
  ADD CONSTRAINT `au_category_ibfk_2` FOREIGN KEY (`Author_ID`) REFERENCES `authors` (`Author_ID`);

--
-- Constraints for table `au_published`
--
ALTER TABLE `au_published`
  ADD CONSTRAINT `au_published_ibfk_1` FOREIGN KEY (`Publisher_name`) REFERENCES `publishers` (`publisher_name`),
  ADD CONSTRAINT `au_published_ibfk_2` FOREIGN KEY (`Author_ID`) REFERENCES `authors` (`Author_ID`);

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_ibfk_1` FOREIGN KEY (`publisher_name`) REFERENCES `publishers` (`publisher_name`);

--
-- Constraints for table `book_category`
--
ALTER TABLE `book_category`
  ADD CONSTRAINT `book_category_ibfk_1` FOREIGN KEY (`ISBN`) REFERENCES `books` (`ISBN`),
  ADD CONSTRAINT `book_category_ibfk_2` FOREIGN KEY (`Category_name`) REFERENCES `categories` (`category_name`);

--
-- Constraints for table `book_copies`
--
ALTER TABLE `book_copies`
  ADD CONSTRAINT `book_copies_ibfk_1` FOREIGN KEY (`ISBN`) REFERENCES `books` (`ISBN`),
  ADD CONSTRAINT `book_copies_ibfk_2` FOREIGN KEY (`librarian_ID`) REFERENCES `librarians` (`Librarian_ID`);

--
-- Constraints for table `book_language`
--
ALTER TABLE `book_language`
  ADD CONSTRAINT `book_language_ibfk_1` FOREIGN KEY (`ISBN`) REFERENCES `books` (`ISBN`),
  ADD CONSTRAINT `book_language_ibfk_2` FOREIGN KEY (`Language_name`) REFERENCES `language` (`language_name`);

--
-- Constraints for table `book_returns`
--
ALTER TABLE `book_returns`
  ADD CONSTRAINT `book_returns_ibfk_1` FOREIGN KEY (`Book_copy_ID`) REFERENCES `book_copies` (`Book_copy_ID`);

--
-- Constraints for table `borrow_return_books`
--
ALTER TABLE `borrow_return_books`
  ADD CONSTRAINT `borrow_return_books_ibfk_1` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`Member_ID`),
  ADD CONSTRAINT `borrow_return_books_ibfk_2` FOREIGN KEY (`Book_copy_ID`) REFERENCES `book_copies` (`Book_copy_ID`);

--
-- Constraints for table `education`
--
ALTER TABLE `education`
  ADD CONSTRAINT `education_ibfk_1` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`Member_ID`);

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`Member_ID`);

--
-- Constraints for table `librarians`
--
ALTER TABLE `librarians`
  ADD CONSTRAINT `librarians_ibfk_1` FOREIGN KEY (`Branch_ID`) REFERENCES `library_branches` (`Branch_ID`);

--
-- Constraints for table `others`
--
ALTER TABLE `others`
  ADD CONSTRAINT `others_ibfk_1` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`Member_ID`);

--
-- Constraints for table `professionals`
--
ALTER TABLE `professionals`
  ADD CONSTRAINT `professionals_ibfk_1` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`Member_ID`);

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`Member_ID`),
  ADD CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`Book_copy_ID`) REFERENCES `book_copies` (`Book_copy_ID`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`ISBN`) REFERENCES `books` (`ISBN`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`Member_ID`);

--
-- Constraints for table `stored`
--
ALTER TABLE `stored`
  ADD CONSTRAINT `stored_ibfk_1` FOREIGN KEY (`Book_copy_ID`) REFERENCES `book_copies` (`Book_copy_ID`),
  ADD CONSTRAINT `stored_ibfk_2` FOREIGN KEY (`Shelf_ID`) REFERENCES `shelves` (`shelf_ID`),
  ADD CONSTRAINT `stored_ibfk_3` FOREIGN KEY (`Branch_ID`) REFERENCES `library_branches` (`Branch_ID`);

--
-- Constraints for table `student`
--
ALTER TABLE `student`
  ADD CONSTRAINT `student_ibfk_1` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`Member_ID`);

--
-- Constraints for table `writen_language`
--
ALTER TABLE `writen_language`
  ADD CONSTRAINT `writen_language_ibfk_1` FOREIGN KEY (`Language_name`) REFERENCES `language` (`language_name`),
  ADD CONSTRAINT `writen_language_ibfk_2` FOREIGN KEY (`Author_ID`) REFERENCES `authors` (`Author_ID`);

--
-- Constraints for table `writes`
--
ALTER TABLE `writes`
  ADD CONSTRAINT `writes_ibfk_1` FOREIGN KEY (`ISBN`) REFERENCES `books` (`ISBN`),
  ADD CONSTRAINT `writes_ibfk_2` FOREIGN KEY (`Author_ID`) REFERENCES `authors` (`Author_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
