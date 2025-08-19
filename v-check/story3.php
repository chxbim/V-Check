<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Story 3 - V-Check</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;700&display=swap" rel="stylesheet" />
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      background-color: #a3a96e;
      color: white;
      font-family: 'Poppins', sans-serif;
      height: 100vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      text-align: center;
      position: relative;
      overflow: hidden;
      padding: 20px;
    }

    .skip {
      position: absolute;
      top: 20px;
      right: 20px;
      color: white;
      font-size: 0.95rem;
      text-decoration: none;
      font-weight: 500;
      opacity: 0.8;
    }

    .skip:hover {
      opacity: 1;
      text-decoration: underline;
    }

    .top-illustration {
      margin-bottom: 20px;
    }

    .top-illustration img {
      width: 120px;
      opacity: 0;
      transform: scale(0.95);
      animation: fadeInOyen 9s ease forwards;
      animation-delay: 0.5s;
      animation-fill-mode: forwards;
    }

    @keyframes fadeInOyen {
      to {
        opacity: 1;
        transform: scale(1);
      }
    }

    .line {
      font-size: 1.2rem;
      margin: 6px 0;
      opacity: 0;
      transform: translateY(20px);
      transition: opacity 1s ease, transform 1s ease;
    }

    .line.show {
      opacity: 1;
      transform: translateY(0);
    }

    .hint {
      position: absolute;
      bottom: 30px;
      font-size: 0.9rem;
      opacity: 0.8;
    }

    body:hover {
      cursor: pointer;
    }
  </style>
</head>

<body onclick="window.location.href='login.php'">

  <a href="login.php" class="skip">Skip ></a>

  <div class="top-illustration">
    <img src="assets/oyen_happy.png" alt="Oyen Siap Berjuang" />
  </div>

  <div class="line" id="line1">Smartphone-mu kini terhubung dengan Oyen.</div>
  <div class="line" id="line2">Setiap kehadiranmu memberi kekuatan padanya.</div>
  <div class="line" id="line3">Kesehatannya tumbuh pada langkahmu,</div>
  <div class="line" id="line4">...apa yang menunggu kalian di depan?</div>

  <div class="hint">Tekan di mana pun untuk lanjut &gt;</div>

  <script>
    const delays = [0, 1500, 3000, 4500];
    for (let i = 0; i < 4; i++) {
      setTimeout(() => {
        document.getElementById(`line${i + 1}`).classList.add('show');
      }, delays[i]);
    }
  </script>

</body>
</html>
