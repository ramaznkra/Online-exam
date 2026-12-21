-- Empty schema for a new database. No accounts or exam records.
SET NAMES utf8mb4;

CREATE TABLE `logs` (
  `id` int(150) NOT NULL,
  `std_id` int(123) NOT NULL,
  `name` varchar(50) NOT NULL,
  `surname` varchar(50) NOT NULL,
  `paper_id` int(20) NOT NULL,
  `status` varchar(150) NOT NULL,
  `eyes_movement` varchar(200) NOT NULL,
  `phone_detected` varchar(100) NOT NULL,
  `person_detected` varchar(100) NOT NULL,
  `img_log` varchar(189) NOT NULL,
  `date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

CREATE TABLE `papers` (
  `paper_id` int(11) NOT NULL,
  `paper_name` varchar(55) NOT NULL,
  `min_pass_score` int(3) NOT NULL,
  `mark_per_question` int(3) NOT NULL,
  `paper_duration` int(11) NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `category` varchar(20) NOT NULL,
  `questions` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `questions` (
  `question_id` int(11) NOT NULL,
  `question` varchar(10000) NOT NULL,
  `answer1` varchar(255) NOT NULL,
  `answer2` varchar(255) NOT NULL,
  `answer3` varchar(255) NOT NULL,
  `answer4` varchar(255) NOT NULL,
  `answer5` varchar(255) NOT NULL,
  `correct_answer` int(11) NOT NULL,
  `category` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `questions_answers` (
  `Id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `surname` varchar(50) NOT NULL,
  `paper_id` int(11) NOT NULL,
  `paper_name` varchar(50) NOT NULL,
  `s_id` int(11) NOT NULL,
  `s_questions` varchar(1000) NOT NULL,
  `answers` varchar(20) NOT NULL,
  `answer_key` varchar(20) NOT NULL,
  `s_status` varchar(20) NOT NULL,
  `instance` varchar(20) NOT NULL,
  `mark` int(10) NOT NULL,
  `category` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `TC_no` varchar(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `surname` varchar(50) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `second_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `image` mediumtext NOT NULL,
  `category` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `papers`
  ADD PRIMARY KEY (`paper_id`);

ALTER TABLE `questions`
  ADD PRIMARY KEY (`question_id`);

ALTER TABLE `questions_answers`
  ADD PRIMARY KEY (`Id`);

ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `TC_no` (`TC_no`);

ALTER TABLE `logs`
  MODIFY `id` int(150) NOT NULL AUTO_INCREMENT;

ALTER TABLE `papers`
  MODIFY `paper_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `questions`
  MODIFY `question_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `questions_answers`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
