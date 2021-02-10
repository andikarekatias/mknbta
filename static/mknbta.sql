-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 10, 2021 at 11:15 AM
-- Server version: 10.4.6-MariaDB
-- PHP Version: 7.3.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mknbta`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `auth_group`
--

INSERT INTO `auth_group` (`id`, `name`) VALUES
(1, 'admin'),
(2, 'editor');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add category', 7, 'add_category'),
(26, 'Can change category', 7, 'change_category'),
(27, 'Can delete category', 7, 'delete_category'),
(28, 'Can view category', 7, 'view_category'),
(29, 'Can add posts', 8, 'add_posts'),
(30, 'Can change posts', 8, 'change_posts'),
(31, 'Can delete posts', 8, 'delete_posts'),
(32, 'Can view posts', 8, 'view_posts'),
(33, 'Can add gnb result', 9, 'add_gnbresult'),
(34, 'Can change gnb result', 9, 'change_gnbresult'),
(35, 'Can delete gnb result', 9, 'delete_gnbresult'),
(36, 'Can view gnb result', 9, 'view_gnbresult'),
(37, 'Can add mk test', 10, 'add_mktest'),
(38, 'Can change mk test', 10, 'change_mktest'),
(39, 'Can delete mk test', 10, 'delete_mktest'),
(40, 'Can view mk test', 10, 'view_mktest'),
(41, 'Can add mk train', 11, 'add_mktrain'),
(42, 'Can change mk train', 11, 'change_mktrain'),
(43, 'Can delete mk train', 11, 'delete_mktrain'),
(44, 'Can view mk train', 11, 'view_mktrain');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$216000$3MEZpyhmLXQ6$6/ftLOssEcGpxheaTPxz/zcazHSMFsPbkevgQzbOOPA=', '2021-02-06 17:21:50.831026', 1, 'admin', '', '', 'redaksi@mediakepri.co.id', 1, 1, '2020-09-27 12:35:38.000000'),
(8, 'pbkdf2_sha256$216000$2UaPL61FWgDt$78bOFYmoXrhJNv9g7Hn01aRJ+T7HyZqqC4KJBfOu9E8=', '2021-02-10 15:14:32.123028', 0, 'andika', 'andika', 'rekatias', 'andika.rekatias@hotmail.com', 0, 1, '2020-10-06 16:31:36.000000');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `auth_user_groups`
--

INSERT INTO `auth_user_groups` (`id`, `user_id`, `group_id`) VALUES
(1, 1, 1),
(2, 8, 2);

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_category`
--

CREATE TABLE `dashboard_category` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dashboard_category`
--

INSERT INTO `dashboard_category` (`id`, `name`) VALUES
(1, 'kepri'),
(2, 'tanjungpinang'),
(3, 'batam'),
(4, 'bintan'),
(5, 'karimun'),
(6, 'natuna'),
(7, 'lingga'),
(8, 'anambas'),
(11, 'inhil'),
(12, 'bengkalis'),
(13, 'dprd bengkalis'),
(15, 'peristiwa'),
(16, 'raun wak'),
(18, 'opini'),
(19, 'advetorial'),
(20, 'media foto'),
(21, 'rilis'),
(23, 'tokoh'),
(24, 'hari ini sejarah'),
(25, 'inspirasi'),
(26, 'aok'),
(27, 'bakti tni polri'),
(28, 'ekonomi politik'),
(29, 'pendidikan kesehatan'),
(50, 'teknologi'),
(58, 'pariwisata'),
(66, 'hiburan'),
(71, 'olahraga'),
(76, 'internasional');

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_gnbresult`
--

