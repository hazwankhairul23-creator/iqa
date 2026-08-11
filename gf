<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Be My Girlfriend?</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Dancing+Script:wght@600;700&family=Poppins:wght@300;400;600&display=swap');

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      background: linear-gradient(135deg, #4a0e17, #2a080c);
      font-family: 'Poppins', sans-serif;
      color: #fff;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow-x: hidden;
    }

    .screen {
      display: none;
      width: 100%;
      max-width: 700px;
      padding: 20px;
      text-align: center;
      animation: fadeIn 0.6s ease-in-out forwards;
    }

    .active {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(10px); }
      to { opacity: 1; transform: translateY(0); }
    }

    /* Screen 1: Mailbox / Envelope */
    .mailbox-card {
      background: #8b1e2b;
      padding: 40px;
      border-radius: 20px;
      border: 3px solid #d4a359;
      box-shadow: 0 10px 30px rgba(0,0,0,0.5);
      cursor: pointer;
      transition: transform 0.3s ease;
      width: 320px;
    }

    .mailbox-card:hover {
      transform: scale(1.05);
    }

    .envelope-icon {
      font-size: 80px;
      margin-bottom: 10px;
    }

    /* Screen 2: Love Letter */
    .letter-container {
      background: #fff8f0;
      color: #333;
      padding: 35px;
      border-radius: 12px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.4);
      text-align: left;
      font-family: 'Dancing Script', cursive;
      font-size: 1.4rem;
      line-height: 1.6;
      position: relative;
    }

    .letter-container h2 {
      text-align: center;
      margin-bottom: 20px;
      color: #a82335;
      font-size: 2.2rem;
    }

    .btn {
      margin-top: 25px;
      padding: 12px 25px;
      background-color: #a82335;
      color: white;
      border: none;
      border-radius: 25px;
      font-family: 'Poppins', sans-serif;
      font-weight: 600;
      font-size: 1rem;
      cursor: pointer;
      transition: background 0.3s;
      align-self: center;
    }

    .btn:hover {
      background-color: #781523;
    }

    /* Screen 3: Ticket Proposal */
    .ticket {
      background: #fce4e8;
      color: #a82335;
      border: 3px dashed #a82335;
      border-radius: 20px;
      padding: 40px 30px;
      width: 100%;
      max-width: 480px;
      box-shadow: 0 15px 35px rgba(0,0,0,0.5);
      position: relative;
    }

    .ticket h2 {
      font-family: 'Dancing Script', cursive;
      font-size: 3rem;
      margin-bottom: 10px;
    }

    .ticket-sub {
      color: #666;
      font-size: 0.9rem;
      margin-bottom: 30px;
    }

    .buttons-container {
      display: flex;
      justify-content: center;
      gap: 20px;
      position: relative;
      min-height: 60px;
    }

    .btn-yes {
      background-color: #28a745;
      color: white;
      padding: 12px 30px;
      border: none;
      border-radius: 25px;
      font-size: 1.1rem;
      font-weight: bold;
      cursor: pointer;
    }

    .btn-no {
      background-color: #dc3545;
      color: white;
      padding: 12px 30px;
      border: none;
      border-radius: 25px;
      font-size: 1.1rem;
      font-weight: bold;
      position: absolute;
      transition: all 0.2s ease;
    }

    /* Screen 4: Celebration / Gifts Hub */
    .gifts-grid {
      display: flex;
      gap: 20px;
      justify-content: center;
      margin-top: 25px;
      flex-wrap: wrap;
    }

    .gift-card {
      background: #fff;
      color: #333;
      width: 140px;
      height: 180px;
      border-radius: 12px;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      box-shadow: 0 8px 20px rgba(0,0,0,0.3);
      transition: transform 0.3s;
    }

    .gift-card:hover {
      transform: translateY(-8px);
    }

    .gift-card span {
      font-size: 3rem;
    }

    .gift-card p {
      margin-top: 10px;
      font-weight: 600;
      font-size: 0.9rem;
      color: #a82335;
    }

    /* Modal Overlay for Gifts */
    .modal {
      display: none;
      position: fixed;
      top: 0; left: 0;
      width: 100vw; height: 100vh;
      background: rgba(0,0,0,0.8);
      justify-content: center;
      align-items: center;
      z-index: 100;
    }

    .modal-content {
      background: #fff;
      color: #333;
      padding: 30px;
      border-radius: 15px;
      max-width: 500px;
      width: 90%;
      text-align: center;
      position: relative;
    }

    .close-btn {
      position: absolute;
      top: 10px; right: 15px;
      font-size: 1.5rem;
      cursor: pointer;
      color: #888;
    }

    .photo-placeholder {
      width: 100%;
      height: 200px;
      background: #eee;
      border-radius: 8px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #888;
      margin-top: 15px;
    }
  </style>
