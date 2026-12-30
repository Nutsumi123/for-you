<!doctype html>
<html lang="th">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>มีเรื่องอยากถาม</title>
<link href="https://fonts.googleapis.com/css2?family=Mali:wght@400;600&display=swap" rel="stylesheet">
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body { font-family: 'Mali', sans-serif; background: #dcecf8; color: #274766; }
  main { max-width: 430px; margin: auto; min-height: 100vh; min-height: 100dvh;
         background: linear-gradient(#f4faff, #c7e0f5);
         display: flex; align-items: center; justify-content: center; padding: 32px 24px; }
  section { display: none; width: 100%; text-align: center; animation: in .6s ease; }
  section.on { display: block; }
  @keyframes in { from { opacity: 0; transform: translateY(14px); } }
  h1 { font-size: 1.7rem; margin-bottom: 14px; }
  p { line-height: 1.9; margin-bottom: 18px; }
  .photo { width: 100%; aspect-ratio: 4/5; border-radius: 24px; background: #b7d6f0;
           display: grid; place-items: center; overflow: hidden; margin-bottom: 20px; }
  .photo img { width: 100%; height: 100%; object-fit: cover; grid-area: 1/1; }
  .photo span { grid-area: 1/1; }
  button { font: 600 1rem 'Mali', sans-serif; border: 0; border-radius: 999px;
           padding: 14px 30px; margin: 6px; cursor: pointer;
           background: #4f8fc9; color: #fff; }
  button.soft { background: #fff; color: #4f8fc9; }
  #player { display: none; position: fixed; bottom: 0; left: 0; right: 0;
            max-width: 430px; height: 200px; margin: auto; }
  #player iframe { width: 100%; height: 100%; border: 0; }
  body.playing main { padding-bottom: 220px; }
</style>
</head>
<body>

<!-- เพลงจาก YouTube: เปลี่ยนเพลงได้ที่รหัสหลัง /embed/ (และหลัง playlist=) -->
<div id="player"></div>

<main>
  <section class="on">
    <h1>มีจดหมายถึงเธอ 💌</h1>
    <p>เปิดอ่านได้<br>แต่ห้ามแอบยิ้มคนเดียวนะ</p>
    <button id="open">เปิดอ่าน</button>
  </section>

  <section>
    <!-- ใส่รูป: วางไฟล์ชื่อ photo.jpg ไว้โฟลเดอร์เดียวกัน -->
    <div class="photo"><span>[ใส่รูป]</span><img src="photo.jpg" alt="รูปของเรา" onerror="this.remove()"></div>
    <p>ตั้งแต่ได้รู้จักเธอ<br>วันธรรมดาก็มีเรื่องให้ยิ้มมากขึ้น</p>
    <button class="next">ต่อไป</button>
  </section>

  <section>
    <h1>ถึง [ชื่อเขา]</h1>
    <p>เราชอบเวลาได้คุย ได้ฟัง และได้อยู่ข้าง ๆ เธอ
       วันนี้เลยอยากบอกตรง ๆ ว่าเราชอบเธอ
       ไม่ต้องรีบตอบนะ คำตอบไหนเราก็จะรับฟัง</p>
    <button class="next">มีคำถามหนึ่งข้อ</button>
  </section>

  <section>
    <h1>เป็นแฟนกับเรานะ? 🩵</h1>
    <button id="yes">ตกลง</button>
    <button id="wait" class="soft">ขอคิดก่อน</button>
  </section>

  <section id="yay">
    <h1>ดีใจที่สุดเลย 🎉</h1>
    <p>แคปหน้านี้ส่งมาให้เราหน่อยนะ<br>จะเก็บไว้เป็นวันแรกของเรา</p>
  </section>

  <section id="later">
    <h1>ได้เลย 🩵</h1>
    <p>ใช้เวลาได้ตามสบายนะ<br>ขอบคุณที่อ่านจนจบ</p>
  </section>
</main>

<script>
  const pages = [...document.querySelectorAll('section')];
  const player = document.getElementById('player');
  const show = el => pages.forEach(p => p.classList.toggle('on', p === el));
  const next = () => show(pages[pages.findIndex(p => p.classList.contains('on')) + 1]);

  // โหลดตัวเล่นเพลงตอนกด "เปิดอ่าน"
  document.getElementById('open').onclick = () => {
    player.innerHTML = '<iframe src="https://www.youtube.com/embed/pJ6c0FNWkqE?autoplay=1&loop=1&playlist=pJ6c0FNWkqE&playsinline=1" title="เพลงของเรา" allow="autoplay; encrypted-media" referrerpolicy="strict-origin-when-cross-origin"></iframe>';
    player.style.display = 'block';
    document.body.classList.add('playing');
    next();
  };
  document.querySelectorAll('.next').forEach(b => b.onclick = next);
  document.getElementById('yes').onclick = () => show(document.getElementById('yay'));
  document.getElementById('wait').onclick = () => show(document.getElementById('later'));
</script>
</body>
</html>
