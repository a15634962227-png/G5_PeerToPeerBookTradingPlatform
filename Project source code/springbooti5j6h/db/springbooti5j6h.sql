-- 1) 基础环境
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE='NO_AUTO_VALUE_ON_ZERO';
UNLOCK TABLES; COMMIT; SET AUTOCOMMIT=1;

-- 2) 重建数据库
DROP DATABASE IF EXISTS `springbooti5j6h`;
CREATE DATABASE `springbooti5j6h` DEFAULT CHARACTER SET utf8mb4;
USE `springbooti5j6h`;

CREATE TABLE `aboutus` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `title` varchar(200) NOT NULL COMMENT 'Title',
  `subtitle` varchar(200) DEFAULT NULL COMMENT 'Subtitle',
  `content` longtext NOT NULL COMMENT 'Content',
  `picture1` longtext COMMENT 'Picture 1',
  `picture2` longtext COMMENT 'Picture 2',
  `picture3` longtext COMMENT 'Picture 3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='About Us';

CREATE TABLE `address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `userid` bigint(20) NOT NULL COMMENT 'Userid',
  `address` varchar(200) NOT NULL COMMENT 'Address',
  `name` varchar(200) NOT NULL COMMENT 'Consignee',
  `phone` varchar(200) NOT NULL COMMENT 'Telephone',
  `isdefault` varchar(200) NOT NULL COMMENT 'Is the default address [Yes/No]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146294920 DEFAULT CHARSET=utf8 COMMENT='address';

CREATE TABLE `cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `tablename` varchar(200) DEFAULT 'ershoushuji' COMMENT 'Goods Table Name',
  `userid` bigint(20) NOT NULL COMMENT 'Userid',
  `goodid` bigint(20) NOT NULL COMMENT 'Goods Id',
  `goodname` varchar(200) DEFAULT NULL COMMENT 'Goods Name',
  `picture` longtext COMMENT 'Picture',
  `buynumber` int(11) NOT NULL COMMENT 'Purchase Quantity',
  `price` float DEFAULT NULL COMMENT 'Unit Price',
  `discountprice` float DEFAULT NULL COMMENT 'Member Price',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146354771 DEFAULT CHARSET=utf8 COMMENT='Cart Table';

CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `name` varchar(100) NOT NULL COMMENT 'Config Name',
  `value` varchar(100) DEFAULT NULL COMMENT 'Config Value',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='Configuration Files';

CREATE TABLE `discussershoushuji` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `refid` bigint(20) NOT NULL COMMENT 'Associated table id',
  `userid` bigint(20) NOT NULL COMMENT 'Userid',
  `avatarurl` longtext COMMENT 'Avatar',
  `nickname` varchar(200) DEFAULT NULL COMMENT 'Username',
  `content` longtext NOT NULL COMMENT 'Comment Content',
  `reply` longtext COMMENT 'Reply',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146416080 DEFAULT CHARSET=utf8 COMMENT='Second-hand book review form';

CREATE TABLE `ershoushuji` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `shujibianhao` varchar(200) DEFAULT NULL COMMENT 'Book Number',
  `shujimingcheng` varchar(200) DEFAULT NULL COMMENT 'Book Title',
  `shujifengmian` longtext COMMENT 'Book Cover',
  `shujizuozhe` varchar(200) DEFAULT NULL COMMENT 'Book Author',
  `shujifenlei` varchar(200) DEFAULT NULL COMMENT 'Book Category',
  `shujijianjie` longtext COMMENT 'Book Introduction',
  `xinjiuchengdu` varchar(200) DEFAULT NULL COMMENT 'Condition',
  `chubanshe` varchar(200) DEFAULT NULL COMMENT 'Publisher',
  `shangjiariqi` date DEFAULT NULL COMMENT 'Listed Date',
  `shangjiazhanghao` varchar(200) DEFAULT NULL COMMENT 'Seller Account',
  `shangjiaxingming` varchar(200) DEFAULT NULL COMMENT 'Seller Name',
  `price` float NOT NULL COMMENT 'Price',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shujibianhao` (`shujibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146266649 DEFAULT CHARSET=utf8 COMMENT='Second-hand books';

CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `title` varchar(200) NOT NULL COMMENT 'Title',
  `introduction` longtext COMMENT 'Introduction',
  `picture` longtext NOT NULL COMMENT 'Picture',
  `content` longtext NOT NULL COMMENT 'Content',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146236734 DEFAULT CHARSET=utf8 COMMENT='Announcement Information';

CREATE TABLE `orders` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `orderid` varchar(200) NOT NULL COMMENT 'Order Number',
  `tablename` varchar(200) DEFAULT 'ershoushuji' COMMENT 'Goods Table Name',
  `userid` bigint(20) NOT NULL COMMENT 'User ID',
  `goodid` bigint(20) NOT NULL COMMENT 'Goods ID',
  `goodname` varchar(200) DEFAULT NULL COMMENT 'Goods Name',
  `picture` longtext COMMENT 'Goods Picture',
  `buynumber` int(11) NOT NULL COMMENT 'Purchase Quantity',
  `price` float NOT NULL DEFAULT '0' COMMENT 'Price',
  `discountprice` float DEFAULT '0' COMMENT 'Discount Price',
  `total` float NOT NULL DEFAULT '0' COMMENT 'Total Price',
  `discounttotal` float DEFAULT '0' COMMENT 'Discount Total Price',
  `type` int(11) DEFAULT '1' COMMENT 'Payment Type',
  `status` varchar(200) DEFAULT NULL COMMENT 'Status',
  `address` varchar(200) DEFAULT NULL COMMENT 'Address',
  `tel` varchar(200) DEFAULT NULL COMMENT 'Phone',
  `consignee` varchar(200) DEFAULT NULL COMMENT 'Consignee',
  `remark` varchar(200) DEFAULT NULL COMMENT 'Remark',
  `logistics` longtext COMMENT 'Logistics',
  PRIMARY KEY (`id`),
  UNIQUE KEY `orderid` (`orderid`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146341703 DEFAULT CHARSET=utf8 COMMENT='Orders';

CREATE TABLE `shangjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `shangjiaxingming` varchar(200) NOT NULL COMMENT 'Seller Name',
  `shangjiazhanghao` varchar(200) NOT NULL COMMENT 'Seller Account',
  `mima` varchar(200) NOT NULL COMMENT 'Password',
  `xingbie` varchar(200) DEFAULT NULL COMMENT 'Gender',
  `touxiang` longtext COMMENT 'Avatar',
  `dianhuahaoma` varchar(200) DEFAULT NULL COMMENT 'Phone Number',
  `money` float DEFAULT '0' COMMENT 'Balance',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shangjiazhanghao` (`shangjiazhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146176802 DEFAULT CHARSET=utf8 COMMENT='Seller';

CREATE TABLE `shujifenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `shujifenlei` varchar(200) NOT NULL COMMENT 'Book Category',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146193235 DEFAULT CHARSET=utf8 COMMENT='Book Category';

CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `userid` bigint(20) NOT NULL COMMENT 'User ID',
  `refid` bigint(20) DEFAULT NULL COMMENT 'Goods ID',
  `tablename` varchar(200) DEFAULT NULL COMMENT 'Table Name',
  `name` varchar(200) NOT NULL COMMENT 'Name',
  `picture` longtext NOT NULL COMMENT 'Picture',
  `type` varchar(200) DEFAULT '1' COMMENT 'Type (1: Favorite, 21: Like, 22: Dislike, 31: Auction Participation, 41: Follow)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT 'Recommendation Type',
  `remark` varchar(200) DEFAULT NULL COMMENT 'Remark',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Favorites';

CREATE TABLE `systemintro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `title` varchar(200) NOT NULL COMMENT 'Title',
  `subtitle` varchar(200) DEFAULT NULL COMMENT 'Subtitle',
  `content` longtext NOT NULL COMMENT 'Content',
  `picture1` longtext COMMENT 'Picture 1',
  `picture2` longtext COMMENT 'Picture 2',
  `picture3` longtext COMMENT 'Picture 3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='System Introduction';

CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `userid` bigint(20) NOT NULL COMMENT 'User ID',
  `username` varchar(100) NOT NULL COMMENT 'Username',
  `tablename` varchar(100) DEFAULT NULL COMMENT 'Table Name',
  `role` varchar(100) DEFAULT NULL COMMENT 'Role',
  `token` varchar(200) NOT NULL COMMENT 'Token',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Expiration Time',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='Token Table';

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `username` varchar(100) NOT NULL COMMENT 'Username',
  `password` varchar(100) NOT NULL COMMENT 'Password',
  `role` varchar(100) DEFAULT 'Admin' COMMENT 'Role',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='Users Table';

CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created Time',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT 'User Account',
  `yonghuxingming` varchar(200) NOT NULL COMMENT 'User Name',
  `mima` varchar(200) NOT NULL COMMENT 'Password',
  `xingbie` varchar(200) DEFAULT NULL COMMENT 'Gender',
  `touxiang` longtext COMMENT 'Avatar',
  `dianhuahaoma` varchar(200) DEFAULT NULL COMMENT 'Phone Number',
  `money` float DEFAULT '0' COMMENT 'Balance',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1677146146163 DEFAULT CHARSET=utf8 COMMENT='User';

INSERT INTO `aboutus` VALUES 
(1,'2025-05-23 09:53:31','关于我们','ABOUT US',
'No matter what kind of life you want, you have to strive for it. How can you know what suits you and what doesn\'t without trying some things?\nYou said you like reading and asked me to make a reading list for you. You also asked me where I had so much time to read. You said your dream career is advertising copywriting and asked me how to become a copywriter and what qualities one should possess. You said you planned to go jogging in the morning, but you always couldn\'t get out of bed the next day because of the hard work from study or work or feeling unwell. You said you have always dreamed of taking a long trip alone, but you have no money and your parents think it\'s dangerous. In fact, I\'m already tired of your empty talk. I think even if I tell you how to do it, you won\'t follow through because you don\'t do anything at all.',
'upload/aboutus_picture1.jpg','upload/aboutus_picture2.jpg','upload/aboutus_picture3.jpg');

INSERT INTO `address` VALUES (1,'2025-05-23 09:53:31',11,'3 Street, Albany, Auckland','Steve','0272223334','Yes'),(2,'2025-06-30 09:53:31',12,'5 Street, Albany, Auckland','Sam','0272223337','Yes'),(3,'2025-08-23 09:53:31',13,'2 Street, Albany, Auckland','White','0215653437','Yes'),(4,'2025-08-23 09:53:31',14,'1 Street, Albany, Auckland','Joe','0212336995','Yes'),(5,'2025-08-23 09:53:31',15,'8 Street, Albany, Auckland','Peter','0212336992','Yes'),(6,'2025-08-23 09:53:31',16,'9 Street, Albany, Auckland','Jim','0212336789','Yes'),(7,'2025-08-23 09:53:31',17,'10 Street, Albany, Auckland','Ben','0212336892','Yes'),(8,'2025-08-23 09:53:31',18,'11 Street, Albany, Auckland','Tim','0212387792','Yes'),(1677146294919,'2025-09-23 09:58:14',1677146146162,'11 Street, Albany, Auckland','111','0278982564','Yes');

INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg'),(2,'picture2','upload/picture2.jpg'),(3,'picture3','upload/1677146219448.jpg');

INSERT INTO `ershoushuji`
(`id`,`addtime`,`shujibianhao`,`shujimingcheng`,`shujifengmian`,
 `shujizuozhe`,`shujifenlei`,`shujijianjie`,`xinjiuchengdu`,
 `chubanshe`,`shangjiariqi`,`shangjiazhanghao`,`shangjiaxingming`,`price`)
VALUES
(41,'2025-05-23 09:53:31','1111111111','Book Title 1',
 'upload/ershoushuji_shujifengmian1.jpg,upload/ershoushuji_shujifengmian2.jpg,upload/ershoushuji_shujifengmian3.jpg',
 'Author 1','Category 1','Book Introduction 1','Brand New','Publisher 1','2025-08-23','Seller Account 1','Seller Name 1',99.9),
(42,'2025-05-23 09:53:31','2222222222','Book Title 2',
 'upload/ershoushuji_shujifengmian2.jpg,upload/ershoushuji_shujifengmian3.jpg,upload/ershoushuji_shujifengmian4.jpg',
 'Author 2','Category 2','Book Introduction 2','Brand New','Publisher 2','2025-08-23','Seller Account 2','Seller Name 2',99.9),
(43,'2025-05-23 09:53:31','3333333333','Book Title 3',
 'upload/ershoushuji_shujifengmian3.jpg,upload/ershoushuji_shujifengmian4.jpg,upload/ershoushuji_shujifengmian5.jpg',
 'Author 3','Category 3','Book Introduction 3','Brand New','Publisher 3','2025-08-23','Seller Account 3','Seller Name 3',99.9),
(44,'2025-05-23 09:53:31','4444444444','Book Title 4',
 'upload/ershoushuji_shujifengmian4.jpg,upload/ershoushuji_shujifengmian5.jpg,upload/ershoushuji_shujifengmian6.jpg',
 'Author 4','Category 4','Book Introduction 4','Brand New','Publisher 4','2025-08-23','Seller Account 4','Seller Name 4',99.9),
(45,'2025-05-23 09:53:31','5555555555','Book Title 5',
 'upload/ershoushuji_shujifengmian5.jpg,upload/ershoushuji_shujifengmian6.jpg,upload/ershoushuji_shujifengmian7.jpg',
 'Author 5','Category 5','Book Introduction 5','Brand New','Publisher 5','2025-08-23','Seller Account 5','Seller Name 5',99.9),
(46,'2025-05-23 09:53:31','6666666666','Book Title 6',
 'upload/ershoushuji_shujifengmian6.jpg,upload/ershoushuji_shujifengmian7.jpg,upload/ershoushuji_shujifengmian8.jpg',
 'Author 6','Category 6','Book Introduction 6','Brand New','Publisher 6','2025-08-23','Seller Account 6','Seller Name 6',99.9),
(47,'2025-05-23 09:53:31','7777777777','Book Title 7',
 'upload/ershoushuji_shujifengmian7.jpg,upload/ershoushuji_shujifengmian8.jpg,upload/ershoushuji_shujifengmian9.jpg',
 'Author 7','Category 7','Book Introduction 7','Brand New','Publisher 7','2025-08-23','Seller Account 7','Seller Name 7',99.9),
(48,'2025-05-23 09:53:31','8888888888','Book Title 8',
 'upload/ershoushuji_shujifengmian8.jpg,upload/ershoushuji_shujifengmian9.jpg,upload/ershoushuji_shujifengmian10.jpg',
 'Author 8','Category 8','Book Introduction 8','Brand New','Publisher 8','2025-08-23','Seller Account 8','Seller Name 8',99.9),
(1677146266648,'2025-08-23 09:57:45','1677145905072','Dawn Blossoms Plucked at Dusk',
 'upload/1677146249840.jpg',
 'Lu Xun','Literature',
 '<p>You say you like reading, asking me to make you a book list, then you ask me where I find so much time to read; you say you like reading, asking me to make you a book list, then you ask me where I find so much time to read; you say you like reading, asking me to make you a book list, then you ask me where I find so much time to read; you say you<img src="http://localhost:8080/springbooti5j6h/upload/1677146265067.jpeg"></p>',
 '90% New','Auckland','2025-08-23','222','222',22);

INSERT INTO `news` 
(`id`, `addtime`, `title`, `introduction`, `picture`, `content`)
VALUES
(91,'2025-08-23 09:53:31',
'If You Have a Dream, Work Hard to Achieve It',
'No matter what kind of life you want, you must strive for it. If you don\'t try more things, how will you know what you are suitable for or not? You say you like reading and ask me to make a book list for you, then ask where to find so much time to read; you say your dream job is copywriting and ask how to become a copywriter and what qualities are needed; you say you plan to jog in the morning, but always fail to get up the next day because of study, work fatigue, or feeling unwell; you say you\'ve always dreamed of a solo long trip, but you have no money and your parents think it\'s dangerous.',
'upload/news_picture1.jpg',
'<p>No matter what kind of life you want, you must strive for it. If you don\'t try more things, how will you know what you are suitable for or not?</p><p>You say you like reading and ask me to make a book list for you, then ask where to find so much time to read; you say your dream job is copywriting and ask how to become a copywriter and what qualities are needed; you say you plan to jog in the morning, but always fail to get up the next day because of study, work fatigue, or feeling unwell; you say you\'ve always dreamed of a solo long trip, but you have no money and your parents think it\'s dangerous. Honestly, I\'m tired of this just talking routine. Even if I tell you how to do it, you won\'t follow through—because you do nothing at all.</p><p>People who truly take action don\'t need others to tell them how—they are already doing it. Even if problems arise, they figure out solutions on their own, take action, or proactively seek help, rather than waiting for others to solve things for them.</p><p>First, learn to think independently. Spend some time figuring out what you like and what your dreams are. Don\'t say your dream is to travel the world just because someone else said so.</p><p>Many people claim reality ties them down, but in fact we always have many choices. The power to decide our lives has always been in our own hands—we simply lack action.</p><p>If being content with the status quo is what you want, then that choice will bring you happiness and satisfaction; if you refuse to be ordinary and choose a path of change, progress, and hard work, you will also feel joy in the pursuit. Success means living the life you truly want. The worst state is to long for a path of change and striving while continuing to live complacently—then complain about not getting the life you want.</p><p>When you genuinely like something, you are not suffering through it; because you like it, you are willing to invest time and energy, and over time, success comes naturally.</p>'
);
INSERT INTO `news` 
(`id`, `addtime`, `title`, `introduction`, `picture`, `content`)
VALUES
(92,'2025-08-23 09:53:31',
'Another Graduation Season',
'Another graduation season brings countless emotions. I still remember the day I first arrived at school: dragging a heavy suitcase in front of the huge teaching building, thinking how my future days would be spent on this unfamiliar campus. Time flies—those youthful years slipped quietly through my fingers. Memories mix in my chest like an overturned bottle of five flavors—sweetness, bitterness, sourness—all at once.',
'upload/news_picture2.jpg',
'<p>Another graduation season brings countless emotions. I still remember my first day at school: dragging a heavy suitcase in front of the large building, thinking how my days would be spent on this unfamiliar campus. Now, with time passing swiftly, those youthful years have quietly slipped away.</p><p>Memories churn like an overturned jar of flavors—sweet, sour, and bitter—rushing to my heart. I used to be a loyal participant in galas, onstage or backstage. Suddenly the role changes; it\'s hard to describe in words.</p><p>For three years I always looked forward to this wonderful season: bright sunshine, flowers in full bloom, sweet ice cream. It\'s the season of graduation. We expected a series of campus events, looked forward to wearing colorful costumes and standing under the spotlight to pour out our passion.</p><p>Mixed feelings—watching from the bank feels so different from being on the boat. I never thought what it would feel like when the farewell gala was actually for us. Does graduation really mean an end? Our juniors kindly set the theme as We Are Here, perhaps a gesture of respect and kindness.</p><p>Without rehearsals, running around, or contributing to the class or student union, I felt unsettled and used busy with work as a pretext. In fact, I was escaping—unwilling to face the loneliness after the glamour fades. In the senior year everyone parts ways; it\'s hard to gather the whole class. Some rushed back just to reunite. We greeted each other like before, joking and teasing, as if we had returned to that pure and beautiful time.</p><p>Watching the lively juniors on stage with clear eyes and light steps, infecting everyone with their energy—I know I shouldn\'t envy them or lament the lost youth. We once had it too. Every stage of life is beautiful: youth has vitality; maturity has its charm. Calmness and grace are the precious gifts of time.</p>'
),

(93,'2025-08-23 09:53:31',
'On the Road of Setbacks, Keep Perseverance in Your Heart',
'Looking back, have you ever found that you once fell here? Looking back, have you noticed you kept repeating without ever getting up? Now let’s look forward—those golden arcs are either traces of meteors or paths of successful operation. Will you hoist your sails today and let happiness knock?',
'upload/news_picture3.jpg',
'<p>Looking back, did you ever fall here? Looking back, did you notice repeating the same steps without ever rising? Now, face forward. Those golden arcs are the traces of meteors or the tracks of success. Will you set sail today and let happiness knock?</p><p>The morning sun shines on the earth. The universe gives it magical colors. Nature bathes in spring light; the world is brilliant; birds sing; rivers flow softly, composing a peaceful mountain tune.</p><p>When mocked, when stumbling again and again, when torrents crash into rocks, we must choose the thorny road that brings rain but ends with a rainbow. After storms, we grow confident and happiness follows.</p><p>Sima Qian suffered humiliation yet wrote the Records of the Grand Historian in prison. As a historian, he neither flattered the powerful nor condemned the weak. While holding to his principles, he faced obstruction, seemingly unable to choose his own path. Still, he persevered. At last his masterpiece was born, a gift to later generations. Perhaps when he finished, he smiled—for nothing is happier than realizing a dream…</p><p>As the poem says, A time will come to ride the wind and cleave the waves. Walk bravely along the seemingly perilous road; after tilling the soil, you\'ll find another world. That is the blend of hardship and joy.</p><p>In this diverse society we often see perseverance and confidence, yet there are those who always hide when storms come, never understanding that hardship is also a kind of training. In dark corners they cry alone, seeing no hope.</p><p>We cannot sink there. Be like the petrel flying proudly over the vast sea—nothing can stop you; everything can be joyful.</p>'
),

(94,'2025-08-23 09:53:31',
'Setbacks Are the Beginning of Another Life',
'When you meet setbacks or failure, do you see failure or opportunity? Setbacks are a path everyone must travel to grow. You cannot choose to have them or not.',
'upload/news_picture4.jpg',
'<p>When you encounter setbacks or failure, do you see failure or opportunity?</p><p>Setbacks are part of growth for everyone. You cannot simply choose to have them or not. A saying goes: if you want to avoid suffering all your life, you must be a god or a corpse. This shows setbacks accompany life and no one can escape.</p><p>From ancient to modern times, everyone faces difficulties. Only by adapting can we turn danger into safety and even defeat into victory.</p><p>For many, the most painful experience is losing a loved one; next is losing a job. Those who can withstand trials will not panic even if fired—they learn to face it.</p><p>A blessing in disguise. Not every step in life leads directly to success—that is the meaning of pursuit. People differ in tolerance: some become resilient after repeated frustrations; others collapse after small setbacks. Setback is subjective—because goals and standards differ.</p><p>View everything with an ordinary mind. Do not cling too tightly to ups and downs. Letting go of ego is a high realm.</p><p>Difficulties are tests. A sword needs grinding to be sharp; jade needs polishing to shine. We should reduce setbacks caused by ourselves, and when pain comes, resolve it and strive for happiness. Pain and setbacks are dual: unavoidable yet also a motivation toward success. The force that drives us forward is not only the desire for success, but also the struggle to be free from pain.</p>'
),

(95,'2025-08-23 09:53:31',
'Believe There Is No Tomorrow You Can’t Reach',
'If you have a dream, work for it. In this life, if you don’t bravely try now, you may never get another chance. Believe—there is always a tomorrow you can reach.',
'upload/news_picture5.jpg',
'<p>If you have a dream, work for it. If you don\'t bravely try now, you may never get another chance. Believe—there is always a tomorrow you can reach. Don\'t be defeated by fate; make yourself stronger.</p><p>Perhaps you are walking alone in a strange city with no belonging, or while dining with friends a sudden loneliness crosses your mind.</p><p>Whether you are struggling to memorize words in the library but can\'t focus, or you are lost and don\'t know which way to go…</p><p>Whether you are trying to chase your dream but feel no closer, or you have gradually lost sight of your dream…</p><p>Believe—there is no unreachable tomorrow.</p>'
),

(96,'2025-08-23 09:53:31',
'Leaving Is Painful and Courageous—Also a Test and a New Start',
'Endless is the sorrow of parting; thoughts wander to the ends of the earth. When parting approaches, when facing friends as close as brothers, I am speechless—saying goodbye is hard.',
'upload/news_picture6.jpg',
'<p>Endless is the sorrow of parting; thoughts wander far. When parting approaches and we face friends like brothers, when we face the sincere friendship that four years has forged, I\'m speechless. Looking back on our years together, I\'m grateful for everyone\'s support. Though reluctant, the steps of farewell will not stop. Parting is painful, but it is also the beginning of entering society and a new environment. I hope everyone sets a new starting point in future work—persevere and move toward higher goals, because the best things in life are always ahead!</p>'
),

(97,'2025-08-23 09:53:31',
'Leaving Is Not Necessarily Painful',
'Endless is the sorrow of parting; thoughts wander to the ends of the earth. Though reluctant, the steps of farewell do not stop.',
'upload/news_picture7.jpg',
'<p>Endless is the sorrow of parting; thoughts wander far. When parting approaches and we face friends like brothers, when we face the sincere friendship that four years has forged, I am speechless. Though reluctant, the steps of farewell do not stop. Parting is painful, but it is also the beginning of entering society and a new field. I hope everyone can set a new starting point and keep striving for higher goals, because the best things in life are always ahead!</p>'
),

(98,'2025-08-23 09:53:31',
'Only Perseverance Leads to Success',
'Looking back, did you ever find you once fell here? Looking back, did you notice repeating again and again without rising?',
'upload/news_picture8.jpg',
'<p>Looking back, did you find you once fell here? Looking back, did you notice repeating without rising? Now look forward—the golden arcs are meteors’ traces or tracks of success. Will you set sail and let happiness knock?</p>'
),

(1677146236733,'2025-08-23 09:57:15',
'Announcement',
'You say you like reading and ask me to make a book list for you, yet you ask where to find so much time to read; you say…',
'upload/1677146227823.jpg',
'<p>You say you like reading and ask me to make a book list for you, then ask where to find so much time to read; you say you like reading and ask me to make a book list… <img src="http://localhost:8080/springbooti5j6h/upload/1677146234979.jpeg"></p>'
);

INSERT INTO `orders` VALUES 
(1677146303465,'2023-02-23 09:58:22','2023223175242645','ershoushuji',1677146146162,1677146266648,'Dawn Blossoms Plucked at Dusk','upload/1677146249840.jpg',1,22,22,22,22,1,'Unpaid','Auckland','13613613666','111','',NULL),
(1677146323791,'2023-02-23 09:58:43','202322317533227','ershoushuji',1677146146162,1677146266648,'Dawn Blossoms Plucked at Dusk','upload/1677146249840.jpg',1,22,22,22,22,1,'Completed','Auckland','13613613666','111','Ship ASAP',NULL),
(1677146341702,'2023-02-23 09:59:01','2023223175321828','ershoushuji',1677146146162,1677146266648,'Dawn Blossoms Plucked at Dusk','upload/1677146249840.jpg',2,22,22,44,44,1,'Refunded','Auckland','13613613666','111','',NULL);

INSERT INTO `shangjia` VALUES 
(21,'2025-08-23 09:53:31','Seller Name 1','Seller Account 1','123456','Male','upload/shangjia_touxiang1.jpg','13823888881',200),
(22,'2025-08-23 09:53:31','Seller Name 2','Seller Account 2','123456','Male','upload/shangjia_touxiang2.jpg','13823888882',200),
(23,'2025-08-23 09:53:31','Seller Name 3','Seller Account 3','123456','Male','upload/shangjia_touxiang3.jpg','13823888883',200),
(24,'2025-08-23 09:53:31','Seller Name 4','Seller Account 4','123456','Male','upload/shangjia_touxiang4.jpg','13823888884',200),
(25,'2025-08-23 09:53:31','Seller Name 5','Seller Account 5','123456','Male','upload/shangjia_touxiang5.jpg','13823888885',200),
(26,'2025-08-23 09:53:31','Seller Name 6','Seller Account 6','123456','Male','upload/shangjia_touxiang6.jpg','13823888886',200),
(27,'2025-08-23 09:53:31','Seller Name 7','Seller Account 7','123456','Male','upload/shangjia_touxiang7.jpg','13823888887',200),
(28,'2025-08-23 09:53:31','Seller Name 8','Seller Account 8','123456','Male','upload/shangjia_touxiang8.jpg','13823888888',200),
(1677146176801,'2025-08-23 09:56:16','222','222','222','Male','upload/1677146173221.jpg','13513513555',0);

INSERT INTO `shujifenlei` VALUES
(31,'2025-08-23 09:53:31','Book Category 1'),
(32,'2025-08-23 09:53:31','Book Category 2'),
(33,'2025-08-23 09:53:31','Book Category 3'),
(34,'2025-08-23 09:53:31','Book Category 4'),
(35,'2025-08-23 09:53:31','Book Category 5'),
(36,'2025-08-23 09:53:31','Book Category 6'),
(37,'2025-08-23 09:53:31','Book Category 7'),
(38,'2025-08-23 09:53:31','Book Category 8'),
(1677146193234,'2025-08-23 09:56:32','Literature');

INSERT INTO systemintro VALUES 
(1,'2025-08-23 09:53:31',
'System Introduction',
'SYSTEM INTRODUCTION',
'When you encounter setbacks or failures, do you see failure or opportunity? Setbacks are a path everyone must go through for growth. They are not something you can choose to have or not. As a famous saying goes: if you want to live a life free of suffering, you must be either a god or a corpse. This vividly shows that setbacks accompany life, and no one can escape them. Throughout history, from emperors to commoners, everyone has faced difficulties. Only by adapting can people turn danger into safety, and even turn defeat into victory. For most people, the most painful experience in life is losing a loved one, followed by losing a job. In fact, those who can withstand trials will not panic even if they are fired—they learn to face challenges calmly.',
'upload/systemintro_picture1.jpg',
'upload/systemintro_picture2.jpg',
'upload/systemintro_picture3.jpg');

INSERT INTO `token` VALUES
(1,1677146146162,'111','yonghu','User','3zb0ln4iwx0h16ks5mlln1h9fmvmg4br','2025-08-23 09:55:50','2025-08-23 10:59:38'),
(2,1,'admin','users','Admin','x2fnnhrfxbwrzbqyfxu9uikzcwm1dfys','2025-08-23 09:56:22','2025-08-23 11:00:34'),
(3,1677146176801,'222','shangjia','Admin','2otc4pdllitnh8a4v815i8cz1dy1xr2m','2025-08-23 09:57:22','2025-08-23 11:00:22');

INSERT INTO `users` VALUES 
(1,'admin','admin','Admin','2025-08-23 09:53:31');

INSERT INTO `yonghu` VALUES
(11,'2025-08-23 09:53:31','UserAccount1','UserName1','123456','Male','upload/yonghu_touxiang1.jpg','13823888881',200),
(12,'2025-08-23 09:53:31','UserAccount2','UserName2','123456','Male','upload/yonghu_touxiang2.jpg','13823888882',200),
(13,'2025-08-23 09:53:31','UserAccount3','UserName3','123456','Male','upload/yonghu_touxiang3.jpg','13823888883',200),
(14,'2025-08-23 09:53:31','UserAccount4','UserName4','123456','Male','upload/yonghu_touxiang4.jpg','13823888884',200),
(15,'2025-08-23 09:53:31','UserAccount5','UserName5','123456','Male','upload/yonghu_touxiang5.jpg','13823888885',200),
(16,'2025-08-23 09:53:31','UserAccount6','UserName6','123456','Male','upload/yonghu_touxiang6.jpg','13823888886',200),
(17,'2025-08-23 09:53:31','UserAccount7','UserName7','123456','Male','upload/yonghu_touxiang7.jpg','13823888887',200),
(18,'2025-08-23 09:53:31','UserAccount8','UserName8','123456','Male','upload/yonghu_touxiang8.jpg','13823888888',200),
(1677146146162,'2025-08-23 09:55:46','111','111','111','Male','upload/1677146141368.jpg','13513513555',478);
