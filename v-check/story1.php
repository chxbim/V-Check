<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Intro 1 - V-Check</title>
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
      position: relative;
      padding: 20px;
      text-align: center;
      overflow: hidden;
    }

    .line {
      font-size: 1.2rem;
      margin: 10px 0;
      opacity: 0;
      transform: translateY(20px);
      transition: opacity 0.6s ease, transform 0.6s ease;
    }

    .line.show {
      opacity: 1;
      transform: translateY(0);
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
<body onclick="window.location.href='story2.php'">

  <a href="login.php" class="skip">Skip ></a>

  <div class="line" id="line1">Dirgantara nusantara memeluk kehadiranmu,</div>
  <div class="line" id="line2">Segenggam kisah menanti tuk dirajut pun mengikuti.</div>
  <div class="line" id="line3">UPN "Veteran" Jawa Timur, mereka bilang...</div>
  <div class="line" id="line4">Tempatmu berpijak, dunia belajarmu yang baru.</div>

  <div class="hint">Tekan di mana pun untuk lanjut &gt;</div>

  <script>
    const delays = [0, 1500, 3000, 4500]; // ms per baris
    for (let i = 0; i < 4; i++) {
      setTimeout(() => {
        document.getElementById(`line${i + 1}`).classList.add('show');
      }, delays[i]);
    }
  </script>

</body>
</html>
