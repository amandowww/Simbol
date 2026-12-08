<!-- ======= Hero Section ======= -->
<section id="hero" style="background-image: url('assets/img/hero.jpg');background-size:cover;">

  <div class="container">
    <div class="row">
      <div class="col-lg-6 pt-5 pt-lg-0 order-2 order-lg-1 d-flex flex-column justify-content-center" data-aos="fade-up">
        <div>
          <h1 class="text-white">Bimbingan <b style="color: yellow">Skripsi</b> Online</h1>
          <h2 class="text-white"><span style="border: 1px solid #fff;padding: 3px;border-top-right-radius: 20px;border-bottom-left-radius: 20px;background: black">TEKNOLOGI INFORMASI UBB</span></h2>
          <a href="#about" class="btn-get-started scrollto">Mulai Bimbingan</a>
        </div>
      </div>
      <div class="col-lg-6 order-1 order-lg-2 hero-img" data-aos="fade-left">
        <!-- <img src="front/assets/img/hero-img.png" class="img-fluid" alt=""> -->
        <img src="logo.png" class="img-fluid">

      </div>
    </div>
  </div>

</section><!-- End Hero -->

<main id="main">

  <!-- ======= About Section ======= -->
  <section id="about" class="about">
    <div class="container">

      <div class="row">
        <div class="col-lg-6" data-aos="zoom-in">
          <img src="assets/img/about.jpg" class="img-fluid" alt="">
        </div>
        <div class="col-lg-6 d-flex flex-column justify-contents-center" data-aos="fade-left">
          <div class="content pt-4 pt-lg-0">
            <h3>Visi & Misi TI UBB</h3>
            <p class="fst-italic">
              Program Studi Teknologi Informasi yang unggul dalam menyelenggarakan Pendidikan, Pengabdian dan Riset di bidang Teknologi Informasi yang dikenal dan diakui di tingkat Nasional dan Internasional dengan mengintegrasikan nilai moral, mental dan intelektual dalam membangun bangsa pada Tahun 2032.
            </p>
            <ul>
              <li><i class="bi bi-check-circle"></i> Menyelenggarakan proses pendidikan untuk menghasilkan lulusan yang kompeten dalam bidang Teknologi Informasi yang dapat diimplementasikan untuk kepentingan bangsa.</li>

              <li><i class="bi bi-check-circle"></i> Menyelenggarakan riset Teknologi Informasi yang mencirikan ilmu pengetahuan Teknologi Platform dan Algoritma dan Kompleksitas.
              </li>

              <li><i class="bi bi-check-circle"></i> Mengaplikasikan ilmu pengetahuan Teknologi Informasi kepada masyarakat, pemerintah, serta sektor swasta guna mendukung pembangunan berkelanjutan.
              </li>

              <li><i class="bi bi-check-circle"></i> Mengelola program studi yang berlandaskan asas keterbukaan, akuntabel, efektif, efisien, dan terintegrasi.
              </li>

            </ul>
          </div>
        </div>
      </div>

    </div>
  </section><!-- End About Section -->



  <!-- ======= Services Section ======= -->
  <section id="services" class="services">
    <div class="container">

      <div class="section-title" data-aos="fade-up">
        <h2>Persyaratan Bimbingan</h2>
        <p>Pastikan anda telah memenuhi persyaratan berikut ini sebelum memutuskan untuk membuat akun baru.. </p>
      </div>

      <div class="row">
        <?php
        foreach ($result as $d): ?>
          <div class="col-md-6 col-lg-3 d-flex align-items-stretch mb-5 mb-lg-0" data-aos="zoom-in">
            <div class="icon-box icon-box-pink">
              <div class="icon"><i class="bx bx-file"></i></div>
              <h4 class="title"><a href=""><?= $d['judul'] ?></a></h4>
              <p class="description"><?= $d['isi'] ?></p>
            </div>
          </div>
        <?php endforeach; ?>

      </div>

    </div>
  </section><!-- End Services Section -->



</main><!-- End #main -->