</head>
<body>

  <!-- STEP 1: Mailbox -->
  <div id="step1" class="screen active">
    <div class="mailbox-card" onclick="goToStep(2)">
      <div class="envelope-icon">💌</div>
      <h2>To: Someone Special</h2>
      <p style="margin-top: 10px; font-size: 0.85rem; opacity: 0.8;">Click to open</p>
    </div>
  </div>

  <!-- STEP 2: Love Letter -->
  <div id="step2" class="screen">
    <div class="letter-container">
      <h2>Dearest [Her Name],</h2>
      <p>
        Writing this, I find myself thinking about where we've been and about all the moments we have yet to share. 
        Thank you for being the person I want to experience it all with. You have a way of making the simplest moments feel like a celebration.
      </p>
      <br>
      <p>With all my love,<br><strong>[Your Name]</strong> ❤️</p>
    </div>
    <button class="btn" onclick="goToStep(3)">Check it out! ✨</button>
  </div>

  <!-- STEP 3: Proposal Ticket -->
  <div id="step3" class="screen">
    <div class="ticket">
      <h2>Will you be my girlfriend?</h2>
      <p class="ticket-sub">Unfortunately, you have no other choice but to say yes...</p>
      
      <div class="buttons-container">
        <button class="btn-yes" onclick="goToStep(4)">YES!</button>
        <button id="noBtn" class="btn-no" onmouseover="moveNoButton()" onclick="moveNoButton()">NO</button>
      </div>
    </div>
  </div>

  <!-- STEP 4: Gifts Hub -->
  <div id="step4" class="screen">
    <h1 style="font-family: 'Dancing Script', cursive; font-size: 3rem;">Yay! Thank you for saying YES! ❤️</h1>
    <p style="margin-top: 10px; opacity: 0.9;">I have a few surprise gifts for you:</p>

    <div class="gifts-grid">
      <div class="gift-card" onclick="openModal('flowers')">
        <span>💐</span>
        <p>Flowers</p>
      </div>
      <div class="gift-card" onclick="openModal('pictures')">
        <span>📸</span>
        <p>Our Memories</p>
      </div>
      <div class="gift-card" onclick="openModal('music')">
        <span>🎵</span>
        <p>Our Song</p>
      </div>
    </div>
  </div>

  <!-- Modal -->
  <div id="giftModal" class="modal">
    <div class="modal-content">
      <span class="close-btn" onclick="closeModal()">&times;</span>
      <div id="modalBody"></div>
    </div>
  </div>

  <script>
    function goToStep(stepNumber) {
      document.querySelectorAll('.screen').forEach(screen => {
        screen.classList.remove('active');
      });
      document.getElementById('step' + stepNumber).classList.add('active');
    }

    // Make the "NO" button run away when hovered or clicked
    function moveNoButton() {
      const noBtn = document.getElementById('noBtn');
      const container = document.querySelector('.buttons-container');
      const containerRect = container.getBoundingClientRect();

      const randomX = Math.floor(Math.random() * (containerRect.width - 80)) - (containerRect.width / 2 - 40);
      const randomY = Math.floor(Math.random() * 100) - 50;

      noBtn.style.transform = `translate(${randomX}px, ${randomY}px)`;
    }

    // Modal logic for surprise gifts
    function openModal(type) {
      const modal = document.getElementById('giftModal');
      const body = document.getElementById('modalBody');

      if (type === 'flowers') {
        body.innerHTML = `
          <h3>Flowers for the most amazing girl! 🌹</h3>
          <div class="photo-placeholder" style="font-size: 4rem; background: #ffe6e8;">💐🌸🌺</div>
          <p style="margin-top: 15px;">I hope this brings a smile to your face!</p>
        `;
      } else if (type === 'pictures') {
        body.innerHTML = `
          <h3>Favorite Pictures 📸</h3>
          <div class="photo-placeholder">Replace this box with your favorite photos together!</div>
        `;
      } else if (type === 'music') {
        body.innerHTML = `
          <h3>This song made me think of you... 🎶</h3>
          <p style="margin-top: 10px; font-weight: bold;">"Isn't She Lovely" - Stevie Wonder</p>
          <div class="photo-placeholder" style="background: #181818; color: #fff;">
            ▶️ Insert Spotify / YouTube Embed Code Here
          </div>
        `;
      }

      modal.style.display = 'flex';
    }

    function closeModal() {
      document.getElementById('giftModal').style.display = 'none';
    }
  </script>
</body>
</html>