CREATE TABLE `dashboard_gnbresult` (
  `id` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `post` longtext NOT NULL,
  `date_created` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_mktest`
--

CREATE TABLE `dashboard_mktest` (
  `id` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `post` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dashboard_mktest`
--

INSERT INTO `dashboard_mktest` (`id`, `category`, `post`) VALUES
(1, 'kepri', 'Penjabat Sementara (Pjs) Gubernur Kepri, Bahtiar Baharuddin menerima kunjungan silaturahmi sekaligus audensi dengan Komisi Penyiaran Indonesia (KPI) Provinsi Kepri di ruang kerja, Kantor Gubernur, Dompak, Tanjungpinang, Jumat, 16 Oktober 2020.\r\n\r\nMengawali audensi, Bahtiar sedikit bercerita tentang pengalaman kerjanya, jabatan terakhir sebelum menjadi Dirjen Polpum adalah Kapuspen. Maka Bahtiar sedikit banyak tahu ruang lingkup dari KPI dan unsur lainnya yang sama.\r\n\r\nMenurut Bahtiar keberadaan KPI menjadi salah satu unsur vital, sebagai lembaga pengawas yang dapat meluruskan informasi kepada publik agar tidak disalahgunakan.\r\n\r\n“Maka peran KPI sangat vital dalam menjaga berbagai informasi yang beredar di masyarakat agar tetap sesuai fakta dan tidak menyesatkan,” kata Bahtiar.\r\n\r\nApalagi di era keterbukaan informasi publik seiring melajunya dengan pesat teknologi informasi di zaman modern. Tentu beragam informasi harus benar-benar dapat dipertanggungjawabkan kebenarannya.\r\n\r\nBahtiar pun memberikan apresiasi kepada KPI Provinsi Kepri yang dalam segala keterbatasan yang ada tetap bekerja profesional dalam mengawal penyiaran yang ada di Kepri.\r\n\r\n“Kita Pemda juga akan terus mendorong untuk bersama membangun kelembagaan KPI, dalam perjalannya pun semua harus tetap berkolaborasi baik kelembagaan bersama Dinas Kominfo dan pengawasan beragam konten dengan Biro Humas dalam mencegah terjadinya konflik karna informasi yang salah,” lanjutnya.\r\n\r\nSementara itu, Ketua KPI Provinsi Kepri Henky Mohari mengatakan bahwa pihaknya hingga saat ini terus intens melakukan pelayanan terhadap masyarakat terkait pengawasan penyiaran.\r\n\r\nApalagi di tengah pandemi Covid-19 yang hingga kini masih melanda, program-program penyiaran terkait Pilkada pun juga terus di pantau.\r\n\r\n“Meskipun masih mengandalkan laporan dari masyarakat, masih stimulan menggunakan digital dan analog tapi kami tetap bekerja semaksimal mungkin,” katanya.\r\n\r\nKepastian hukum tentang kedudukan kelembagaan juga menjadi perhatian KPI dan Pemprov Kepri, kedepan akan didiskusikan ke tahap lebih lanjut terkait kepastian tersebut.\r\n\r\nHadir dalam audensi tersebut Plh. Asisten Pemerintahan Sardison, Kadis Kominfo Zulhendri, Plt. Kabiro Humas, Protokol dan Penghubung Zulkifli, Jajaran KPI Kepri seperti Korbid Isi Siaran M Rofik, Korbid Kelembagaan Tito Suwarni, dan Korbid PS2P Sahat Saragi.\r\n'),
(2, 'tanjungpinang', 'Komandan Pangkalan Utama TNI Angkatan Laut (Danlantamal) IV Tanjugpinang Laksamana Pertama TNI Indarto Budiarto, bersama Pjs Gubernur Provinsi Kepri Bahtiar dan pejabat Forkopimda Provinsi Kepri hadiri acara Puncak Peringatan ke-92 Sumpah Pemuda secara virtual yang berlangsung di Gedung Daerah Jl. S.M. Amin No 1 Tanjungpinang Kepulauan Riau, Rabu, 28 Oktober 2020.\r\n\r\nKegiatan upacara virtual tersebut dilaksanakan oleh Pemerintah Daerah diseluruh Indonesia dengan melibatkan Forkopimda dan instansi terkait, sementara itu upacara virtual terpusat di Istana Negara Jakarta dimana Presiden RI Joko Widodo sebagai Inspektur Upacara (Irup).\r\n\r\nDalam amanatnya Presiden RI mengatakan “Sumpah Pemuda justru membawa energi posititf, yang menyatukan persaingan dan perbedan tidak harus membuat kita melupakan adanya masalah-masalah bersama, kepentingan-kepentingan bersama maupun tujuan-tujuan bersama, semuanya dapat diselesaikan dengan cara bersatu dan bekerja sama”, tuturnya.\r\n\r\nLebih jauh dikatakan “Bersatu dan bekerjasama adalah kunci untuk mencapai Indonesia Maju, menjadi Indonesia tidak cukup hanya dengan menjadi bagian dari wilayah Indonesia, kita harus bekerjasama untuk merawat Indonesian. Kita harus saling membantu menjaga semangat solidaritas tidak ada Jawa, tidak ada Sumatra, tidak ada Sulawesi, tidak ada Kalimantan, tidak ada Papua yang ada adalah saudara sebangsa dan setanah air”, tegasnya.'),
(3, 'batam', 'Masih ingat nama Simpang Jam? Nama ini terus disebut saat orang berada di flyover Laluan Madani. Iya, jembatan layang dengan kemegahannya sekarang ini, dulunya hanya simpang empat yang memiliki tugu jam, hingga kemudian familiar disebut Simpang Jam.\r\n\r\nHilangnya tugu jam tersebut, terjadi seiring pembangunan jalan dan kawasan di Batam dalam beberapa tahun terakhir. Tujuannya, meningkatkan infrastruktur jalan agar lebih baik lagi.\r\n\r\nSetelah pembangunan itu usai, sejumlah ikon Batam tersebut mulai dikumpulkan lagi untuk mengenang Batam dulu dan kini.\r\n\r\nPemerintah Kota (Pemko) Batam melalui Dinas Kebudayaan dan Pariwisata (Disbudpar) Kota Batam dalam beberapa bulan terakhir terus menelusuri pihak yang menyimpan jam tersebut. Hingga akhirnya, jam yang menjadi ikon Batam tersebut bisa didapat.\r\n\r\n“Sekarang kita simpan di Museum Raja Ali Haji,” ujar Kepala Disbudpar Batam, Ardiwinata, Kamis, 29 Oktober 2020.\r\n\r\nMenurut Ardi, jam yang berjumlah empat unit itu didapatkan dari kontraktor yang mengerjakan pembangunan jalan layang tersebut, PT PP (Persero) Tbk. Setelah diserahkan, jam tersebut bakal bisa dinikmati masyarakat ketika ditampilkan di Museum Raja Ali Haji.\r\n\r\nArdi mengatakan, di museum kebanggan Batam tersebut, ada beragam kategori benda peninggalan sejarah. Salah satunya, Kategori Infrastruktur Batam, yang akan disandingkan dengan benda-benda lain peninggalan sejarah kejayaan Melayu dan sebagainya. Adapun, segmen infrastruktur ini akan menceritakan bagaimana Batam yang dulunya kota administratif, hingga menjadi kota seperti sekarang ini.\r\n\r\n“Ini upaya kita mengabadikan Batam dulu dan kini, salah satunya melalui Jam yang berada di Simpang Jam,” kata mantan Kepala Bagian (Kabag) Humas Setdako Batam tersebut.\r\n\r\nIa menilai, Jam tersebut sangat dikenal di kalangan warga Batam. Ia berharap, jam ini nantinya menjadi daya tarik tersendiri bagi warga Batam untuk mengunjungi museum yang berada di Dataran Engku Putri tersebut.\r\n\r\n“Kita masih terus mengumpulkan barang-barang bersejarah di Batam,” ujarnya.\r\n\r\nArdi mengaku, museum bekas Astaka MTQ itu masih terus diperbaiki dan dalam waktu dekat akan diresmikan dan dibuka untuk umum. Selain itu, beberapa koleksi masih dalam pengumpulan oleh tim.\r\n\r\n“Rencana kita buka Desember. Tapi, beberapa rombongan dan pengunjung sudah ada yang melihat-lihat isi museum,” kata dia.\r\n\r\nDatangkan Cogan Asli\r\n\r\nMenjelang Museum Raja Ali Haji dibuka secara umum, Disbudpar Batam akan mendatangkan cogan asli, yang merupakan regalia atau simbol kebesaran dari Kerajaan Riau-Lingga, Johor, Pahang yang tersimpan di Museum Nasional. Ia mengaku, cogan tersebut hanya satu-satunya yang tersisa.\r\n\r\n“Dulunya cogan tersebut hanya dikeluarkan saat penabalan para raja. Kita ingin, saat museum Raja Ali Haji diresmikan, cogan tersebut bisa dibawa ke Batam,” ujar Ardi.\r\n\r\nSelain saat peresmian, barang yang sangat bersejarah tersebut akan dipamerkan di museum Raja Ali Haji dalam beberapa waktu sebelum dikembalikan lagi ke Museum Nasional.\r\n\r\n“Sekarang kita hanya punya replikanya yang sudah terpasang di depan Museum Raja Ali Haji,” kata Ardi.\r\n\r\nIa berharap, keberadaan museum ini nantinya dapat menjadi media pembelajaran khususnya bidang sejarah di Batam. Selain itu, menjadi daya tarik wisatawan untuk mengunjungi kota yang bertetangga dengan Singapura dan Malaysia ini.\r\n\r\n“Beberapa sejarah ada kaitannya dengan negara tetangga. Bahkan akan ada tokoh-tokoh bersejarah wilayah serumpun Melayu ini,” ujarnya.'),
(4, 'bintan', 'Menghadapi masa pandemi yang mengikis setiap sektor, ketersediaan pangan di setiap Daerah menjadi hal yang sangat harus mendapat perhatian. Salah satunya yang coba dilakukan oleh Pjs Bupati Bintan Buralimar saat meninjau langsung Kantor Dinas Ketahanan Pangan dan Pertanian Kabupaten Bintan, Kamis, 1 Oktober 2020.\r\n\r\nKadis Ketahanan Pangan dan Pertanian Bintan Khairul menyebutkan hingga saat ini ketersediaan pangan di Bintan dapat mencukupi hingga beberapa bulan ke depan. Selain itu, sektor pertanian yang ada pun mampu menjadi pemasok bagi kebutuhan pangan masyarakat.\r\n\r\nTerkait hal itu, Buralimar langsung melihat Balai Benih Kabupaten (BBK) yang memiliki lahan hampir 4 hektare dengan variasi tanaman yang beragam. Salak Sari Intan, salah satu varietas unggulan dan telah mendapat sertifikasi sebagai verietas asli Bimtan menjadi lahan pertama yang dikunjungi Buralimar.\r\n\r\n“Ini sangat menarik, Bintan punya banyak verietas yang telah terdaftar secara nasional. Salak Sari Intan salah satunya, ini tidak kalah dengan salak di daerah lainnya” sebutnya.\r\n\r\nHal menarik lainnya yang diungkapkan Buralimar, perkebunan salak ini bahkan mempunyai nilai ekonomis dan nilai edukasi. Perkebunan ini bisa dijadikan destinasi agrowisata bagi wisatawan dan menjadi edukasi bagi anak-anak. Selain itu, potensi perkebunan ini bisa dimanfaatkan untuk masyarakat dalam memulihkan keadaan ekonomi di masa pandemi.\r\n\r\n“Masyarakat bisa jadikan ini untuk recovery economy (memulihkan ekonomi). Ada yang punya lahan, ada bibit yang disediakan, pekerjakan masyarakat sekitar dan dibina langsung oleh ahlinya” tutupnya.'),
(5, 'karimun', 'Tenaga medis menjadi garda terdepan dalam menghadapi wabah COVID-19 atau virus corona di Indonesia. Di setiap Kabupaten dan Kota, tenaga medis tak hanya berjuang melawan virus yang menyerang sistem pernapasan tersebut, tetapi rela berkorban waktu dan tenaga untuk warga yang harus dirawat.\r\n\r\nMenanggapi hal itu, Pemerintah Kabupaten Karimun berharap masyarakat dapat terus memberikan dukungan kepada tenaga medis yang hingga saat ini terus berjuang untuk memutus rantai penyebaran pasien COVID-19.\r\n\r\nHarapan itu disampaikan menyusul salah seorang tenaga medis di RSUD Muhammad Sani Karimun dinyatakan terpapar COVID-19, Jumat, 2 Oktober 2020 kemarin.\r\n\r\n“Dukungan dari masyarakat sangat diharapkan saat ini, karena tanpa dukungan itu, perjuangan tenaga medis untuk memutus mata rantai penyebaran Covid-19 tentu menjadi sia-sia,” ujar Kepala Dinas Kesehatan Karimun, Rachmadi, dikutip dari kabarbatam.com Sabtu, 3 Oktober 2020.\r\n\r\nLanjutnya, meski terpaparnya salah seorang tenaga medis itu membuat ratusan orang di Rumah Sakit Rujukan COVID-19 di Karimun tersebut harus di lakukan pengambilan swab.\r\n\r\nPihaknya juga memutuskan untuk menutup sementara pelayanan Instalasi Gawat Darurat (IGD). Ia berharap agar masyarakat tidak panik mengenai hal itu.\r\n\r\n“Masyarakat kami harapkan tidak panik, kita sudah berupaya untuk mencegah penyebarannya seperti menutup sementara pelayanan IGD dan mensterilkan seluruh ruangan Rumah Sakit,” kata Rachmadi.\r\n\r\nLebih lanjut, sebanyak 115 sampel swab orang yang kontak erat dengan pasien positif di Karimun termasuk tenaga medis sudah dikirim ke BTKL-PP Kota Batam.\r\n\r\nJuru bicara tim gugus tugas COVID-19 Karimun ini mengungkapkan pihaknya akan langsung menindaklanjuti hasil tersebut agar pelayanan ke masyarakat di RSUD Muhammad Sani Karimun dapat normal kembali.\r\n\r\n“Kami meminta BTKL- PP Batam untuk memprioritaskan sampel swab kita dan jika ada hasil yang keluar positif langsung kita isolasi dan jika hasilnya negatif nantinya harus kembali bekerja,” ungkap Rachmadi.\r\n\r\nTerakhir, Rachmadi mengimbau kepada masyarakat Karimun agar terus mematuhi protokol kesehatan pencegahan COVID-19.\r\n\r\nKemudian, mengingat mobilitas masyarakat keluar masuk bahkan dari zona merah, ia juga mengharapkan agar masyarakat dapat meminimalisir bepergian ke luar daerah jika tidak penting.\r\n\r\n“Penanganan COVID-19 di Karimun masih terkendali, tapi kita tetap mengimbau masyarakat terus mematuhi protokol kesehatan seperti menggunakan masker, rajin mencuci tangan serta jaga jarak. Kemudian, jangan bepergian ke luar daerah jika dirasa memang tidak terlalu perlu,” pungkasnya.\r\n\r\nDiketahui, saat ini Kabupaten Karimun telah mencatatkan 44 kasus Covid-19 selama 7 bulan terakhir.\r\n\r\nDengan rincian, 1 pasien positif meninggal dunia, 6 pasien yang masih dinyatakan positif sedang menjalani isolasi di RSUD Muhammad Sani Karimun dan 37 pasien sudah dinyatakan sembuh dari virus tersebut.'),
(6, 'natuna', 'Wakil Bupati Natuna, Ngesti Yuni Suprapti membuka secara resmi acara Musyawarah Daerah (Musda) X Lembaga Pengembangan Tilawatil Qur’an (LPTQ) Kabupaten Natuna, yang dilaksanakan di Gedung Asrama Haji, Komplek Natuna Gerbang Utaraku, Ranai, senin (19/10) siang.\r\n\r\nNgesti yang juga Ketua LPTQ Kabupaten Natuna menyampaikan, bahwa pandemic covid-19 telah merubah sebagian besar tatanan kehidupan serta program pembangunan.\r\n\r\n” LPTQ juga merasakan dampaknya, dimana berbagai agenda baik ditingkat Kecamatan maupun Kabupaten, harus dibatalkan, seperti pelaksanaan MTQ Tingkat Kabupaten Natuna yang tahun ini seharusnya digelar di Kecamatan Pulau Tiga,” ungkap Ngesti.\r\n\r\nMenurutnya, hal ini seharusnya tidak membuat patah semangat, melainkan harus lebih lebih kreatif, menyesuaikan diri dengan memanfaatkan berbagai teknologi yang ada, sehingga beberapa kegiatan dapat dilaksanakan dengan mengikuti protokol kesehatan yang berlaku.\r\n\r\nAtas nama Pemerintah Daerah, Ngesti juga menyampaikan apresiasi kepada pengurus LPTQ Kabupaten Natuna, karena dengan segala keterbatasan anggaran operasional tahun ini, Natuna masih dapat mengirim peserta MTQ Tingkat Provinsi yang baru saja digelar di Tanjungpinang, dan masih dapat meraih beberapa juara pada cabang yang diikuti.\r\n\r\nIa juga menjelaskan, bahwa sejauh ini LPTQ Kabupaten Natuna telah berhasil menunjukkan kontribusinya dalam melaksanakan tugas dan fungsi, sebagai perpanjangan tangan pemerintah bagi pembangungan sumberdaya manusia.\r\n\r\nUntuk itu, bagi menyatukan pandangan dalam meletakkan program kerja kedepan, Ngesti berharap agar momentum ini dapat dijadikan peluang penting dalam mengungkapkan permasalahan bagi pengembangan tilawatil Qur’an di Kecamatan yang cenderung beragam.\r\n\r\nSelain itu, hasil pembahasan juga akan menjadi acuan bagi LPTQ Kabupaten Natuna untuk menyusun program kerja dalam menetapkan kebijakan yang nantinya akan disinergikan dengan program kerja pembangunan daerah pada sektor pembangunan manusia dan peningkatan keimanan.\r\n\r\nPada kesempatan yang sama Kepala Bagian Kesejahteraan Rakyat Sekretariat Daerah Kabupaten Natuna, Ahmad selaku Ketua Musda LPTQ X Kabupaten Natuna menyampaikan adapun tujuan kegiatan ini adalah untuk mengidentifikasi berbagai persoalan yang ada pada setiap LPTQ tingkat Kecamatan yang kemudian akan dicari solusinya.\r\n\r\nSelain itu, kegiatan ini juga akan membahas kesepatakan bersama strategi pengembangan peran LPTQ tingkat kecamatan dan kabupaten, serta penetapan Tuan Rumah bagi pelaksanaan MTQ tingkat Kabupaten Natuna berikutnya.\r\n\r\nKegiatan ini dilaksanakan selama satu hari (19/10), diikuti oleh 43 orang yang merupakan perwakilan dari Pengurus LPTQ Kabupaten, Ketua LPTQ Kecamatan, Camat, Kepala Kantor Urusan Agama Kecamatan se-Kabupaten Natuna.\r\n\r\nHadir pada kesempatan tersebut diantaranya Asisten Pemerintahan , Ketua beserta Pengurus LPTQ Kabupaten Natuna, Camat dan Sekretaris Camat serta Kepala Kantor Urusan Agama se-Kabupaten Natuna.'),
(7, 'lingga', 'Anggota DPRD Kabupaten Lingga yakni TN sebelumnya ditetapkan dengan status Suspek Covid-19 sebab mengalami gejala Demam, Pilek dan Malaise setelah melakukan perjalanan keluar daerah.\r\n\r\nJuru Bicara Satgas Penanganan Covid-19 Kabupaten Lingga Wirawan Trisna Putra membeberkan, tidak hanya TN (57) yang merupakan anggota DPRD kabupaten Lingga saja yang dinyatakan positif Covid-19 namun istri nya yakni SY (55) juga terpapar Covid-19. Keduanya belum lama ini melakukan perjalanan keluar daerah Kabupaten Lingga.\r\n\r\n“Pasangan suami istri itu sebelumnya dinyatakan suspek lalu diambil sampel swab sebanyak dua kali dan sampel swab yang dikirim ke BTKLPP Batam dengan hasil positif Covid-19,” ungkap Juru Satgas Covid-19 Kabupaten Lingga Wirawan Trisna Putra, Minggu, 18 Oktober 2020.\r\n\r\nLebih jauh dijelaskan Wirawan, TN memiliki riwayat perjalanan ke Batam, sementara istrinya yakni SY memiliki riwayat perjalanan Pekanbaru dan Batam setelah di Dabo Singkep keduanya mengeluh sakit yang mengarah pada Covid-19 yakni demam, batuk, pilek dan malaise.\r\n\r\n“Saat ini yang ditetapkan pasien nomor 04 dan SY pasien nomor 05 positif Covid-19 Kabupaten Lingga itu dirawat diruang isolasi Pagoda Dabo Singkep. Hingga saat ini kondisi kedua pasien itu stabil,” kata Wirawan.\r\n\r\nAtas kejadian tersebut Wirawan menghimbau kepada masyarakat untuk tidak panik namun lebih mempedomani protokol kesehatan dalam kehidupan sehari-hari dengan rajin mencuci tangan, menjaga jarak dan menggunakan masker.\r\n\r\nSelain itu, untuk menjaga imun tubuh Wirawan juga mengajak masyarakat untuk senantiasa menerapkan pola hidup sehat dengan menkonsumsi makanan yang bergizi serta rajin berolah raga dan menjaga kebersihan lingkungan sekitar.'),
(8, 'anambas', 'Ambruknya pasar inpress di Pelabuhan Berhala, Kecamatan Jemaja dibenarkan Kepala Dinas Disprindag Kabupaten Kepulauan Anambas, Usman.\r\n\r\nDia menjelaskan keberadaan pasar impres ini terjadi sejak tahun 2017, namun hingga kini belum ada penanganan untuk kelanjutannya.\r\n\r\nMenanggapi perihal tersebut, Dia mengatakan telah menyurati pemerintah pusat. Namun sayangnya, katanya, hingga kini ia belum juga mendapat tanggapan yang baik untuk perkembangannya.\r\n\r\nDikatakannya, pembangunan pasar yang menggunakan anggaran APBN yang disalurkan melalui Dinas Koperasi Usaha Kecil dan Menengah (UKM) , dikerjakan pada tahun 2009-2010.\r\n\r\n“Proyek selesai tahun 2010. Namun pada saat itu, tidak satu pun pedagang yang mau menempati dengan alasan lokasi agak jauh dari pasar tradisional,” jelas Usman via telepon, Kamis, 15 Oktober 2020.\r\n\r\nLebih jauh dikatakannya, untuk mengenai besaran anggaran yang dikucurkan untuk membangun pasar yang tidak pernah dipergunakan tersebut, ia mengaku kurang mengetahui. Karena, tambahnya, memang saat itu ia belum menjabat.\r\n\r\n” Nanti mas,” ujar Usman kepada mediakepri.co.id via telpon. Untuk mengenai data yang disampaikan, katanya, ia pun belum mengetahui pasti terkait pelaksanaan tersebut. “Takut salah,” katanya.\r\n\r\n7 tahun, realisasi pembangunan tidak ditempati, sehingga keadaan pasar semakin tidak terurus, akibat kontruksi yang rapuh dan terkesan asal jadi akhirnya pada tahun 2017 pasar impress proyek Dinas Kementerian Koperasi UKM pusat tersebut pun ambruk.'),
(9, 'inhil', 'Sembilan seniman legendaris asal Inhil menerima penghargaan dari Dewan Kesenian Riau Kabupaten Indragiri Hilir (DKRI).\r\n\r\nAcara bertemakan Temu Kangen Silaturahmi Legendaris, Inhil bernostalgia yang digelar di Gedung Daerah Engku Kelana Tembilahan, Sabtu malam, 14 Desember 2019 itu dihadiri Bupati Indragiri Hilir Drs HM Wardan MP.\r\n\r\nDalam sambutannya, ketua DKRI HD Effendi mengatakan, kegiatan ini merupakan suatu bentuk kepedulian Dewan Kesenian Riau Kabupaten Indragiri Hilir pada para insan seni legendaris. Apalagi keberadaan mereka sangat memberi warna dan menjadi rujukan generasi muda penggiat seni di Inhil.\r\n\r\n“Kita mohon tunjuk ajar dan nasehat dari para sesepuh seni, karena karya-karya mereka inilah kesenian di Inhil masih tetap eksis dimasyarakat,” ujar HD Effendi.\r\n\r\nSementara itu Bupati Inhil Drs HM Wardan MP sangat mendukung adanya acara ini. Menurut Wardan, ini adalah bentuk penghargaan pada para seniman berdedikasi, dan mereka layak mendapatkan apresiasi tersebut.\r\n\r\nSembilan seniman legendaris yang diberi penghargaan itu adalah, Neneng Sumiati, Hj Tri Murti, Abdul Rahman, Raja Hazairuddin, Syarkawi, Dewi Madas, Desmalia Bambang, Irin Fibriyani dan Yati Gempa. Penghargaan ini diserahkan langsung Bupati Inhil Drs HM Wardan MP yang didampingi Ketua Umum DKRI HD Effendi.\r\n\r\nLebih jauh Wardan mengatakan, ketekunan sembilan orang ini dalam menggeluti bidang seni layak mendapatkan apresiasi. Karena karya mereka memberikan manfaat kepada masyarakat.\r\n\r\n“Dengan ilmu hidup akan mudah. Dengan agama hidup akan menjadi terarah dan dengan seni hidup akan menjadi indah. Para seniman ini membuat hidup kita menjadi indah,” puji Wardan.\r\n\r\nDiujung sambutannya Wardan berpesan kepada seniman muda untuk terus belajar dan menekuni dunia seni dengan sepenuh hati.\r\n\r\n“Seniman senior selalu menjadi rujukan seniman masa kini. Untuk itu, harmati seniman yang telah memberikan dedikasinya dalam dunia seni,” pesan Wardan.kil.'),
(10, 'bengkalis', 'Hari kedua kegiatan Khitan Massal Anak Dhuafa se-Kabupaten Bengkalis yang diselenggarakan oleh Polres Bengkalis bekerja sama dengan Badan Amil Zakat Nasional (Baznas) Kabupaten Bengkalis tetap menjadi perhatian Kanit Lantas Polsek Bukit Batu Iptu MO Silaban.\r\n\r\nKhitan massal kali ini dilaksanakan di Gedung SMAN 02 Desa Sadar Jaya, Kecamatan Siak Kecil Kabupaten Bengkalis, Jumat, 11 September 2020.\r\n\r\nKegiatan tersebut sehari sebelumnya telah sukses dilaksanakan di Desa Lubuk Muda, tepatnya di Gedung SMPN 01 Kecamatan Siak Kecil.\r\n\r\nSebagai upaya untuk tetap mensukseskan acara di hari terakhir ini, Iptu MO Silaban beserta Bripka Revindo Delimunte tetap ikut memantau dan menyaksikan kegiatan khitan massal yang dilaksanakan dalam rangka HUT Polantas ke-63 tersebut.\r\n\r\n“Kegiatan ini dilaksanakan dalam rangka HUT Polantas yang Ke-65. Sebagai Polantas, sudah tugas kami untuk ikut mensukseskannya,” ujar Silaban.\r\n\r\nDikatakan Silaban lagi, kegiatan ini merupakan bentuk kepedulian jajaran Kepolisian khususnya Polres Bengkalis terhadap masyarakat.\r\n\r\nSelanjutnya Silaban menerangkan, jumlah anak yang ikut khitan massal kali ini berjumlah 37 orang yang berasal dari 6 desa di Kecamatan Siak Kecil.\r\n\r\nPeserta terbanyak dari Desa Lubuk Gaung 13 orang, lalu dari Desa Bandar Jaya 6 orang dan Desa Muara Dua 6 orang.\r\n\r\nSelanjutnya dari Desa Sadar Jaya 6 orang, Desa Sungai Nibung 4 orang dan terakhir Desa Sungai Linau 2 orang.\r\n\r\n“Semoga program yang sudah dilaksanakan ini menjadi berkah untuk kita semua,” tuturnya.\r\n\r\nDi sela-sela kegiatan, Perwira yang tegas asal Sumatera Utara ini tetap mengimbau agar masyarakat selalu menggunakan masker dan tetap mematuhi protokol kesehatan dalam setiap beraktifitas.\r\n\r\nSelanjutnya, salah satu orang tua yang anaknya ikut khitan massal mengucapkan terima kasih atas program yang telah dilaksanakan tersebut.\r\n\r\n“Terima kasih Pak Kapolres dan Pak Baznas. Akhirnya anak saya bisa khitan,” ujarnya penuh haru.\r\n\r\nTurut hadir dalam acara tersebut, Ketua Basnaz Kabupaten Bengkalis H Ali Ambar, Lc, M.Pd, Camat Siak Kecil M. Fadlul Wajdi, S.STP, M.Si serta Perangkat Desa Sadar Jaya dan undangan lainnya.'),
(11, 'dprd bengkalis', 'DPRD Kabupaten Bengkalis menggelar Rapat Paripurna Pengesahan Program Pembentukan Peraturan Daerah (PROPEMPERDA) Tahun Anggaran (TA) 2021 dan Perubahan Alat Kelengkapan DPRD Kabupaten Bengkalis yang dilaksanakan di Ruang Rapat Paripurna Gedung DPRD, Senin, 16 November 2020.\r\n\r\nPelaksanaan Rapat Paripurna yang dipimpin oleh Ketua DPRD H. Khairul Umam dihadiri oleh Penjabat (Pj) Bupati Bengkalis diwakili oleh Asisten Administrasi Umum H Tengku Zainuddin dan Anggota DPRD baik yang ada di ruang rapat maupun melalui Zoom Meeting.\r\n\r\nH. Khairul Umam mengatakan, sesuai dengan Undang-Undang No.12 Tahun 2011 tentang pembentukan peraturan perundang-undangan yang menyatakan hasil penyusunan PROPEMPERDA antara DPRD Kabupaten Bengkalis dengan Pemerintah Daerah Kabupaten Bengkalis disepakati menjadi PROPEMPERDA yang ditetapkan dalam Rapat Paripurna DPRD Kabupaten Bengkalis.\r\n\r\nSelanjutnya, H. Khairul Umam mengatakan, berdasarkan Surat Bupati Bengkalis Nomor 180/HK/2020/182 Tanggal 11 November 2020 tentang Program Pembentukan Peraturan Daerah Tahun 2021 ada 16 Ranperda yang diusulkan serta 8 usulan Hak Inisiatif Dewan.\r\n\r\nDi penghujung Rapat Paripurna, Ketua dan Anggota DPRD Kabupaten Bengkalis mengesahkan 24 Rancangan Peraturan Daerah (RANPERDA) yang akan menjadi Program Pembentukan Peraturan Daerah (PROPEMPERDA) Tahun 2021.\r\n\r\nSelanjutnya, dibacakan perubahan susunan keanggotaan Komisi II dan Komisi III DPRD Kabupaten Bengkalis berdasarkan surat dari Partai Golkar Nomor: 22/DRPD.F-Golkar/Bkls/2020.\r\n\r\nDalam Rapat Paripurna tersebut juga dihadiri oleh Asisten Pemerintahan dan Kesejahteraan Rakyat Setda Kabupaten Bengkalis Hj Umi Kalsum, Kepala Dinas Ketahanan Pangan Kabupaten Bengkalis H Imam Hakim dan Kabag Hukum Maryansyah Oemar.'),
(12, 'peristiwa', 'Tahun 1998 banyak peristiwa bersejarah terjadi di Indonesia. Satu dari sekian banyak kejadian itu, merupakan kenangan kelam bagi bangsa.\r\n\r\nKerusuhan Mei 1998, satu diantaranya. Kerusuhan ini adalah kerusuhan rasial terhadap etnis Tionghoa. Kerusuhan ini berlangsung selama tiga hari dan berakhir di 15 Mei 1998, khususnya di Ibu Kota Jakarta namun juga terjadi di beberapa daerah lain.\r\n\r\nPada kerusuhan ini banyak toko dan perusahaan dihancurkan oleh amuk massa terutama milik warga Indonesia keturunan Tionghoa. Konsentrasi kerusuhan terbesar terjadi di Jakarta, Medan dan Surakarta.\r\n\r\nTerdapat ratusan wanita keturunan Tionghoa yang diperkosa dan mengalami pelecehan seksual dalam kerusuhan tersebut. Sebagian bahkan diperkosa beramai-ramai, dianiaya secara sadis, kemudian dibunuh.\r\n\r\nKerusuhan ini diawali oleh krisis finansial Asia dan dipicu oleh tragedi Trisakti di mana empat mahasiswa Universitas Trisakti ditembak dan terbunuh dalam demonstrasi 12 Mei 1998. Hal inipun mengakibatkan penurunan jabatan Presiden Soeharto, serta pelantikan B. J. Habibie.\r\n\r\nDalam kerusuhan tersebut, banyak warga Indonesia keturunan Tionghoa yang meninggalkan Indonesia. Tak hanya itu, seorang aktivis relawan kemanusiaan yang bergerak di bawah Romo Sandyawan, bernama Ita Martadinata Haryono, yang masih seorang siswi SMU berusia 18 tahun, juga diperkosa, disiksa, dan dibunuh karena aktivitasnya.\r\n\r\nIni menjadi suatu indikasi bahwa kasus pemerkosaan dalam Kerusuhan ini digerakkan secara sistematis, tak hanya sporadis.\r\n\r\nAmuk massa ini membuat para pemilik toko di kedua kota tersebut ketakutan dan menulisi muka toko mereka dengan tulisan “Milik pribumi” atau “Pro-reformasi” karena penyerang hanya fokus ke orang-orang Tionghoa.\r\n\r\nBeberapa dari mereka tidak ketahuan, tetapi ada juga yang ketahuan bukan milik pribumi. Sebagian masyarakat mengasosiasikan peristiwa ini dengan peristiwa Kristallnacht di Jerman pada tanggal 9 November 1938 yang menjadi titik awal penganiayaan terhadap orang-orang Yahudi dan berpuncak pada pembunuhan massal yang sistematis atas mereka di hampir seluruh benua Eropa oleh pemerintahan Jerman Nazi.\r\n\r\nSampai bertahun-tahun berikutnya Pemerintah Indonesia belum mengambil tindakan apapun terhadap nama-nama yang dianggap kunci dari peristiwa kerusuhan Mei 1998. Pemerintah mengeluarkan pernyataan yang menyebutkan bahwa bukti-bukti konkret tidak dapat ditemukan atas kasus-kasus pemerkosaan tersebut, namun pernyataan ini dibantah oleh banyak pihak.\r\n\r\nSebab dan alasan kerusuhan ini masih banyak diliputi ketidakjelasan dan kontroversi sampai hari ini. Namun umumnya masyarakat Indonesia secara keseluruhan setuju bahwa peristiwa ini merupakan sebuah lembaran hitam sejarah Indonesia.\r\n\r\nsementara beberapa pihak, terutama pihak Tionghoa, berpendapat ini merupakan tindakan pembasmian (genosida) terhadap orang Tionghoa, walaupun masih menjadi kontroversi apakah kejadian ini merupakan sebuah peristiwa yang disusun secara sistematis oleh pemerintah atau perkembangan provokasi di kalangan tertentu hingga menyebar ke masyarakat.'),
(13, 'opini', 'opini'),
(14, 'advetorial', 'advetorial'),
(15, 'media foto', 'media foto'),
(16, 'rilis', 'rilis'),
(17, 'tokoh', 'tokoh'),
(18, 'hari ini sejarah', 'hari ini sejarah'),
(19, 'inspirasi', 'inspirasi'),
(20, 'aok', 'aok'),
(21, 'raun wak', 'raun wak'),
(22, 'bakti tni polri', 'Pangkogabwilhan I Laksamana Madya TNI I.N.G.Ariawan bersama rombongan tiba di bandara Raja Haji Fisabilillah dengan pesawat  CN  295 TNI AU Senin , 13 Juli 2020.\r\n\r\nAdapun rombongan yang ikut mendampingi Pangkogabwilhan I yaitu Asintel Kaskogabwilhan I Laksma  TNI Bambang Wahyudi, Aslog  Kaskogabwilhan I Brigjen TNI Berlin Germany Aspotwil Kaskogabwilhan I Brigjen TNI Rafael Granada Baay, Kapen Kogabwilhan I Kol( Mar) Aris Mudiyan, Pakorsmin Kol (P) Stanley Lekahena Paban I Renlog kol CPL Isariyanto, Paban I Komsos Spotwil kol.Arm. Kusfiandar Yusuf, dan Pabandya Minpers Letkol laut ( KH) Syaifullah.\r\n\r\nKedatangan Pangkogabwilhan I dan rombongan disambut dengan acara adat penyambutan.\r\n\r\nDimulai dari pengalungan bunga oleh Sekda Propinsi Kepri Tengku Said Fadillah kemudian pemasangan tanjak, tari persembahan, sekapur sirih  serta dilanjutkan tepuk tepung tawar.\r\n\r\nSelain Sekda Provinsi Kepri kedatangan Pangkogabwilhan 1 disambut juga oleh Danlantamal IV, Laksamana Pertama TNI Indarto Budiarto, Kasrem 033 / WP Kol Inf J. Lumban Toruan, Danlanud Raja Haji Fisabilillah kol.Pnb.Andi Wijanarko, serta Para Pejabat TNI dan Tokoh Adat. Setelah dari Bandara Raja Haji Fisabilillah tempat pertama yg dikunjungi Pangkogabwilhan I adalah  Lantamal IV.\r\n\r\nBertempat di gedung serba guna Yos Sudarso Mako Lantamal IV Batu Hitam, Pangkogabwilhan I mendapat paparan singkat dari Komandan Lantamal IV, Laksamana TNI Indarto Budiarto.\r\n\r\nPangkogabwilhan I juga berkesempatan memberi Pengarahan kepada Para Pejabat Lantamal IV. Selepas dari Lantamal IV, Pangkogabwilhan I beserta rombongan bergerak menuju Mako Kogabwilhan I jln.M.T.Haryono km 3 Tanjung Pinang.\r\n\r\nKunjungan dilanjutkan kembali setelah makan siang , Pangkogabwilhan I meninjau kesiapan mess Pringgondani yang hingga saat ini masih dalam perbaikan.\r\n\r\nRencananya mess Pringgondani juga akan digunakan sebagai mess bagi personel Kogabwilhan I. Setelah mengunjungi Mess Pringgondani Pangkogabwilhan I menuju Korem 033 /WP.   \r\n\r\nKedatangan Pangkogabwilhan I ke korem 033/ WP disambut komandan Korem Brigjen TNI Harnoto dan Para Pejabat korem.\r\n\r\nKunjungan berikutnya Setelah dari Korem Pangkogabwilhan I beserta rombongan berkesempatan mengunjungi  lanud Raja Haji Fisabilillah. Disambut komandan lanud RHF kolonel Pnb.Andi Wijanarko dan Para Pejabat Lanud Raja Haji Fisabilillah, ini merupakan kunjungan Pangkogabwilhan I  dihari pertama di Tanjung Pinang.'),
(23, 'ekonomi politik', 'Menteri Koordinator Perekonomian, Airlangga Hartarto mengakui, dampak Covid-19 dalam 3 bulan terakhir membuat semua indikator ekonomi Indonesia mengalami penurunan. Mulai dari sektor retail, penjualan kendaraan bermotor, industri manufaktur, dan pertanian.\r\n\r\nDengan terjadinya inflasi dan penurunan Consumer Confidence indeks, mengakibatkan angka pengangguran meningkat jelas Airlangga.\r\n\r\n“Kemenaker mencatat ada 1, 7 juta pengangguran baru ungkap Airlangga saat pembukaan Munas I Virtual Jaringan Media Siber Indonesia (JMSI), Selasa, 23 Juni 2020,”.\r\n\r\nDilansir dari rmoljabar, Airlangga memperkirakan ada sekitar 1,2 juta penganggur baru yang belum terverifikasi dan kurang lebih 3 juta orang kehilangan pekerjaan dampak dari pandemi ini.\r\n\r\n“3 juta penganggur baru itu belum termasuk 7 juta orang yang belum mendapatkan pekerjaan sejak sebelum pandemi,” lanjutnya.\r\n\r\nNamun Airlangga optimis ekonomi Indonesia akan segera menemukan titik balik. seiring dengan kesungguhan pemerintah memitigasi dan menyiapkan solusi penyelamatan ekonomi.\r\n\r\n“Setelah 3 bulan semua indikator ekonomi turun drastis, mulai bulan ini ada tendensi naik,“ungkapnya.\r\n\r\nKetua Umum Partai Golkar itu menegaskan, kebijakan pemerintahan Presiden Joko Widodo disaat pandemi selalu didedikasikan untuk menyelamatkan kehidupan rakyat dan perekonomian negara.\r\n\r\n“Itulah kenapa pemerintah mendorong dijalankan new normal,”ujarnya.\r\n\r\nSelain dari penyiapan kebijakan dibidang kesehatan dan anggarannya, pihaknya pun akan terus mengeluarkan berbagai paket kebijakan baru. Mulai dari Program Percepatan Pemulihan Ekonomi Nasional (PEN), Program Exit Strategy berupa pembukaan ekonomi secara bertahap menuju tatanan baru hingga Reset dan Transformasi Ekonomi untuk mendorong akselerasi pemulihan ekonomi.\r\n\r\n“Pemerintah buat program padat karya dan memberikan pinjaman ke pemerintah daerah, insentif perumahan, cadangan DAK dan cadangan perluasan dengan anggaran mencapai Rp 106,11 Triliun” tuturnya.\r\n\r\nAirlangga menyebut bila pemerintah sangat konsern dengan penyelamatan UMKM di tanah air.\r\n\r\n“Jadi pajaknya dibayar oleh pemerintah, diberi subsidi bunga, pinjaman untuk modal, penempatan dana untuk restrukturisasi dan kebijakan lain. Total anggaran untuk UMKM sebesar 123,46 Triliun,” katanya.\r\n\r\nLangkah lainnya, dijelaskan Airlangga, adalah serangkaian insentif usaha yang akan digelontorkan pemerintah dengan anggaran mencapai Rp 120,61 Triliun. Anggaran itu akumulasi dari insentif untuk PPh 21 DTP sebesar Rp 39,66 Triliun, pembebasan PPh 22 Impor sebesar Rp 12,75 Triliun, pengurangan angsuran PPh 25 Rp 14,4 Triliun, Pengembalian Pendahuluan PPN Rp 5,8 Triliun, penurunan tarif PPh Badan Rp 20 Triliun dan stimulus lainnya sebesar Rp 26 Triliun.\r\n\r\n“Kita pun menyiapkan anggaran untuk pembiayaan korporasi, anggarannya Rp 53,57 Triliun,” ucapnya.\r\n\r\nMasih kata Airlangga, ditambah dengan anggaran perlindungan sosial yang mencapai Rp 203,9 Triliun, total biaya penangan covid-19 yang disiapkan pemerintah sebesar Rp 695,2 Triliun.\r\n\r\nAirlangga juga menegaskan, keberhasilan bangsa Indonesia selamat dari dampak covid-19 tak hanya tergantung pada kebijakan pemerintah. Peran serta dari segenap rakyat Indonesia untuk mewujudkan tatanan hidup baru sangat dibutuhkan dan menentukan masa depan bangsa.\r\n\r\n“Untuk mewujudkan semua ini butuh kedisiplinan masyarakat. Oleh karena itu kita libatkan aparat keamanan untuk mendorong pendisiplinan dengan harapan segera terbentuk budaya baru, normal baru,” tandasnya.'),
(24, 'pendidikan kesehatan', 'Dinas Pendidikan Pemerintah Provinsi Kepri (Disdik Pemprov) Kepri berikan paparan tentang pendidikan karakter di SMAN 1 Lingga, Kamis, 7 Februari 2019 sore.\r\n\r\nAdimaja, Kasi PPK Didik Pemprov Kepri dihadapan ratusan siswa SMAN 1 Lingga menjelaskan pendidikan karakter. Dalam konsep ini, katanya, akan menghasilkan kecerdasan emosional dan kecerdasan spritual.\r\n\r\nAdimaja menjelaskan karakter yang dibangun dalam program ini adalah untuk menciptakan siswa yang mandiri. Lalu, tambahnya, menanamkan jiwa kerjasama dan gotong royong.\r\n\r\n“Gotong royong yang dibangun ini adalah sebuah kerjasama yang positif. Bukan kerjasama negatif, seperti saling contek dan lainnya yang tidak baik,” ujar Adimaja.\r\n\r\nSelanjutnya, karakter yang lainnya yakni nasionalis, cinta tanah air dan bangsa. Dan terakhir, karakter yang religius.\r\n\r\n“Jadilah siswa yang berprestasi yang memiliki kecerdasan emosional dan kecerdasan religius. Dan siswa seperti ini merupakan generani emas bangsa Indonesia,” katanya.\r\n\r\nLebih jauh, Adimaja menambahkan, setelah karakter ini terbangun dan tertanam dengan baik, maka selanjutnya, membangun pendidikan karakter ini yang diharmonisasikan dengan olah hati, olah rasa, dan olah pikir.'),
(25, 'teknologi', 'Teknologi yang melaju cepat punya peran yang signifikan terhadap pola kehidupan di masyarakat. Perkembangan teknologi mempunyai dua pengaruh dalam kebiasaan hidup masyarakat.\r\n\r\n“Dampak negatif teknologi bisa berakibat jangka panjang jika tak terkontrol dengan baik. Akan tetapi dapat berdampak positif jika terkelola dengan tepat sesuai kebutuhan,” kata Naba Aji Notoseputro selaku Pengurus Yayasan Bina Sarana Informatika (BSI) dalam keterangan pers, Ahad, 17 Januari 2021.\r\n\r\nIa menambahkan, BSI senantiasa berinovasi menciptakan peluang di bidang teknologi guna menghasilkan dampak yang positif di lingkungan masyarakat.\r\n\r\n“BSI sebagai pionir di bidang teknologi perguruan tinggi senantiasa berinovasi mengikuti perkembangan zaman dan selalu berupaya memenuhi kebutuhan masyarakat baik di dunia industri maupun dunia pendidikan,” ungkap Naba.\r\n\r\nGenerasi muda saat ini, tuturnya, sangat bergantung pada peran teknologi mulai dari berselancar bersama berteman di media sosial, mengerjakan tugas belajar, hingga bermain game, semua menggunakan perangkat berteknologi masa kini.\r\n\r\n“Candu teknologi tak dapat terhindarkan pada generasi muda, akan tetapi candu ini dapat berdampak baik pada generasi muda asalkan mampu mengendalikannya,” ujarnya dikutip dari republika.co.id.\r\n\r\nIa berpendapat, generasi muda harus diarahkan agar mampu berinovasi dengan perangkat teknologi yang ada. Selain itu, dibekali dengan ilmu pengetahuan dan wawasan di bidang teknologi agar perangkat teknologi mampu menjadi candu yang positif bagi mereka bukan sebaliknya.\r\n\r\n“Beberapa wadah inovasi di bidang teknologi yang dimiliki BSI, yakni IDF (Indonesia Digital Forum), BIC (BSI Inovasi Center), BSC (BSI StarUp Center), BEC, (BSI Entrepreneur Center) dan BSI TV juga Radio BSI,” ungkapnya.\r\n\r\nIa berharap wadah inovasi ini nantinya akan terus melahirkan generasi muda yang kreatif dan inovatif serta mampu menebar manfaat bagi masyarakat luas.\r\n\r\n“Yayasan BSI senantiasa berinovasi menciptakan peluang agar generasi muda dengan segala ide-ide kreatifnya dapat terarah dan bermanfaat bagi masyarakat luas,” tutupnya.'),
(26, 'pariwisata', 'United Nation World Tourism Organization (UNWTO) baru saja menunjuk tokoh kartun sebagai duta pariwisata. Dialah Hello Kitty, kucing lucu asal Jepang, yang dipilih menyandang predikat sebagai ”Special Ambassador of the International Year”.\r\n\r\nUNWTO mengumumkan bahwa Hello Kitty merupakan bagian dari kampanye ”Tahun Internasional untuk Pembangunan Pariwisata yang Berkelanjutan”.\r\n\r\nKarakter Sanrio bertugas mempromosikan slogan ”Travel. Enjoy. Respect.” kepada para traveler di seluruh dunia.\r\n\r\n“Ada banyak tempat di dunia yang ingin aku kunjungi. Pemandangan indah, kota-kota dan tempat yang mengagumkan, di mana bermacam orang tinggal,” kata Hello Kitty dalam video kampanyenya dikutip dari laman Travel and Leisure. Video ini disiarkan di Bandara Internasional Nartia, Jepang.\r\n\r\n“Ketika kamu bepergian, ingat untuk menjaga planet bumi. Hargai alam, budaya, dan tuan rumah tempat yang kamu kunjungi,” lanjutnya. Hello Kitty sebagai duta pariwisata juga bertugas mempromosikan advokasi UNWTO dan menyampaikan pesan bahwa pariwisata memainkan peran dalam pembangunan berkelanjutan.\r\n\r\nDalam siaran pers UNWTO, disebutkan bahwa pesan ini akan disebarkan Hello Kitty kepada masyarakat dunia.\r\n\r\nTahun ini UNWTO juga menggandeng pemimpin dunia sebagai duta pariwisata.\r\n\r\nDi antaranya Presiden Kolombia Juan Manuel Santos, Presiden Kosta Rika Luis Guillermo Solis, dan Presiden Republik Malta Marie-Louise Coleiro Preca.'),
(27, 'hiburan', 'Kiprah komedian Tukul Arwana di dunia hiburan Tanah Air tak perlu diragukan lagi.\r\n\r\nSukses sebagai artis dan presenter papan atas, Tukul Arwana nyatanya masih betah menduda hingga sekarang.\r\n\r\nSeperti diketahui, istri Tukul Arwana, Susiana meninggal dunia sekitar 3 tahun lalu.\r\n\r\nSusiana meninggal dunia pada 28 Agustus 2016 silam di kediamannya di Jalan Haji Jian, Cipete, Jakarta Selatan.\r\n\r\nIbu 3 anak tersebut menghembuskan napas terakhir di usianya ke 47 tahun. Susiana sempat mengeluhkan soal sakit asma yang dideritanya sebelum meninggal dunia.\r\n\r\n3 tahun pasca kepergiaan sang istri, Tukul Arwana tak jarang menjadi sorotan lantaran kehidupan asmara.\r\n\r\nPasalnya, sejumlah wanita cantik dikabarkan dekat dengannya, salah satunya adalah penyanyi Meggy Diaz.\r\n\r\nNamun, rumor tersebut hanya menjadi kabar burung karena dibantah mentah-mentah oleh sang komedian.'),
(28, 'olahraga', 'Bencana Tsunami yang mengakibatkan 426 orang meninggal,  7.202 orang luka dan 40.386 orang mengungsi pada (22/12/2018) membuat Bangsa Indonesia kembali diliputi duka. Belum habis ingatan akan Bencana Gempa Lombok dan Tsunami di Palu kembali bencana Tsunami Selat Sunda menghantam Bumi Pertiwi.\r\n\r\nKejadian Tsunami di Selat Sunda mengingatkan kembali bencana yang terjadi di Aceh 14 tahun silam. Terketuk hati untuk meringankan beban korban yang terkena dampak  Bencana Tsunami Selat Sunda, Komunitas Olahraga Parkour Bali mengadakan kegiatan aksi kemanusiaan berupa penggalangan dana. Aksi Kemanusiaan ini dilakukan pada saat momen car free day di Lapangan Monumen Perjuangan Rakyat Bali Bajra Sandhi, Renon, Denpasar, Minggu, 30 Desember 2018 mulai pukul 06.00 wita.\r\n\r\nAksi kemanusiaan ini terbilang cukup unik dan atraktif. Para praktisi olahraga Parkour Bali selain membawa kotak kardus untuk donasi bagi masyarakat juga memberikan sebuah hiburan. Hiburan yang dimaksud adalah setiap masyarakat yang melintas di seputaran Car Free Day Renon dan mendonasikan sebagian rezekinya maka para Praktisi akan melakukan atraksi tricking berupa putaran flip, back flip, kong (jenis-jenis salto) dan masih banyak lagi. Aksi ini mendapatkan respon positif masyarakat dan beberapa orang terlihat mengabadikan trick-trick olahraga parkour melalui ponsel pintar.\r\n\r\nRizki Triantono, salah satu anggota Komunitas Olahraga Parkour Bali mengatakan bahwa kegiatan penggalangan dana ini merupakan bentuk simpati dan empati terhadap korban Bencana Tsunami Selat Sunda.\r\n\r\n“Semoga melalui aksi kecil yang dilakukan oleh Komunitas Olahraga Parkour Bali bisa meringankan korban bencana Tsunami Selat Sunda yang masih hidup” ungkapnya.\r\n\r\nKetua Olahraga Parkour Regional Bali, Ida Bagus Tantra atau akrab disapa Gus Tantra dikonfirmasi ditempat terpisah mengatakan bahwa aksi penggalangan dana ini dilakukan diseluruh Regional Komunitas Olahraga Parkour diseluruh Indonesia.\r\n\r\n“Aksi ini dilakukan di seluruh Regional Parkour Se-Indonesia dan dengan cara yang berbeda-beda, sesuai dengan kemampuan dan Sumber Daya Manusia di masing-masing daerah. Donasi yang terkumpul dalam penggalangan dana pagi tadi langsung dikumpulkan di Koordinator Olahraga Parkour Pusat untuk selanjutkan disalurkan ke daerah berdampak Bencana Tsunami Selat Sunda” tegas pemuda yang berprofesi sebagai guru ini.\r\n\r\nOlahraga Parkour merupakan olahraga yang sangat digemari oleh generasi millennial. Olahraga Parkour merupakan seni berpindah dari satu titik ke titik lainnya dengan aman dan tepat. Olahraga ini pertama kali dipopulerkan oleh David Belle seorang aktor dari Prancis.'),
(29, 'internasional', 'Tanpa menentukan batas waktu, Arab Saudi menangguhkan seluruh penerbangan. Hal ini dikarenakan pandemi virus corona.\r\n\r\nTingkat infeksi virus Corona di Arab Saudi kembali meningkat karena kurangnya kepatuhan masyarakat untuk menjaga jarak.\r\n\r\nJuru bicara Kementerian Kesehatan, Mohammed al-Abd al-Ali mengatakan, peningkatan tingkat infeksi merupakan indikasi bahwa beberapa warga belum mengikuti langkah-langkah pencegahan.\r\n\r\nAhad, 14 Juni 2020, Arab Saudi melaporkan kasus harian tertinggi yakni 4.233 dalam 24 jam. Sebagian besar kasus ditemukan di Riyadh.\r\n\r\n“Infeksi dapat meningkat jika masyarakat tidak mematuhi langkah-langkah pencegahan terutama di tempat-tempat umum,” ujar al-Abd al-Ali.\r\n\r\nSementara itu, untuk jadual pembukaan kembali penerbangan internasional, menurut maskapai penerbangan milik Kerajaan Saudi akan diumumkan melalui pernyataan resmi pemerintah.\r\n\r\nSeperti dilansir republika.co.id, Saudi Airlines menyatakan, saat ini penerbangan internasional untuk pemulangan warga Saudi yang berada di luar negeri.\r\n\r\nSementara, penerbangan domestik telah dibuka pada 31 Mei setelah ditangguhkan selama lebih dari dua bulan.\r\n\r\nPenerbangan antara Jeddah dan Hai’il diperkirakan mulai beroperasi pada 15 Juni.\r\n\r\nMenurut Otoritas Penerbangan Sipil (GACA), bandara-bandara di Bisha, Taif, Yanbu, Hafr al-Batin, dan Sharourah akan diizinkan untuk dibuka kembali.');

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_mktrain`
--

CREATE TABLE `dashboard_mktrain` (
  `id` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `post` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dashboard_mktrain`
--

INSERT INTO `dashboard_mktrain` (`id`, `category`, `post`) VALUES
(1, 'kepri', 'Sekdaprov H TS Arif Fadillah segera perintahkan Kepala Biro Hukum, Heri Mokhrizal melaporkan segera surat pemalsuan yang mengatasnamakan Isdianto (gubernur Kepri yang saat ini cuti, red). Surat tersebut berisi permohonan bantuan dana pengamanan pelaksanaan Pilkada tertanggal 12 Oktober 2020, dengan tandatangan serta stempel basah.\r\n\r\n“Kami sudah perintahkan Karo Hukum segera memprosesnya. Pemalsuan itu juga sudah disampaikan langsung Pak Isdianto kepada Pak Kapolda,” kata Arif, Sabtu, 17 Oktober 2020.\r\n\r\nArif sendiri setelah membaca surat menilai sangat banyak kejanggalan.\r\n\r\n“Di antaranya, surat berkop gubernur, tapi tandatangan di bawah atas nama Isdianto sebagai Plt Gubernur. Dan no surat ada tulis BKD, sedang sekarang kantor OPD tersebut disingkat BKPSDM” tegas Arif.\r\n\r\nLebih janggalnya lagi, Isdianto sejak 26 September 2020, sudah cuti karena ikut pilkada. Lebih lengkapnya lagi, posisi gubernur aat ini, untuk Gubernur Kepri dijabat Bahtiar Baharuddin sebagai Pejabat Sementara. Bahtiar merupakan Dirjen Politik dan Pemerintahan Umum Kementerian Dalam Negeri.\r\n\r\nArif tegaskan lagi saat surat itu beredar sudah menginformasikan ke media surat itu palsu dan tidak benar.\r\n\r\n“Surat itu tidak benar dan Pemprov Kepri tidak ada sangkut pautnya. Untuk dana NPHD yang diperuntukan bagi keamanan sudah 100 persen dikucurkan dan tidak ada masalah,” kata Arif.\r\n\r\nAdapun langkah yang diambil Pemprov Kepri saat ini melalui Biro Hukum Pemprov sudah mempersiapkan bukti-bukti serta akan melampirkan produk hukum yang ada tanda tangan gubernur yang asli (Isdianto,red) untuk data pembanding penyidik nanti.\r\n\r\nSementara itu surat palsu ini sudah sempat beredar kepada perusahaan-perusahaan yang ada di Kepri. Penjelasan surat itu bernomor: 110/808/2.1BKD dengan surat penting dan segera.\r\n\r\nUntuk itu Arif kembali menegaskan Isdianto tidak pernah mengirimkan surat itu agar perusahan-perusahaan di Kepri tidak menanggapi surat itu. Surat ini merupakan pemalsuan yang sengaja dilakukan untuk mencari keuntungan tersendiri dan merugikan Isdianto.\r\n\r\n“Intinya pihak perusahaan tidak menanggapi surat itu,” tegas Arif lagi.\r\n\r\nPerlu diketahui bersama pemalsuan jenis yang sama juga terjadi di Provinsi Banten. Sama seperti yang dialami Isdianto, surat palsu yang mengatasnamakan Gubernur Banten untuk meminta bantuan dana pilkada juga terjadi di sana.'),
(2, 'tanjungpinang', 'Dalam rangka Operasi Zebra Seligi 2020, Propam Polres Tanjungpinang menggelar kegiatan penegakan ketertiban dan kedisiplinan (Gaktiblin) kepada personel Polres Tanjungpinang, Rabu, 28 Oktober 2020.\r\n\r\nKegiatan ini dipimpin langsung oleh Kasi Propam Polres Tanjungpinang dan KBO Satlantas didampingi anggota Satlantas Polres Tanjungpinang dengan sasaran kelengkapan administrasi personil, sikap tampang anggota dan kelengkapan surat-surat kendaraan bermotor.\r\n\r\nKegiatan pengecekan tersebut dilaksanakan guna mendukung operasi Zebra Seligi 2020 Polres Tanjungpinang Polda Kepri yang dilaksanakan selama 14 hari dari tanggal 26 Oktober sampai 8 Nopember 2020 dan untuk meminimalisir pelanggaran yang dilakukan oleh anggota, baik itu sikap tampang maupun kelengkapan surat-surat seperti KTP, KTA, SIM, STNK dan pengunaan masker sesuai dengan Protokol Kesehatan.\r\n\r\nKapolres Tanjungpinang AKBP Fernando, melalui Kasi Propam Polres Tanjungpinang IPDA Syamsuriya, S.Sos, M.Si menyampaikan kegiatan gaktiblin ini dilaksanakan guna menertibkan personel Polres Tanjungpinang sebelum terjun untuk menertibkan masyarakat pada Operasi Zebra Seligi 2020.\r\n\r\n“Pelaksanaan Gaktiblin untuk mendukung Operasi Zebra Seligi 2020 yang berlangsung selama 14 hari, sehingga harapannya dapat meningkatkan kedisiplinan dan ketertiban personel Polres Tanjungpinang. Dengan jiwa yang disiplin anggota akan bisa mengimplementasikan tugasnya dengan baik” jelas Kapolres Tanjungpinang AKBP Fernando, S.I.K., S.H.\r\n\r\n“Belum ada ditemukan pelanggaran yang menjadi sasaran terhadap anggota, namun akan tetap di laksanakan penegakan dan penertiban dari Propam kepada Personil Polres Tanjungpinang guna mencegah adanya pelanggaran, sehingga anggota Polri dilapangan benar-benar dapat menjadi contoh dan teladan yang baik bagi masyarakat” tutup Kapolres Tanjungpinang AKBP Fernando.'),
(3, 'batam', 'Bulan-bulan penghujung tahun kayak gini, biasanya banyak yang mau hajatan manten. Pestanya besar-besaran, undang se-Kelurahan hiburannya orgen tunggal.\r\n\r\nListrik di rumah tidak cukup, biar mulus, beli kabel pendek sama penjepit.\r\n\r\nLagi asyik dangdutan, kabelnya meledup lalu terbakar…. Nauzubilah…. Pesta pun bubar.\r\n\r\nYang kayak gini nih yang tak taat aturan. Main serobot-serobot aja.\r\n\r\nUdah jelas semua ada aturannya dan ada caranya, biar aman dan nyaman.\r\n\r\nKalau Anda mau hajatan dan butuh daya listrik yang besar, jangan coba-coba utak-atik sendiri.\r\n\r\nLapor aja ke Bright PLN Batam. Gampang, cepat dan murah, yang pasti Legal dan Aman.\r\n\r\nManager Area Bright PLN, Wilayah Batam centre, Benny Eka Putra menjelaskan, untuk pengajuan naik daya saat acara di rumah-rumah pelanggan, sangat mudah dan gampang.\r\n\r\n“Datang saja ke kantor pelayanan bright PLN Batam terdekat, bawa fotocopy KTP dan Bukti pembayaran rekening listrik bulan berjalan,” ungkapnya.\r\n\r\nDi kantor pelayanan, konsumen akan diminta mengisi formulir pengajuan atau permohonan.\r\n\r\n“Nanti ada kolom naikkan data ke 25 amper atau 50 amper, tinggal diisi saja, biasanya kalau untuk hajatan pesta minimal naik dayanya 25 amper,” jelas Benny.\r\n\r\nSetelah selesai pengisian pengajuan, konsumen dikenakan biaya sebesar Rp 237.600 untuk naik daya ke 25 amper.\r\n\r\n“Kalau ke 50 amper, ya dikalikan dia saja, jadinya Rp 475.200,” rinci mantan Humas PLN Batam itu.\r\n\r\nNah, setelah semua administrasi diselesaikan, Benny mengatakan, petugas PLN Batam akan datang ke rumah pelanggan untuk menaikkan daya sesuai yang diminta.\r\n\r\n“Berlaku satu hari saja, saat pesta hajatan,” ujarnya.\r\n\r\nSehari setelah acara, petugas PLN Batam akan mengembalikan daya konsumen ke daya yang sebelumnya.\r\n\r\n“Gampang kan, nggak susah koq, nggak mahal, lebih mahal beli penjepit kali ya,” ujar Benny.\r\n\r\nLangkah ini resmi dari Bright PLN Batam, yang jelas lebih aman, lebih legal, dan pasti nyaman, tak bakalan meledup saat acara.'),
(4, 'bintan', 'Masyarakat Bintan sangat merasakan manfaat Program berobat gratis hanya dengan memperlihatkan KTP Bintan di masa pemerintahan Bupati Bintan, Apri Sujadi. Termasuk Muslim, warga Kampung Bugis, Tanjunguban, Kecamatan Bintan Utara yang juga merasakan program ini.\r\n\r\nSeorang warga mengisahkan, saat ia bekerja di salah satu perusahaan yang terletak di Galang Batang, Kecamatan Gunung Kijang tiba-tiba merasa sakit kepala. Ia pun berobat ke RSUD Bintan yang berada di Kijang, Kecamatan Bintan Timur. Namun dirinya lupa membawa kartu BPJS Kesehatan. Akhirnya dia menggunakan KTP Bintan untuk berobat.\r\n\r\n”Ya cukup dengan KTP Bintan, biaya pengobatan saya di rumah sakit gratis, ” ujarnya, Kamis, 29 Oktober 2020 pagi.\r\n\r\nTidak hanya itu, diakuinya, kebijakan Apri Sujadi menambah jam pelayanan puskesmas hingga pada malam hari juga dirasakan manfaatnya oleh masyarakat, terutama kalangan pekerja yang tidak bisa ke puskesmas pada siang hari.\r\n\r\n“Pokoknya banyak kemudahan-kemudahan dalam hal pelayanan kesehatan yang dijalankan atas kebijakan Pak Apri,” ujarnya seperti dikutip dari centralbatam.\r\n\r\nSelain kesehatan, ia menyebut program pendidikan di Bintan pun sudah sangat baik. Dia menyebut, pemerintah telah memberikan bantuan seragam sekolah dan perlengkapan sekolah gratis bagi siswa baru baik siswa sekolah dasar dan sekolah menengah pertama.\r\n\r\n“Ini patut diapresiasi, dan orangtua ikut terbantu adanya kebijakan pak Apri terkait bantuan pendidikan ini,” ucapnya.\r\n\r\nSelain kedua program itu, dia yang berharap bisa menyampaikan langsung bahwa keinginanya program pemberian beasiswa bagi mahasiswa asal Bintan yang berprestasi tapi berasal dari kalangan keluarga tidak mampu agar dapat ditingkatkan.\r\n\r\n“Ini menjadi harapan saya ke Pak Apri ke depan. Juga, berharap guru-guru honor di sekolah bisa diangkat menjadi honor daerah,” tukasnya.'),
(5, 'karimun', 'Persediaan stok darah terus menipis di seluruh Indonesia, hal ini tidak terlepas dari pandemi COVID-19.\r\n\r\nGuna meminimalisir penyebaran virus tersebut, berbagai pembatasan sosial pun dilakukan pemerintah terkhusus di daerah yang berstatus zona merah hingga membuat kegiatan donor darah pun berkurang.\r\n\r\nProblematika tersebut akhirnya mendorong Relawan Donor Darah Kepulauan Riau (RDDK) Korwil Karimun untuk kembali menggelar kegiatan donor darah.\r\n\r\nHal itu menyusul Karimun yang sudah berstatus zona kuning atau relatif aman untuk menggelar berbagai kegiatan di tengah masyarakat.\r\n\r\nBekerja sama dengan Ikatan Karyawan Timah (IKT) wilayah Kundur dan WenMart, RDDK Korwil Karimun memulai kegiatan donor darah perdananya di tengah pandemi COVID-19 di Desa Gemuruh, Kecamatan Kundur Barat, Kabupaten Karimun, Minggu, 4 Oktober 2020.\r\n\r\nDilansir dari kabarbatam.com, kegiatan tersebut mendapat antusias yang cukup tinggi dari masyarakat yang ingin mendonorkan darahnya untuk membantu sesama.\r\n\r\n“Alhamdulillah, pendonor yang datang pada kegiatan kita kali ini sebanyak 78 orang,” ujar Ketua RDDK Korwil Karimun, Muliono kepada Kabarbatam.com.\r\n\r\nDari 78 orang yang ingin menjadi pendonor tersebut, ia mengungkapkan hanya 60 orang yang dapat dilakukan pengambilan darah.\r\n\r\n“Tidak semua pendonor kita lakukan pengambilan darah karena sebagian ada yang memiliki masalah pada kesehatannya,” katanya.\r\n\r\nMuliono menjelaskan, kegiatan donor darah tersebut digelar sebagai upaya pihaknya untuk membantu pemerintah dalam ketersediaan stok darah bagi masyarakat.\r\n\r\nHal itu mengingat, stok darah di UDD Palang Merah Indonesia (PMI) Karimun menipis akibat pandemi COVID-19.\r\n\r\n“60 kantong darah yang berhasil terkumpul ini akan kita serahkan ke UDD PMI Karimun,” jelasnya.\r\n\r\nTerakhir, ia menyampaikan bahwa kegiatan donor darah merupakan agenda rutin RDDK korwil Karimun.\r\n\r\nSebab itu, pihaknya akan kembali menggelar kegiatan donor darah yang direncanakan akan dipusatkan di Pasar Puan Maimun, Kecamatan Karimun pada 18 Oktober 2020.\r\n\r\n“Akan kita laksanakan kembali pada 18 Oktober 2020 dan kita harapkan dengan adanya kegiatan donor darah ini dapat membantu persediaan stok darah bagi masyarakat Karimun yang membutuhkan pertolongan,” ucap Muliono.'),
(6, 'natuna', 'Pasien berinisial Z, yang sempat diisolasi selama 2 hari di RSUD Natuna, meninggal Jumat, 16 Oktober 2020 lalu.\r\n\r\nMeski pasien telah meninggal, RSUD Natuna tetap mengambil sample swab dari pasien, lantaran Pasien Z reaktif terhadap rapid test dan hasil rontgen terdapat pneumonia.\r\n\r\nTanda tanya hasil swab pasien berusia 68 tahun itupun akhirnya terjawab.\r\n\r\n“Hasil test swab Tuan Z dinyatakan positif Corona Virus Disease(Covid-19),” kata Juru Bicara Satgas Pencegahan dan Penanganan Covid-19 Kabupaten Natuna Hikmat Aliansyah, Senin, 19 Oktober 2020 di RM Gerai .\r\n\r\nHikmat mengaku, Tim mendapatkan hasil test swab tersebut pada Minggu, 18 Oktober 2020 malam.\r\n\r\nTim Gugus Tugas Pencegahan dan penanganan Covid-19 Kabupaten Natuna pun cepat mengambil langkah, untuk memutus mata rantai penularan virus mematikan tersebut.\r\n\r\nMenurut Hikmat, berdasarkan hasil rapat Tim Gugus Tugas, akan dilakukan tracking(pelacakan) terhadap keluarga yang pernah kontak dengan Tuan Z.\r\n\r\n“Tracking ke pihak keluarga yang berkontak dengan pasien z, akan dilakukan pukul 14:00, sedangkan terhadap rekan kerjanya di penagi akan dilakukan pukul 16:00, mereka akan di rapid test,” terang Hikmat.\r\n\r\nMasih kata Hikmat, pihak keluarga juga akan diambil sample swab keesokan harinya. Sedangkan rekan kerja Tuan Z jika reaktif saat di rapid test, akan dilanjutkan dengan mengambil sample swab.\r\n\r\n“Jika ada masyarakat yang merasa pernah kontak dengan Tuan Z ini, dan merasa di dirinya ada gejala mengarah ke Covid-19, segera datang ke RSUD Natuna,” himbau Hikmat.\r\n\r\nMewakili Tim Gugus Tugas Pencegahan dan Penanganan Covid-19 Natuna, Hikmat pun menghimbau, agar masyarakat tetap mentaati protokol kesehatan.\r\n\r\nSebelumnya diberitakan, semenjak diisolasi di RSUD hingga meninggal dunia, keluarga Tuan Z tidak pernah berkontak lagi dengan pasien. Proses pemakaman juga dilakukan sesuai Prosedur pemakaman pasien Covid-19.'),
(7, 'lingga', 'Bank Sampah Lingga bersama Saka Kalpataru bagikan pupuk kompos dan masker gratis pada masyarakat yang berada diwilayah seputaran Dabo Singkep, Kabupaten Lingga, Sabtu, 24 Oktober 2020.\r\n\r\nDirektur Bank Sampah Lingga Nopiansah mengatakan, kegiatan tersebut bersampena dengan peringatan hari ulang tahun ke-4 Bank Sampah Lingga, selain membagikan pupuk kompos kegiatan yang juga melibatkan Saka Kalpataru Lingga juga mensosialisasikan pencegahan Covid-19 dengan membagikan masker dan penempelan stiker promosi ajakan menggunakan masker.\r\n\r\n“Selain membagikan pupuk kompos gratis, kami bersama Saka Kalpataru juga mensosialisasikan pencegahan Covid-19 dengan membagikan masker dan penempelan stiker promosi Ayo Pakai Masker,” kata Nopiansah\r\n\r\nLanjut Nopiansah, kegiatan dilakukan dua sesi yakni pagi dan sore, untuk kegiatan pagi pihaknya membagikan pupuk kompos dan masker di pelabuhan, pasar, kedai kopi dan sejumlah tempat publik lainnya yang berada di seputaran Dabo Singkep. Sementara untuk sore nya kegiatan dilakukan terpusat di simpang empat lampu merah depan Masjid Az-Zulfa Dabo Singkep.\r\n\r\nSementara itu Kasi Kebersihan Pengelolaan Persampahan dan Limbah B3 Dinas Lingkungan Hidup Kabupaten Lingga, Ari Bayu Pratama mengucapkan terimakasih kepada masyarakat yang sudah bersama-sama mengelola persampahan di Kabupaten Lingga dan mengajak masyarakat agar tetap proaktif menjaga kebersihan lingkungan.\r\n\r\nSelain mensosialisasikan menggunakan masker kami juga mengajak masyarakat Dabo Singkep khususnya dan Kabupaten Lingga secara umum untuk tetap terus proaktif menjaga kebersihan lingkungan untuk kita bersama,” kata Bayu.\r\n\r\n“Mari kita putus mata rantai dan penyebaran Covid-19 dengan memakai masker saat diluar rumah, jaga jarak dan hindari kerumunan serta rajin mencuci tangan”, tutupnya.'),
(8, 'anambas', 'Camat Jemaja Barat, Supriyadi pimpinan penyerahan Bantuan Sosial Tunai (BST) Tahap VII di 3 desa di Kabupaten Kepulauan Anambas ( KKA), Rabu, 21 Oktober 2020.\r\n\r\nKetiga desa yang disalurkan BST tersebut yakni Desa Impol, Desa Sunggak dan Desa keramut.\r\n\r\nPenyerahan BST diawali dari desa Impol pukul 07.30 wib, bertempat di Balai Desa Impol dengan data jumlah penerima 21 KPM dengan nominal sebesar Rp300.000 per kepala keluarga (KK) .\r\n\r\n“Pelaksanaan penyerahan BST di Desa Impol berjalan baik. Dipastikan dana bantuan sampai ke keluarga penerima manfaat,” Jelas supriyadi kepada mediakepri.co.id\r\n\r\nUsai penyaluran BST di desa Impol, Camat beserta Rombongan yang didampingi Danramil Jemaja Peltu Amrul dan kepala kantor pos Jemaja Bapak M. ilyas beserta Babinsa sekecamatan jemaja barat melanjutkan penyerahan BST ke desa sunggak.\r\n\r\nJumlah penerima BST yang terdata sebanyak 27 namun yang menerima sebanyak 25 KPM . Sisa 2 nama penerima telah meninggal dunia dan tidak tidak ada yang mewakili.\r\n\r\n“Untuk ahli waris penerima BST tidak boleh diwakilkan oleh orang lain, terkecuali data ahli waris tersebut termuat di dalam Kartu Keluarga penerima yang meninggal, ” sebutnya\r\n\r\n“Yang bersangkutan boleh menerima tapi tetap berdasarkan laporan dari pemerintah Desa setempat, “tambah Supriyadi\r\n\r\nKemudian perjalanan dilanjutkan ke desa keramut, rombongan tiba sekira pukul 10.30 wib, bertempat di halaman balai desa dengan protokol kesehatan (Prokes), penyerahan dilangsungkan.\r\n\r\nDengan susunan kursi berjarak di tutupi tenda jumlah Penerima terdata sebanyak 57 KPM, penerima dari hasil laporan pemerintah Desa sebanyak 48 KPM 3 penerima dilaporkan telah meninggal dunia\r\n\r\n“Meskipun penerima KPM didesa keramut terhitung melebihi dari jumlah desa yang lain penyerahan BST tidak berlangsung lama karena para penerima telah terkumpul, sehingga pelaksanaan penyerahan BST agak cepat.\r\n\r\n“Sesuai data penerima Bantuan Sosial Tunai berlangsung mulus tanp5 keluhannya sehingga bisa dipastikan telah sampai ketangan yang berhak menerima,” Tutupnya.'),
(9, 'inhil', 'Bupati Kabupaten Indragiri Hilir (Inhil), HM Wardan mengikuti olahraga bersama, Ahad, 1 Desember 2019 pagi di area Car Free Day, Jalan Swarna Bumi, Tembilahan. Olahraga bersama tersebut digelar dalam rangka menjalin soliditas segenap elemen masyarakat.\r\n\r\nSebagaimana visi pembangunan Kabupaten Inhil, olahraga bersama ini diselenggarakan dengan tujuan membangun kekompakan demi menuju Indragiri Hilir yang Maju, Bermarwah dan Bermartabat.\r\n\r\nKegiatan olahraga berupa senam bersama ini ditaja Korpri, PGRI, HNSI, IKA Unri dan Komisi Penanggulangan AIDS. Pembukaan kegiatan ditandai dengan pelepasan balon ke udara dan penyematan pita merah.\r\n\r\nMenurut Bupati Kabupaten Inhil, HM Wardan, kegiatan olahraga bersama kala itu, merupakan sebuah lambang kekompakan dalam menyatukan kekuatan. Hal tersebut, dikatakan Bupati tercermin dari pelaksanaan sebuah kegiatan oleh 5 organisasi yang berbeda.\r\n\r\nKegiatan yang diikuti oleh segenap unsur Forkopimda Kabupaten Inhil, jajaran Organisasi Perangkat Daerah di lingkungan Pemerintah Kabupaten Inhil serta organisasi lainnya ini, dinilai Bupati sebagai bentuk kebersamaan, kesatuan, untuk membangun Inhil yang maju, bermarwah dan bermartabat.\r\n\r\n“Contohnya seperti sapu, jika hanya satu tidak ada kekuatan tapi kalau sudah banyak dia punya kekuatan, bisa digunakan untuk menyapu. Inilah salah satu cara kita memupuk kebersamaan membangun negeri kita untuk mewujudkan visi,” ujar Bupati.\r\n\r\nSelain dilaksanakan dalam rangka menjalin soliditas, kegiatan olahraga bersama ini juga sekaligus bertujuan untuk memperingati Hari AIDS Sedunia. Untuk itu, Bupati berpesan kepada segenap masyarakat Kabupaten Inhil agar senantiasa menjaga diri dan keluarga dari bahaya HIV/AIDS, mengingat tingginya angka pengidap HIV/AIDS di Kabupaten Inhil yang mencapai lebih dari 200 orang.\r\n\r\n“Mari kita jaga anak-anak kita agar tidak terkena AIDS. Saya dapat data yang terkena HIV dan AIDS di Kabupaten Indragiri Hilir sudah melebihi dari 200 orang, ini bukan jumlah yang sedikit,” tegasnya.\r\n\r\nMasyarakat Kabupaten Inhil memadati lokasi Car Free Day sejak pukul 06.00 WIB untuk mengikuti kegiatan senam bersama. Ribuan masyarakat secara serentak menirukan gerakan senam yang diperagakan oleh instruktur.\r\n\r\nBermacam-macam doorprize yang disediakan oleh pihak penyelenggara menambah antusias warga masyarakat untuk turut berolahraga bersama.\r\n\r\nMenurut Sekretaris Daerah Kabupaten Inhil, H Said Syarifuddin, selaku Ketua Panitia Pelaksana, pihaknya telah menyebarkan sedikitnya 4000 kupon doorprize kepada masyarakat.\r\n\r\nKegiatan olahraga bersama ini juga dimeriahkan dengan adanya bazar dan pameran alat tangkap ikan tradisional serta berbagai olahan hasil perikanan.\r\n\r\nKomunitas Pancing dan Komunitas pencinta ikan hias juga tampak tidak ingin ketinggalan semarak kegiatan pada pagi itu. '),
(10, 'bengkalis', 'Kepala Dinas Sosial Martini menyarankan kepada insan pers untuk mempertanyakan kepada Gugus Tugas Percepatan Penanganan Covid-19 Kabupaten Bengkalis terkait belum disalurkannya Bantuan Sosial Tunai (BST) tahap II dan III untuk masyarakat Kelurahan yang terdampak Covid-19.\r\n\r\nAdapun pernyataan tersebut disampaikan Martini melalui aplikasi berbagi pesan WhatsApp saat dikonfirmasi oleh rekan-rekan media, Kamis, 16 Juli 2020.\r\n\r\n“Persyaratan untuk pencairan dana BST sudah beberapa kali kami ajukan karena ada yang harus diperbaiki. Terakhir tanggal 08 Juli 2020 kemaren untuk dibuatkan rekomendasinya. Tapi sampai sekarang belum ada beritanya,” jelas Martini.\r\n\r\nSelanjutnya, Martini menyarankan agar rekan-rekan media menanyakan kepada Gugus Tugas, karena ia sudah beberapa kali menanyakannya.\r\n\r\nDitempat terpisah, Ketua Koalisi Lintas Media Kabupaten Bengkalis Mulyadi menyesalkan atas pernyataan Martini tersebut.\r\n\r\nMenurut Mulyadi, penyaluran BST untuk seluruh Kelurahan yang ada di Kabupaten Bengkalis mutlak menjadi tanggung jawab Dinas Sosial.\r\n\r\n“Soal belum adanya tanggapan dari Gugus Tugas, itu bukan tanggung jawab media. Seharusnya, Dinas Sosial yang ditunjuk untuk menyalurkan BST tersebut harus tau kendalanya apa. Kenapa penyaluran BST tahap II dan III yang sejogyanya dibayarkan bulan Mei dan Juni tapi sampai sekarang belum juga disalurkan,” terang Mulyadi.\r\n\r\nSekarang sudah bulan Juli, seharusnya Pemerintah Kabupaten Bengkalis bisa menjelaskan kepada masyarakat apa yang menjadi kendalanya, tegas Mulyadi lagi.\r\n\r\nSebaiknya, lanjut Mulyadi, Pemerintah Kabupaten Bengkalis jangan hanya memberi harapan kepada masyarakat yang terdampak.\r\n\r\n“Tolonglah segera realisasikan. Itukan untuk masyarakat banyak. Jangan hanya bisa memberi harapan,” tegas Mulyadi.\r\n\r\nPenyaluran BST tahap I, II dan III, terang Mulyadi, adalah untuk bulan April, Mei dan Juni. Sekarang sudah bulan Juli. Sampai kapan masyarakat harus menunggu.\r\n\r\n“Masyarakat sangat butuh. Jangan ditahan-tahan penyalurannya. Dinas Sosial jangan lempar bola kepada Gugus Tugas. Masyarakat jangan dianggap sepele,” tegas Mulyadi kesal.\r\n\r\nKalau alokasi anggarannya sudah tidak ada, tolong jelaskan kepada masyarakat. Kalau masih ada, segera salurkan. Jadi masyarakat yang terdampak bisa menikmatinya, tutup Mulyadi.\r\n\r\n'),
(11, 'dprd bengkalis', 'Komisi IV DPRD Kabupaten Bengkalis melakukan rapat dengan Dinas Sosial terkait bantuan Covid-19 di Kabupaten Bengkalis di Ruang Banmus, Senin 13 April 2020.\r\n\r\nDalam rapat tersebut, Ketua Komisi IV Sofyan meminta kepada Dinas Sosial untuk menjelaskan kesiapan bantuan Covid-19 ini baik tunai maupun non tunai yang telah disampaikan serta kesiapan secara teknis sesuai distribusi supaya dapat dijelaskan kepada masyarakat, karena masyarakat sangat resah dengan kondisi saat ini dan berpengaruh terhadap perekonomian masyarakat.\r\n\r\n“Saya berharap kepada pihak Dinas Sosial agar segera mengeluarkan bantuan kepada masyarakat sesuai dengan data yang valid supaya tidak ada masyarakat yang tidak mendapatkan bantuan, harus dibagikan secara merata,” ungkap Sofyan.\r\n\r\nKemudian mengenai bantuan tersebut Wakil Ketua Komisi IV H. Samda meminta agar pembagian bantuan diberikan kepada masyarakat yang betul-betul membutuhkan, jangan sampai terjadi kesalahan karena banyak masyarakat yang mengeluh tidak mendapat bantuan.\r\n\r\nDijelaskan oleh pihak Dinas Sosial bahwa bantuan yang akan diberikan kepada masyarakat baik non tunai maupun Otonom tidak ada masalah karena sudah ditunjuk langsung Bank penyalurnya oleh Bupati yaitu Bank BRI dilanjutkan ke agen. Baznas juga membantu memberikan bantuan kepada masyarakat berupa sembako. Dan bantuan sembako tersebut akan diserahkan setelah Dinas Sosial menyerahkan data yang valid ke Baznas.\r\n\r\n“Setiap data yang masuk dari desa tetap kami terima dan apabila ada salah satu masyarakat yang tidak masuk dalam data tersebut atau tertinggal bisa diusulkan kembali,” tegas pihak Dinsos.\r\n\r\nSenada dengan pernyataan ketua komisi, dr. Morison Bationg Sihite mengingatkan agar Pihak Dinas Sosial segera memberikan bantuan kepada Masyarakat sebab wabah Covid-19 ini tidak diketahui kapan akan berakhir.\r\n\r\nDiakhir Rapat Ketua Komisi IV Sofyan bersama wakil Ketua H. Samda, Sekretaris Irmi Syakip Arsalan, dan anggota Drs. Elman, Zamzami Harun, Hj. Zahraini, dan Firman berharap agar setiap kegiatan di lapangan yang dilaksanakan oleh Dinas Sosial dapat melibatkan DPRD dan dapat menjalin Komunikasi yang lebih baik supaya tidak terjadi kesalahpahaman.'),
(12, 'peristiwa', 'Hari Dharma Samudera diperingati setiap tanggal 15 Januari setiap tahunnya sejak tahun 1962. Peringatan ini untuk mengenang peristiwa di Laut Arafuru. Pertempuran laut arafuru yang terjadi pada tanggal 15 januari 1962, merupakan peristiwa heroik dalam sejarah perjuangan bangsa Indonesia.\r\n\r\nTiga kapal cepat ALRI yaitu RI Harimau, RI Matjan Tutul, dan RI Matjan Kumbang berjibaku melawan tiga kapal kombatan utama dan sebuah Pesawat Udara Angkatan Laut Belanda. Ketiga kapal tersebut tergabung dalam satuan tugas chusus-s atau STC-9 dengan mengemban misi infiltrasi mendaratkan pasukan Angkatan Darat di Timur Kaimana sebagai langkah awal perjuangan Trikora.\r\n\r\nMeski digempur oleh kekuatan armada Belanda, Namun dibawah komando komodor Yos Sudarso, tidak ada kata menyerah. Walaupun pada akhirnya, RI Matjan tutul tenggelam secara gentle and brave bersama sang komodor Yos Sudarso dan seluruh awak kapal.\r\n\r\nMemperingati peristiwa tersebut, Lanal Ranai menggelar Upacara Hari Dharma Samudera 2019, di Dermaga Posal Penagi, Selasa, 15 Januari 2019 pagi.\r\n\r\nBertindak sebagai Inspektur Upacara, Danlanal Ranai, Harry Setyawan, membacakan Amanat Kepala Staf TNI AL Laksamana TNI Siwi Sukma Adji.\r\n\r\n” Upacara yang diselenggarakan setiap tahun ini, pada hakikatnya merupakan bentuk penghormatan kita semua terhadap para pahlawan bangsa, sekaligus untuk mengenang peristiwa yang terjadi di Laut Arafuru pada 57 tahun silam,” tutur Danlanal Harry.\r\n\r\nLanjutnya, Pertempuran penuh semangat membela negara di Laut Arafuru telah memberikan keteladanan sejati kepada kita tentang nilai dan semangat kejuangan, yakni sikap kesatria, rela berkorban dan tak pernah gentar menghadap‘ musuh dalam mempertahankan wilayah dan Kedaulatan Negara Kesatuan Republik Indonesia.\r\n\r\n” Oleh sebab itu, nilai-nilai kejuangan tersebut harus diwarisi oleh seluruh prajurit TNI Angkatan Laut, agar tetap tegar dan pantang menyerah dalam menghadapi berbagai tantangan,” pesan KSAL dalam Amanatnya.\r\n\r\nSelanjutnya Seiring dengan perkembangan teknologi yang begitu pesat dan pengaruh era globalisasi, tantangan kita sebagai garda pelindung keutuhan dan kedaulatan Negara Kesatuan Republik Indonesia akan menjadi semakin kompleks.\r\n\r\n” Melalui peringatan hari Dharma Samudera ini, saya menekankan kepada kita semua untuk mengaktualisasikan nilal-nilai kejuangan, patriotisme dan kepahlawanan serta nilal-nilai keteladanan yang telah diwariskan oleh para pendahulu kita. Hal tersebut sangat diperlukan dalam upaya mewujudkan TNI Angkatan Laut yang profesional dan modern serta berkemampuan proyeksi regional dan berkomitmen global,” kata Danlanal menutup amanat KSAL.\r\n\r\nUsai Upacara kegiatan dilanjutkan dengan pelaksanaan tabur bunga yang di pimpin langsung oleh Komandan Lanal Ranai Kolonel Laut (P), Harry setyawan, didampingi Ketua Jalasenastri Cabang 8 Korcab IV DJA I Ny. Winny Harry Setyawan, peserta upacara, serta Pengurus Jalasenastri Cabang 8 Korcab IV DJA I.'),
(13, 'opini', 'opini'),
(14, 'advetorial', 'advetorial'),
(15, 'media foto', 'media foto'),
(16, 'rilis', 'rilis'),
(17, 'tokoh', 'tokoh'),
(18, 'hari ini sejarah', 'hari ini sejarah'),
(19, 'inspirasi', 'inspirasi'),
(20, 'aok', 'aok'),
(21, 'raun wak', 'raun wak'),
(22, 'bakti tni polri', 'Ketua Dewan Perwakilan Rakyat Daerah (DPRD) Ferryandi mengucapkan selamat atas dilantiknya Presiden dan Wakil Presiden Republik Indonesia, Selasa, 22 Oktober 2019.\r\n\r\n“Selamat atas dilantiknya Bapak Ir. Joko Widodo dan Bapak Prof. Kh. Ma’ruf Amin sebagai Presiden dan Wakil Presiden yang kemarin baru saja dilantik,” ujanya.\r\n\r\nFerryandi yang baru saja mengemban tugas sebagai ketua DPRD Inhil mengapresiasi pelaksanaan pelantikan Presiden dan Wakil Presiden berjalan dengan aman dan kondusif.\r\n\r\nIa juga menyebutkan suasana pelantikan yang aman terkendali tersebut tidak terlepas dari peran TNI dan Polri yang bekerja keras di lapangan.\r\n\r\n“Saya ucapkan terimakasih kepada TNI dan Polri yang sudah bekerja keras mengawal pelaksanaan pelantikan hingga berjalan lancar aman dan kondusif,” jelasnya.\r\n\r\nFerryandi menambahkan, semoga kerjasama yang baik ini mampu membawa kemajuan buat negara Indonesia kedepannya.'),
(23, 'ekonomi politik', 'Tahun 2018, Indonesia memasuki tahun politik. Di sejumlah daerah, ada pesta rakyat memilih kepala daerah di wilayahnya untuk lima tahun ke depan.\r\n\r\nSetahun kemudian, pada 2019, Indonesia kembali memasuki tahun politik dengan digelarnya pemilihan umum (Pemilu) dan pemilihan presiden (Pilpres).\r\n\r\nSetiap kali menjelang pesta demokrasi di era reformasi ini ada fenomena baru. Dimana sejumlah pihak mengangkat isu kembangkitan Partai Komunis Indonesia (PKI) kembali mencuat. Melalui isu itu, lalu menyerang partai politik dan kandidat tertentu.\r\n\r\nDi samping itu, maraknya isu penyerangan terhadap tempat ibadah dan pemuka agama belakangan ini juga dikait – kaitkan dengan PKI. Ini merupakan taktik yang keji namun untuk masyarakat yang kurang berpendidikan, cara ini cukup efektif. Masyarakat mudah termakan isu meski merekapun tidak tahu komunisme itu apa.\r\n\r\nBegitu hangatnya isu ini hingga menjadi bagian pembahasan Presiden RI Joko Widodo (Jokowi) saat bertemu dengan ulama dari Kepri, Selasa, 27 Februari 2018.\r\n\r\nDalam pertemuan tersebut terkuat soal isu komunis yang digoreng menjadi senjata politik pihak-pihak tertentu yang ingin menyudutkan pemerintah.\r\n\r\n“Pak Presiden menyampaikan ke kami yang hadir soal klarifikasi isu Komunis, dan beberapa isu lain yang sering menyudutkan beliau di media sosial,” ujar Bambang Yulianto, Rabu, 28 Februari 2018.\r\n\r\nMenurut Bambang, memasuki momentum politik, media sosial kerap dibanjiri informasi Hoax yang menyesatkan. Untuk itu, Presiden mengajak para tokoh untuk bahu-membahu memberikan pendidikan politik yang baik kepada masyarakat.\r\n\r\n“Ya, pak Presiden meminta para tokoh dan ulama untuk turut serta menjadi benteng untuk menetralisir semua fitnah dan tuduhan yang tidak benar. Selama ini perhatian pemerintah kepada pesantren dan dunia pendidikan Islam tidak bisa diragukan lagi,” jelas Bambang.\r\n\r\nDikatakan Bambang, sejumlah tokoh Batam juga turut hadir dalam pertemuan tersebut dengan membawa isu dan keluhan masing-masing. Kesempatan untuk bertemu dengan Presiden benar-benar dimaksimalkan untuk kebutuhan bagaimana persoalan yang dihadapi masyarakat Kepulauan Riau, khususnya Batam, bisa lansung didengar oleh Presiden.'),
(24, 'pendidikan kesehatan', 'Badan Penyelenggara Jaminan Sosial (BPJS) Kesehatan akan melakukan penyesuaian peraturan kepegawaian pascaputusan Mahkamah Konstitusi (MK) yang membatalkan larangan pernikahan antar-karyawan sekantor.\r\n\r\nKepala Humas BPJS Kesehatan Nopi Hidayat mengatakan sebagai Badan Hukum Publik yang berada di bawah presiden, BPJS Kesehatan akan mengikuti peraturan dan perundang-undangan yang berlaku.\r\n\r\n“Secara prinsip kita lembaga pemerintah patuh pada peraturan dan perundang-undangan yang berlaku. Kalau terkait hal tersebut (aturan menikah sesama karyawan satu kantor) kalau memang dibutuhkan ada penyesuaian terhadap peraturan yang berlaku tentang kepegawaian, kita tidak akan bertentangan dengan peraturan dan ketentuan yang lebih tinggi,” kata Nopi, kepada Republika, Kamis 21 Desember 2017.\r\n\r\nSelama ini BPJS Kesehatan menerapkan aturan sesuai dengan yang tertulis di dalam UU ketenagakerjaan. Sama persis dengan aturan yang diberlakukan pemerintah. Di mana jika ada karyawan yang menikah dengan rekan kerja di kantor yang sama harus mengundurkan diri atau menerima pemutusan hubungan kerja.\r\n\r\n“Ketentuan di internal kita (sebelumnya) merujuk pada ketentuan yang berlaku di kementerian atau lembaga yang sudah ada. Kita ikuti rujukannya,” ujar Nopi.\r\n\r\nSeperti diketahui tepat satu pekan lalu yakni Kamis 14 Desember 2017 Mahkamah Konstitusi mengabulkan permohonan uji materi pasal 153 ayat 1 huruf F UU No 13 tahun 2003 tentang ketenagakerjaan. Yang mana aturan itu membatasi perkawinan pekerja dalam satu perusahaan.\r\n\r\nDengan amar putusan MK itu, kini perusahaan dilarang melakukan pemutusan hubungan kerja terhadap pekerja atau buruhnya yang mempunyai pertalian darah atau ikatan perkawinan dengan pekerja atau buruh lain di satu perusahaan.\r\n\r\nPermohonan uji materi pasal 153 ayat 1 huruf F UU Ketenagakerjaan itu diajukan oleh Jhoni Boetja dan tujuh rekannya sebagai Dewan Perwakilan Daerah dan Dewan Perwakilan Cabang Serikat Pekerja PLN. Pemohon merasa dirugikan dengan ketentuan a quo yang mempunyai kekuatan hukum tidak mengikat.'),
(25, 'teknologi', 'Digitalisasi akan menjadi salah satu terobosan dalam upaya meningkatkan produksi migas.\r\n\r\nKemampuan perusahaan menjalankan kegiatan lebih efisien, yang didukung penerapan operasional berbasis digital adalah sebuah keharusan, terlebih ketika industri hulu migas di seluruh dunia harus berjibaku, mempertahankan level operasional yang optimal, saat menghadapi wabah Pandemi Covid-19 dan penurunan harga minyak.\r\n\r\nDemikian salah satu kesimpulan dari diskusi dengan topik “Role of Digital & Technology to improve production and reserve”, pada rangkaian 2020 International Convention on Indonesian Upstream Oil & Gas yang diselenggarakan oleh SKK Migas, Jumat, 4 Desember 2020.\r\n\r\nPanel diskusi ini menghadirkan narasumber Jamie Webster dari Bonston Consulting Group, Shaharuddin Hamid Mustapha (Petronas), Emiliano Racano (ENI), Steve Freeman (Sclumberger), Rendra Utama (SKK Migas), Trudy Curtis (PPDM) dan Javier Farinez (BP).\r\n\r\nJamie mengatakan, teknologi merupakan hal penting untuk mendukung peningkatan produksi migas.\r\n\r\nOleh karena itu, data menjadi aset strategis dan pengolahan serta pemanfaatan yang dilakukan secara digital akan sangat mendukung perusahaan untuk mempercepat proses kerja maupun pengambilan keputusan.\r\n\r\n“Teknologi dan digitalisasi akan sangat membantu perusahaan, karena dapat digunakan untuk meminimalkan salah satu momok industri migas yaitu dry hole, termasuk menggunakan kecerdasan buatan baru (artificial intelligence) untuk mensimulasikan pemboran,” katanya,\r\n\r\nShaharudin dari Petronas menceritakan kisah sukses penggunaan teknologi dan digitalisasi yang kemudian menghasilkan efisiensi dan efektivitas, yang dalam jangka panjang menghasilkan efisiensi biaya.\r\n\r\nPada awalnya, Petronas menerapkan transformasi digital pada kegiatan peningkatan produksi.\r\n\r\nSemua fungsi di Petronas terkoneksi dalam suatu teknologi digital yang disimpan dalam cloud, sehingga dapat sharing data dan berinteraksi.\r\n\r\n“Sekarang keberhasilan digitalisasi untuk peningkatan produksi kami kembangkan untuk mendukung kegiatan Eksplorasi dan lainnya,” katanya.\r\n\r\nSaat ini ada banyak budaya dalam pengambilan keputusan karena dapat berbeda-beda ketika membaca sebuah data yang tersaji dalam laporan.\r\n\r\nDigitalisasi ini akan membantu mempercepat pengambilan keputusan, karena data telah diproses sedimikian rupa sehingga memudahkan.\r\n\r\nPenerapan salah satu teknologi artificial intelligence (AI) diharapkan dapat meningkatkan keberhasilan industri migas.\r\n\r\nAI memerikan akurasi, kualitas dan kecepatan pemrosesan data dan menyajikan data menjadi tampilan 3D sehingga memberikan perspektif yang lebih lengkap dalam mengambil keputusan.\r\n\r\nHal ini akan meningkatkan keberhasilan kegiatan pemboran, manfaat akan sangat dirasakan untuk pemboran eksplorasi.\r\n\r\nNarasumber sepakat bahwa aset hulu migas tidak lagi hanyalah cadangan yang ada, tetapi data juga menjadi aset yang akan memberikan keberhasilan dalam mengubah cadangan (reserve) menjadi produksi (production).\r\n\r\nBerdasarkan penelitian PPDM, suatu blok migas yang memiliki nilai aset US$ 470 miliar, maka nilai data itu sendiri akan mencapai US$ 155 miliar atau mencapai 233% dari asset cadangan migas.\r\n\r\nSaat ini PPDM bersama SKK Migas dan Pertamina sedang melakukan kegiatan pemrosesan data hulu migas.\r\n\r\nKepala Divisi MSTI SKK Migas Rendra Utama menyampaikan digitalisasi adalah bagian dari transformasi SKK Migas dan telah diterapkan secara berkelanjutan.\r\n\r\nManfaatnya sangat dirasakan dalam mendukung tugas SKK Migas melakukan pengawasan ke Kontraktor KKS. SKK Migas mendorong digitalisasi di KKKS dan integrasi dengan sistem yang ada di SKK Migas agar mempercepat proses, akurasi data dan pengambilan keputusan, serta tentu saja ada efisiensi proses yang menjadi nilai tambah industri hulu migas nasional.\r\n\r\nDisela-sela acara konvensi, Deputi Operasi SKK Migas Julius Wiratno menyampaikan pada umumnya industri hulu migas berada di remote area, maka keberhasilan menerapkan operasional secara digital akan sangat berdampak pada efektifitas dan efisiensi operasional.\r\n\r\n“Digitalisasi melalui integrated operation center (IOC) dan lainnya yang sudah dilakukan SKK Migas, sangat dirasakan manfaatnya, ditengah pandemi Covid-19 dan harga minyak yang masih rendah kinerja sampai triwulan 3 tahun 2020 dengan lifting minyak mencapai 100,3% serta prognosa proyek tahun 2020 yang akan bisa diselesaikan sebanyak 14 proyek dari target 12 menegaskan pentingnya digitalisasi”, pungkas Julius.\r\n\r\nTentang SKK Migas.\r\n\r\nSatuan Kerja Khusus Pelaksana Kegiatan Usaha Hulu Minyak dan Gas Bumi (SKK Migas) adalah institusi yang dibentuk oleh pemerintah Republik Indonesia melalui Peraturan Presiden (Perpres) Nomor 9 Tahun 2013 tentang Penyelenggaraan Pengelolaan Kegiatan Usaha Hulu Minyak dan Gas Bumi.\r\n\r\nSKK Migas bertugas melaksanakan pengelolaan kegiatan usaha hulu minyak dan gas bumi berdasarkan Kontrak Kerja Sama.\r\n\r\nPembentukan lembaga ini dimaksudkan supaya pengambilan sumber daya alam minyak dan gas bumi milik negara dapat memberikan manfaat dan penerimaan yang maksimal bagi negara untuk sebesar-besar kemakmuran rakyat.'),
(26, 'pariwisata', 'Olimpiade Pariwisata Nasional kembali digelar di UGM Yogyakarta. Perlombaan ini akan mengangkat dan mempromosikan pariwisata Indonesia.\r\n\r\nOlimpiade Pariwisata Nasional merupakan kegiatan tahunan yang diselenggarakan oleh Prodi D3 Kepariwisataan Sekolah Vokasi (SV) Universitas Gadjah Mada (UGM) Yogyakarta. Perlombaan ini sendiri sudah memasuki tahun keenam penyelenggaraan.\r\n\r\nDalam rilis pers yang diterima detikTravel, Selasa26 September 2017, Olimpiade Pariwisata UGM ke-6 ini merupakan olimpiade tingkat nasional yang ditujukan untuk siswa-siswi SMA dan SMK sederajat. Dengan tema ‘Harmoni Budaya dalam Pariwisata Kreatif’, olimpiade ini akan digelar pada Sabtu 14 Oktober  mendatang.\r\n\r\n“Harapan saya, semoga olimpiade pariwisata yang dilaksanakan oleh diploma kepariwisataan ini terlaksana dengan sukses dan selalu menjadi acara yang ditunggu-tunggu oleh siswa-siswi SMA dan SMK sederajat yang selalu ingin mengembangkan dan mempertahankan warisan kebudayaan yang ada di Indonesia,” ujar Mawar Lestari, Ketua Panitia kegiatan olimpiade ini.\r\nOlimpiade Pariwisata UGM menyelenggarakan beberapa lomba, antara lain Tari Kreasi, Karawitan, Presentasi Bahasa Inggris, Gagasan Tertulis, Mading 3D, dan Cipta Video. Lomba yang diselenggarakan mengangkat pariwisata Indonesia baik daerah maupun nasional.\r\n\r\nBerbeda dengan Olimpiade Pariwisata tahun lalu, ada satu lomba baru yaitu Cipta Video. Lomba cipta video yang dimaksud berupa video promosi pariwisata daerah.\r\n\r\nTechnical Meeting bagi peserta lomba juga telah digelar pada Jumat,22 September di Ruang Seminar Gedung Perpusatakaan Pusat Universitas Gadjah Mada. Acara ini adalah agenda wajib untuk mempertemukan peserta lomba untuk membahas masalah teknis lomba saat hari H nanti.\r\n\r\nAcara Technical Meeting ini mayoritas dihadiri oleh siswa-siswi SMA dan SMK sederajat yang berdomisili di DIY dan sekitarnya. Agenda ini dilaksanakan mulai pukul 13.00 – 16.00 WIB, dengan total peserta sebanyak 95 tim.\r\n\r\nBuat peserta yang berhalangan hadir, panitia juga memfasilitasi Technical Meeting melalui live streaming di akun sosial media Instagram @olimpiadepariwisata_ugm.\r\n\r\nLive Streaming ini sangat membantu peserta yang berdomisili luar DIY dan sekitarnya untuk tetap bisa mengikuti jalanya Technical Meeting. Para peserta juga berhak bertanya langsung melalui kolom komentar. Dengan adanya technical meeting ini diharapkan peserta lebih paham dan siap menghadapi lomba Olimpiade Pariwisata nanti.'),
(27, 'hiburan', 'Aturan main untuk tutup buka tempat hiburan malam (THM) sudah disepakati dan diatur dalam peraturan Walikota (Perwako) Batam. Meskipun begitu, tak dapat dihindari dan dipungkiri, ada saja oknum yang patut dicurigai akan melanggar aturan ini.\r\n\r\nUntuk itu, Generasi Anti Narkotika Nasional (GANN) Provinsi Kepri bersama Front Pembela Islam (FPI) serta Laskar Pembela Islam (LPI) turut serta membantu pemerintah.\r\n\r\nKetiga organisasi ini bersepakat untuk melakukan pengawasan terhadap oknum pengusaha yang bandel, membuka tempat usaha diluar kesepakatan yang tertuang dalam perwako.\r\n\r\nGANN Kepri yang dikomandoi, Amri Abdi Pilliang membawa puluhan massa menyisir sejumlah titik THM dan perjudian yang tak taat terhadap perwako.\r\n\r\n“Tujuan kita untuk memantau, mengawasi, dan mengimbau agar pemilik hiburan malam atau pun tempat judi gelper dan dadu tidak buka selama bulan Ramadhan,” ujar Amri.\r\n\r\nDikatakannya, bila ada tempat hiburan yang masih melanggar aturan, maka pihaknya akan memberikan peringatan. Lalu, hal ini dilaporkan kepada pihak Kepolisian.\r\n\r\n“Kegiatan ini akan dilaksanakan sampai berakhirnya bulan suci ramadhan,” katanya.\r\n\r\nPantauan di lapangan, sebelum bergerak, massa berkumpul di Markas GANN Kepri di Ruko Pandawa, Batuaji.\r\n\r\nDimana massa akan menyisir sejumlah tempat yang ada di kawasan Sagulung, Batuaji, Sekupang, Nagoya dan Jodoh. '),
(28, 'olahraga', 'Menteri Pemuda dan Olahraga Republik Indonesia (Menpora RI), Imam Nahrawi resmi membuka ajang olahraga antar wartawan yang bertajuk 2nd Journalist Games di Halaman Gedung Kemenpora, Senayan, Jakarta, Jumat 8 Desember 2017.\r\n\r\nDalam acara pembukaan tersebut, Imam Nahrawi juga kembali menyinggung olah raga ternyar di Indonesia, Headis.\r\n\r\n“Saya rasa olahraga Headis sangat cocok di Indonesia, karena untuk perlengakapan tidak begitu ribet, permainannya hanya menggunakan kepala. Kedepannya, kami (pemerintah) akan mendorong supaya olahraga ini bisa dikembangkan di Indonesia,” ujar Imam Nahrawi.\r\n\r\nOlahraga Headis sendiri merupakan perpaduan tenis meja dengan sepakbola yang cara permainannya hanya menggunakan kepala dengan cara disundul.\r\n\r\nPada kesempatan itu, Imam Nahwari juga sempat mencoba Headis. Menghadapi perwakilan pers, Imam Nahrawi terlihat sudah lihai memainkan olahraga itu hingga berhasil menang dengan dua gim langsung.\r\n\r\n2nd Journalist Games ini akan berlangsung pada 8-9 Desember 2017 dengan menggelar tiga cabang olahraga yakni Futsal, Badminton dan Traditional Games serta memperkenalkan olahraga baru yakni Headis.'),
(29, 'internasional', 'Kementerian Pariwisata telah mengumumkan 13 agenda pameran internasional di kawasan Eropa yang akan diikuti oleh Indonesia pada 2020. Agen perjalanan diminta segera mendaftarkan diri sesuai dengan area spesialisasi masing-masing.\r\n\r\nDirektur Eksekutif Asosiasi Travel Agent Indonesia (Astindo) Sjahrul Firdaus Faryd mengatakan, pemerintah RI tergolong jorjoran dalam mengeluarkan dana untuk promosi. Pemerintah Indonesia juga tergolong aktif dalam banyak agenda pameran pariwisata internasional.\r\n\r\n“Namun, dalam pelaksanaan promosi atau pameran, masih terkendala oleh adanya beberapa peserta dari agen perjalanan yang bidang bisnisnya bukan sepenuhnya di sektor inbound,” jelasnya, ketika ditemui dalam Familirization Trip Astindo di Johor, Malaysia, Kamis (29 Agustus 2019).\r\n\r\nDia mencontohkan, ketika mengikuti promosi wisata inbound ke beberapa negara, agen perjalanan yang ikut masih belum didominasi oleh agen perjalanan yang membidangi segmen pasar tersebut. Sementara itu, agen perjalanan wisata yang biasa menjual paket perjalanan inbound dari negara-negara terkait justru tidak ikut serta.\r\n\r\nHal tersebut, pada akhirnya mempengaruhi laju pertumbuhan wisatawan mancanegara yang masuk ke dalam negeri.\r\n\r\nAdapun pada 2020, Kementerian Pariwisata telah mengumumkan 13 agenda pameran internasional di kawasan Eropa yang dapat diikuti oleh pelaku agen perjalanan wisata Indonesia. Pameran tersebut digelar pada Januari—Maret 2020.\r\n\r\nPada Januari agenda pameran internasional itu digelar di Vienna, Austria: Utrecht, Belanda; Helsinski, Finlandia; Dusseldorf, Jerman; Madrid, Spanyol dan Istanbul Turki.\r\n\r\nSementara itu, pada Februari terdapat agenda pameran di Brussels, Belgia; Milan, Italia; Praha, Ceko; Muenchen, Jerman dan Herning, Denmark.\r\n\r\nSelanjutnya pada Maret, ada dua agenda pameran yang digelar di Berlin, Jerman dan Moskwa, Rusia.\r\n\r\n“Harapan kami, para pelaku agen perjalanan dapat diikutsertakan memasuki pasar sesuai dengan bisnis yang mereka garap, karena Kemenpar sudah menginformasikan dari jauh-jauh hari,” katanya.\r\n\r\n\r\n');

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_posts`
--

CREATE TABLE `dashboard_posts` (
  `id` int(11) NOT NULL,
  `post` longtext NOT NULL,
  `date_created` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dashboard_posts`
--

INSERT INTO `dashboard_posts` (`id`, `post`, `date_created`) VALUES
(6, 'Gubernur Kepri Bahtiar Baharuddin menegaskan bahwa Jembatan Batam Bintan sudah bisa dieksekusi mulai tahun 2021. Untuk mendukung tersambungnya dua pulau ini, Pemprov langsung mendukung dengan pembebasan lahan, amdal dan hal-hal teknis lainnya.\r\n\r\n“Praktis pada tahun 2021 tahapannya sudah dilaksanakan. Ini momentum besar yang harus benar-benar memberi manfaat bagi masyarakat Kepulauan Riau,” kata Bahtiar usai memimpin Rapat tentang Jembatan Batam Bintan, di Pelabuhan VIP Telaga Punggur, Batam, Rabu, 18 November 2020.\r\n\r\nRapat itu juga dihadiri Direktur Pembangunan Jembatan Dirjen Bina Marga Kementerian PUPR, Akhmad Cahyadi, Pjs. Bupati Bintan Buralimar, Kadis PU Kepri Abu Bakar, Kaban Barenlitbang Andre Rizal, Kadis Perhubungan Junaid. Hadir juga dari Distrik Navigasi Tanjungpinang, Kanwil BPN Kepri, Balai PJN, KSOP Batam, KPLP Tanjung uban, KUPP Tanjung Uban dan pihak terkait lainnya.\r\n\r\nUsai memimpin Rapat, Bahtiar langsung melakukan peninjauan titik-titik lokasi untuk menyambungkan Batam dan Bintan. Pertama di sekitar Batam, Tanjung Sauh, Pulau Buau dan di ujung Pulau Bintan.\r\n\r\nMenggunakan Kepri 01, Bahtiar yang didampingi Buralimar dan Abu Bakar berdiri di haluan kapal. Dari ujung kapal sambil berlayar pelan-pelan itu, Bahtiar ingin memastikan bahwa semua titik sudah tidak bermasalah lagi ketika eksekusi dilakukan. Termasuk saat Presiden Joko Widodo melakukan pemancangan perdana pembangunan ini.\r\n\r\nLebih dari satu jam di laut, antara jalur-jalur jembatan itu, Bahtiar yakin pembangunan ini memberi dampak ekonomi besar bagi Kepri, bahkan untuk Indonesia.\r\n\r\nMenurut Bahtiar, secara prinsip, seluruh masyarakat Kepri sangat mendukung program ini. Untuk anggaran tahun 2021, Bahtiar memastikan pembebasan lahan sudah dialokasikan.\r\n\r\nDalam rapat tersebut, hal-hal teknis seperti tinggi jembatan saat pasang tertinggi juga disepakati. Bahtiar ingin memastikan semua hal teknis itu dengan dokumen tertulis yang akan dikirimkan kepada Kementerian PUPR. Sehingga eksekusi 2021 tidak ada halangan lagi.\r\n\r\nMenurut Bahtiar, Jembatan Batam Bintan ini bukan hanya menyambungkan secara fisik antara Pulau Batam dan Bintan, ini merupakan jembatan ekonomi, jembatan kehidupan dan jembatan sosial budaya.\r\n\r\nBahkan Bahtiar memastikan pembangunan ini ikut mendorong peningkatan perekonomian serta mendukung kawasan pertahanan dan keamanan.\r\n\r\n“Jembatan ini akan membuat tujuan investasi internasional yang memang berkembang di kawasan sekitar semakin membesar. Investasi besar akan banyak yang datang,” kata Dirjen Polpum Kemendagri ini.\r\n\r\nMenurut lelaki kelahiran Bone Sulawesi Selatan ini, pembangunan jembatan ini mempunyai nilai strategis. Bukan hanya untuk Kepri, tetapi juga Indonesia. Kontribusinya akan sangat besar bagi negara ini.\r\n\r\nMalah ketika jembatan ini sudah beroperasi, Bahtiar yakin pertumbuhan ekonomi Kepri akan semakin besar. Melebihi pertumbuhan nasional.\r\n\r\n“Kalau jembatan ada, pertumbuhan Kepri akan di atas 10 persen. Saya yakin itu bisa. Karena memberi efek yang sangat kuat. Kontribusi pada PDRB nasional sangat besar,” kata suami Shofa Marwa ini.\r\n\r\nBahtiar juga ingin memastikan bahwa pembangunan jembatan ini akan memberi keuntungan secara hukum ekonomi untuk Batam dan Bintan. Integrasi hukum ekonomi, di Bintan akan selesai dengan kehadiran jembatan ini.\r\n\r\n“Implementasi UU Ciptaker untuk kemakmuran Kepri bisa dilaksanakan. Termasuk satu kesatuan ekonomi. Bahwa dua pulau ini seluruhnya FTZ atau tidak sama sekali,” kata Bahtiar.\r\n\r\nKarena bagi Bahtiar pembangunan itu harus menyelesaikan masalah. Bukan menimbulkan masalah baru. Karena itu perencanaannya adalah untuk menyambut perkembangan dan kemajuan Kepri ke depan. Dengan pertumbuhan ekonomi dan pariwisata yang semakin besar.\r\n\r\n“Insya Allah kehadiran jembatan ini harus benar benar bermanfaat bagi masyarakat Kepri,” kata Bahtiar.\r\n\r\nSetelah melakukan pengecekan, Bahtiar memastikan bahwa tempat untuk titik jembatan itu sudah disiapkan secara baik. Relatif tak ada kendala. Bahkan Bahtiar mengungkapkan bahwa indah sekali tempatnya.\r\n\r\nBahtiar pun menegaskan lagi bahwa kalau diwujudkan segera, akan menjadi pemicu dan pemacu untuk ekonomi nasional.\r\n\r\nKami dukung penuh rencana pemerintah pusat untuk merealisasi jembatan ini. Lahan sudah kami siapkan. Demikian juga kajian amdal. Kami berharap Pak Menteri PUPR meninjau lokasi,” kata Bahtiar.\r\n\r\nDalam kesempatan itu, Direktur Pembangunan Jembatan Akhmad Cahyadi mengatakan sangat senang dengan semangat dan dukungan Bahtiar dan masyarakat Kepri untuk percepatan mewujudkan jembatan ini. Dia juga memastikan bahwa tahun 2021 lelang pembangunan ini akan dilakukan. Apalagi jika semua kebutuhan sudah disiapkan.\r\n\r\nAkhmad, memastikan bahwa Jembatan Batam Bintan ini adalah jembatan solusi. Akan memberi manfaat jangka panjang yang sangat besar. Untuk Kepri dan bangsa ini.', '2020-11-22 07:41:41.644560');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL
) ;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2020-09-29 14:31:49.523213', '3', 'andikart', 3, '', 4, 1),
(2, '2020-10-01 13:23:25.872080', '2', 'andika', 2, '[{\"changed\": {\"fields\": [\"password\"]}}]', 4, 1),
(3, '2020-10-06 11:27:24.595194', '2', 'andika', 2, '[{\"changed\": {\"fields\": [\"password\"]}}]', 4, 1),
(4, '2020-10-06 14:19:04.859731', '5', 'ricky', 3, '', 4, 1),
(5, '2020-10-06 14:19:12.060510', '4', 'rekatias', 3, '', 4, 1),
(6, '2020-10-06 14:19:20.712645', '6', 'reka', 3, '', 4, 1),
(7, '2020-10-10 15:32:33.250832', '1', 'admin', 1, '[{\"added\": {}}]', 3, 1),
(8, '2020-10-10 15:33:56.165823', '2', 'editor', 1, '[{\"added\": {}}]', 3, 1),
(9, '2020-10-10 15:34:11.183739', '1', 'admin', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 4, 1),
(10, '2020-10-10 15:34:20.013391', '8', 'andika', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'dashboard', 'category'),
(9, 'dashboard', 'gnbresult'),
(10, 'dashboard', 'mktest'),
(11, 'dashboard', 'mktrain'),
(8, 'dashboard', 'posts'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2020-09-27 12:14:03.276305'),
(2, 'auth', '0001_initial', '2020-09-27 12:14:05.884058'),
(3, 'admin', '0001_initial', '2020-09-27 12:14:16.598196'),
(4, 'admin', '0002_logentry_remove_auto_add', '2020-09-27 12:14:18.455760'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2020-09-27 12:14:18.523111'),
(6, 'contenttypes', '0002_remove_content_type_name', '2020-09-27 12:14:19.430572'),
(7, 'auth', '0002_alter_permission_name_max_length', '2020-09-27 12:14:19.546719'),
(8, 'auth', '0003_alter_user_email_max_length', '2020-09-27 12:14:19.794384'),
(9, 'auth', '0004_alter_user_username_opts', '2020-09-27 12:14:19.853677'),
(10, 'auth', '0005_alter_user_last_login_null', '2020-09-27 12:14:20.797514'),
(11, 'auth', '0006_require_contenttypes_0002', '2020-09-27 12:14:20.866922'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2020-09-27 12:14:20.939348'),
(13, 'auth', '0008_alter_user_username_max_length', '2020-09-27 12:14:21.059296'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2020-09-27 12:14:22.041550'),
(15, 'auth', '0010_alter_group_name_max_length', '2020-09-27 12:14:22.305791'),
(16, 'auth', '0011_update_proxy_permissions', '2020-09-27 12:14:22.402112'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2020-09-27 12:14:22.644276'),
(18, 'sessions', '0001_initial', '2020-09-27 12:14:23.146106'),
(19, 'dashboard', '0001_initial', '2020-10-09 09:08:22.045103'),
(20, 'dashboard', '0002_posts', '2020-10-27 07:58:31.853819'),
(21, 'dashboard', '0003_gnbresult', '2020-11-20 13:18:50.483500'),
(22, 'dashboard', '0004_mktest_mktrain', '2021-01-12 05:18:40.163800');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('1nki7lo7mbxsqfbdmxxodz2wlcn0u5qu', '.eJxVjDkOwyAUBe9CHSEwq12mzxnQBz4xWSAyuIpy99iSi6SdmffexMHaZ7c2XFyOZCKWnH6Zh3DHsot4g3KtNNTSl-zpntDDNnqpER_no_07mKHN25pL5k2CEVKwTBhUyJFbllDxQRuZBm4TqDB6HVTUUUFiklk-BLnBMKj9tGFruRaXS-6u5ye2Ds-XIxPXzEjBmNDUGm2EsJ8vaM1GLA:1kmbyv:omTgL-uYZGjsVVPpDX2zLqu5EdCSzXO3N-zsE75oR4Q', '2020-12-22 12:20:37.318950'),
('96bm323j1j8rqv7uozmrz4memekoqzh5', '.eJxVjEsOAiEQBe_C2hAG5efSvWcgTXcjowaSYWZlvLuSzEK3r6reS0TY1hK3zkucSZzFJA6_WwJ8cB2A7lBvTWKr6zInORS50y6vjfh52d2_gwK9jBpY06S19tpBZmWYMJBKFjF4QntyyWdrcvJHtiF4A6zQB2ccfQsM4v0BAvg4XA:1kWdp4:tCjwUEr-uIFIC9-_ylVDabzUJtmN-HFV9R_fzMa8iuE', '2020-11-08 11:04:26.630564'),
('af8c6rg3lphk9mlx8kz9lo1lxx8gsggx', '.eJxVjEEOwiAQRe_C2hBABqhL956BDMMgVUOT0q6Md7dNutDte-__t4i4LjWunec4ZnERQZx-WUJ6cttFfmC7T5KmtsxjknsiD9vlbcr8uh7t30HFXre1tir5ggMWCursGVizDqowaOO8LUaHgkBDcgTZZcCirArakN0gGRCfL-rKN9Q:1kclkk:UccHpHLPkvbqENLvEUd9Jqj-OyPnvzhe2OydFJBwFSo', '2020-11-25 08:45:18.443447'),
('im9zsc3chtesv1n0ku6pno2cejfkwnu3', '.eJxVjDsOwyAQRO9CHSEWg8Eu0-cMaA1LTD4QGVxFuXtsyUXSTPHezLyZw7XNbq20uBTYyCw7_bIJ_Z3yLsIN87VwX3Jb0sT3Cj9s5ZcS6HE-un8HM9Z5W4MSk4k4YPRWdIY0AYEVkTTI3qgowUbUfph6r0MfNEahhAXp1Qa91PtppVpTyS7l1FxLT6oNny_HRuhBDhqM6PgWqjPd5wtorkYg:1l9mQ3:r2CcugP7uTQLC3ghLMWtOzm2rV3YeOL6SdBhz4alsP0', '2021-02-24 17:08:23.268172'),
('kcz1chrprm9cyfjqcamv6557huywtg89', '.eJxVjDsOwjAQBe_iGlmE-LOmpOcM1np3jQPIluKkQtwdIqWA9s3Me6mI61Li2mWOE6uzOqnD75aQHlI3wHest6ap1WWekt4UvdOur43ledndv4OCvXxrErAiKcMxoIMAPFJ2I1FyGT2ASQDE3picma0BDzwMDKMQBu8tZ_X-ABJQOP8:1kPlFy:LSQ_OZbdrHNm0xE4v7KaJSbcoGtS30SzFigTrn4URkk', '2020-10-20 11:35:46.989787'),
('r578d8jb54elvgyh8pr1nx6q5lgzavwm', '.eJxVjMEOwiAQBf-FsyGwAqU9evcbyBYWi1owhZ6M_26b9KDXmXnvzRyubXJrpcWlwAZm2emXjegflHcR7phvhfuS25JGvif8sJVfS6Dn5Wj_Dias07aWSoxdxB6jt-LckSZJ0opIWoLpVARpI2rfj8brYILGKJSwErzaoAe9n1aqNZXsUk7NtTRTbTi_HBukkUIpEAa4tSAA1OcLaExGGA:1kzFXy:LwKqc1C2Jxh4-4T_nyjZSsr3SUO4GX2DWezBxI2oq8Y', '2021-01-26 16:01:02.892032'),
('rpuxogzgf4afdaunxlpps4l2uu6el2sw', '.eJxVjEsOAiEQBe_C2hBoBtK4dO8ZJg10y6iBZD4r4911klno9lXVe6mRtrWO28LzOBV1VladfrdE-cFtB-VO7dZ17m2dp6R3RR900dde-Hk53L-DSkv91hiCJZLkiJPYguCNBHbOuwSSIUcgzAyBcRgCRyNGAH1MSBZFGNT7A_pIOGo:1kMtGp:mRcWChqlz2wwGG0AnFvmy99oVgPGugu5GqaXDk_gEHM', '2020-10-12 13:32:47.944522'),
('t8tr2mjghw0j829j2pdynrmxdsz2ex98', '.eJxVjEsOAiEQBe_C2hAG5efSvWcgTXcjowaSYWZlvLuSzEK3r6reS0TY1hK3zkucSZzFJA6_WwJ8cB2A7lBvTWKr6zInORS50y6vjfh52d2_gwK9jBpY06S19tpBZmWYMJBKFjF4QntyyWdrcvJHtiF4A6zQB2ccfQsM4v0BAvg4XA:1kRXXR:M2NOpSUsBhpmu4a569YNi3mBg4j1ngA4133eiT0ViUw', '2020-10-25 09:21:09.768204');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `dashboard_category`
--
ALTER TABLE `dashboard_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dashboard_gnbresult`
--
ALTER TABLE `dashboard_gnbresult`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dashboard_mktest`
--
ALTER TABLE `dashboard_mktest`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dashboard_mktrain`
--
ALTER TABLE `dashboard_mktrain`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dashboard_posts`
--
ALTER TABLE `dashboard_posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dashboard_category`
--
ALTER TABLE `dashboard_category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `dashboard_gnbresult`
--
ALTER TABLE `dashboard_gnbresult`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dashboard_mktest`
--
ALTER TABLE `dashboard_mktest`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `dashboard_mktrain`
--
ALTER TABLE `dashboard_mktrain`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `dashboard_posts`
--
ALTER TABLE `dashboard_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
