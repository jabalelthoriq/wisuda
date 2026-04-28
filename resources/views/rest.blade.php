<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <title>Live Wisuda</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    html, body {
      height: 100%;
      font-family: sans-serif;
    }

    /* FULLSCREEN SECTION */
    #home {
      width: 100%;
      height: 100vh;
      position: relative;
      overflow: hidden;
    }

    .fill {
      position: absolute;
      inset: 0;
      background: url('/img/wisuda45.jpg') no-repeat center center;
      background-size: cover; /* 🔥 penting */
    }

    /* overlay biar elegan */
    .overlay {
      position: absolute;
      inset: 0;
      background: rgba(0,0,0,0.0);
    }

    /* contoh text (optional nanti bisa diisi nama wisudawan) */
    .content {
      position: absolute;
      inset: 0;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      text-align: center;
      z-index: 2;
      flex-direction: column;
    }

    .title {
      font-size: 48px;
      font-weight: bold;
      letter-spacing: 2px;
    }

    .subtitle {
      margin-top: 10px;
      font-size: 18px;
      opacity: 0.8;
    }
  </style>
</head>
<body>

<section id="home">
  <div class="fill"></div>
  <div class="overlay"></div>

</section>

</body>
</html>