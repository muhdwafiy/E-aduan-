<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>E Aduan - Sign Up</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }

    html { background: #07070d; }

    body {
      font-family: 'Poppins', sans-serif;
      color: #fff;
      min-height: 100vh;
    }

    /* WALLPAPER: layers from top to bottom. If one image fails to load, the next one shows.
       1) soft pink-blue tint  2) your own file css/register-bg.jpg (optional)
       3) online photo (Unsplash, free licence)  4) hero-bg.jpg from the login page  5) black */
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      z-index: -1;
      background:
        linear-gradient(180deg, rgba(7, 7, 13, 0.30) 0%, rgba(7, 7, 13, 0.10) 45%, rgba(7, 7, 13, 0.70) 100%),
        linear-gradient(120deg, rgba(214, 80, 160, 0.16), rgba(90, 100, 230, 0.16)),
        url("css/register-bg.jpg") center / cover no-repeat,
        url("https://images.unsplash.com/photo-1570551736921-2feed6b971ba?auto=format&fit=crop&w=2400&q=80") center / cover no-repeat,
        url("css/hero-bg.jpg") center / cover no-repeat,
        #000;
    }

    .page {
      display: flex;
      min-height: 100vh;
    }

    /* ---------- left: message ---------- */
    .intro {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      padding: 40px 64px 72px;
    }
    .brand {
      font-size: 20px;
      font-weight: 600;
      letter-spacing: 0.5px;
    }
    .intro h1 {
      font-size: clamp(34px, 4vw, 54px);
      font-weight: 600;
      line-height: 1.15;
      max-width: 480px;
      text-shadow: 0 2px 24px rgba(0, 0, 0, 0.6);
    }
    .intro p {
      margin-top: 16px;
      max-width: 420px;
      font-size: 16px;
      line-height: 1.65;
      color: rgba(255, 255, 255, 0.9);
      text-shadow: 0 1px 14px rgba(0, 0, 0, 0.7);
    }

    /* ---------- right: glass form panel ---------- */
    .panel {
      width: 600px;
      max-width: 100%;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      padding: 44px 56px;
      background: rgba(8, 8, 18, 0.50);
      -webkit-backdrop-filter: blur(24px) saturate(120%);
      backdrop-filter: blur(24px) saturate(120%);
      border-left: 1px solid rgba(255, 255, 255, 0.18);
    }
    .panel h2 {
      font-size: 34px;
      font-weight: 500;
    }
    .panel .sub {
      font-size: 14px;
      color: rgba(255, 255, 255, 0.7);
      margin: 4px 0 14px;
    }

    .row {
      display: grid;
      grid-template-columns: 1fr 1fr;
      column-gap: 28px;
    }
    .full { grid-column: 1 / -1; }

    /* field: label floats up when typing, icon on the right */
    .field {
      position: relative;
      margin: 16px 0 4px;
      border-bottom: 1.5px solid rgba(255, 255, 255, 0.55);
      padding-right: 28px;
      transition: border-color 0.2s, box-shadow 0.2s;
    }
    .field input {
      width: 100%;
      height: 46px;
      padding-top: 14px;
      background: transparent;
      border: 0;
      outline: 0;
      color: #fff;
      font: inherit;
      font-size: 15px;
    }
    .field label {
      position: absolute;
      left: 0;
      top: 50%;
      transform: translateY(-50%);
      font-size: 15px;
      color: rgba(255, 255, 255, 0.78);
      pointer-events: none;
      transition: all 0.15s ease;
    }
    .field input:focus ~ label,
    .field input:not(:placeholder-shown) ~ label {
      top: 5px;
      transform: none;
      font-size: 11.5px;
      color: #f59ad0;
    }
    .field svg {
      position: absolute;
      right: 0;
      bottom: 12px;
      width: 18px;
      height: 18px;
      stroke: rgba(255, 255, 255, 0.85);
      fill: none;
      stroke-width: 2;
      stroke-linecap: round;
      stroke-linejoin: round;
    }
    .field:focus-within {
      border-bottom-color: #d650a0;
      box-shadow: 0 8px 12px -10px #d650a0;
    }

    /* dropdown (select) fields */
    .field select {
      width: 100%;
      height: 46px;
      padding-top: 14px;
      background: transparent;
      border: 0;
      outline: 0;
      color: #fff;
      font: inherit;
      font-size: 15px;
      cursor: pointer;
      -webkit-appearance: none;
      appearance: none;
    }
    .field select:focus ~ label,
    .field select:valid ~ label {
      top: 5px;
      transform: none;
      font-size: 11.5px;
      color: #f59ad0;
    }
    .field select option,
    .field select optgroup {
      background: #1a1030;
      color: #fff;
    }
    .field svg { pointer-events: none; }

    /* confirm tick */
    .agree {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-top: 22px;
      font-size: 13px;
      color: rgba(255, 255, 255, 0.85);
    }
    .agree input {
      width: 16px;
      height: 16px;
      accent-color: #d650a0;
    }

    /* buttons */
    .actions {
      display: flex;
      align-items: center;
      gap: 26px;
      margin-top: 26px;
      flex-wrap: wrap;
    }
    .btn {
      font-family: inherit;
      font-size: 15px;
      font-weight: 600;
      color: #fff;
      border: 0;
      border-radius: 999px;
      padding: 13px 34px;
      cursor: pointer;
      background: linear-gradient(90deg, #d650a0, #5a64e6);
      box-shadow: 0 8px 24px rgba(214, 80, 160, 0.35);
      transition: transform 0.15s, box-shadow 0.15s;
    }
    .btn:hover {
      transform: translateY(-1px);
      box-shadow: 0 10px 30px rgba(90, 100, 230, 0.5);
    }
    .btn:focus-visible,
    .login-link:focus-visible {
      outline: 2px solid #fff;
      outline-offset: 3px;
    }
    .login-link {
      font-size: 14px;
      color: #fff;
      text-decoration: underline;
      text-underline-offset: 4px;
    }

    /* messages */
    .msg-error {
      background: rgba(255, 70, 90, 0.2);
      border: 1px solid rgba(255, 120, 130, 0.65);
      padding: 10px 14px;
      border-radius: 8px;
      font-size: 14px;
      margin-top: 14px;
    }

    /* tablet / phone */
    @media (max-width: 900px) {
      .page { flex-direction: column; }
      .intro { padding: 28px 24px 28px; gap: 28px; }
      .intro p { font-size: 15px; }
      .panel {
        width: 100%;
        min-height: 0;
        padding: 32px 24px 40px;
        border-left: 0;
        border-top: 1px solid rgba(255, 255, 255, 0.18);
      }
    }
    @media (max-width: 520px) {
      .row { grid-template-columns: 1fr; }
    }
  </style>
</head>

<body>
  <div class="page">

    <!-- LEFT: message -->
    <section class="intro">
      <div class="brand">E Aduan</div>
      <div>
        <h1>New to E Aduan?</h1>
        <p>Create a student account to report hostel problems and follow each repair, all in one place.</p>
      </div>
    </section>

    <!-- RIGHT: form. action="register" = servlet/controller that saves to the database -->
    <section class="panel">
      <h2>Sign Up</h2>
      <p class="sub">Student account</p>

      <form action="register" method="post" onsubmit="return checkPassword()">

        <!-- error message from controller (e.g. email already used) -->
        <% if (request.getAttribute("error") != null) { %>
          <div class="msg-error"><%= request.getAttribute("error") %></div>
        <% } %>

        <div class="row">
          <div class="field">
            <input type="text" name="name" placeholder=" " required>
            <label>Full name</label>
            <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><circle cx="12" cy="10" r="3"/><path d="M6.2 18.5a8 8 0 0 1 11.6 0"/></svg>
          </div>
          <div class="field">
            <input type="text" name="studentId" placeholder=" " required>
            <label>Student ID</label>
            <svg viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="14" rx="2"/><circle cx="9" cy="11" r="2"/><path d="M6 16c.6-1.6 5.4-1.6 6 0M14 10h4M14 14h4"/></svg>
          </div>
          <div class="field">
            <input type="text" name="username" placeholder=" " pattern="[A-Za-z0-9_]{4,20}" title="4 to 20 letters, numbers or underscore" autocomplete="username" required>
            <label>Username (for login)</label>
            <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="4"/><path d="M16 8v5a3 3 0 0 0 6 0v-1a10 10 0 1 0-4 8"/></svg>
          </div>
          <div class="field">
            <input type="email" name="email" placeholder=" " required>
            <label>Email</label>
            <svg viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></svg>
          </div>
          <div class="field">
            <input type="tel" name="phone" placeholder=" " required>
            <label>Phone number</label>
            <svg viewBox="0 0 24 24"><path d="M5 4h4l2 5-2.5 1.5a11 11 0 0 0 5 5L15 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2z"/></svg>
          </div>
          <div class="field">
            <select name="college" required>
              <option value="" disabled selected hidden></option>
              <optgroup label="Men's colleges">
                <option value="Kolej Delima">Kolej Delima</option>
                <option value="Kolej Meranti">Kolej Meranti</option>
                <option value="Kolej Perindu">Kolej Perindu</option>
                <option value="Kolej Teratai">Kolej Teratai</option>
              </optgroup>
              <optgroup label="Women's colleges">
                <option value="Kolej Anggerik">Kolej Anggerik</option>
                <option value="Kolej Mawar">Kolej Mawar</option>
                <option value="Kolej Melati">Kolej Melati</option>
                <option value="Kolej Seroja">Kolej Seroja</option>
              </optgroup>
            </select>
            <label>College</label>
            <svg viewBox="0 0 24 24"><path d="m6 9 6 6 6-6"/></svg>
          </div>
          <div class="field">
            <select name="block" required>
              <option value="" disabled selected hidden></option>
              <option value="A">Block A</option>
              <option value="B">Block B</option>
              <option value="C">Block C</option>
              <option value="D">Block D</option>
            </select>
            <label>Block</label>
            <svg viewBox="0 0 24 24"><path d="m6 9 6 6 6-6"/></svg>
          </div>
          <div class="field">
            <input type="text" name="room" placeholder=" " required>
            <label>Room number</label>
            <svg viewBox="0 0 24 24"><path d="M4 20V5a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v15"/><path d="M2 20h20M12 12h.01"/></svg>
          </div>
          <div class="field">
            <input type="password" name="password" id="password" minlength="8" placeholder=" " autocomplete="new-password" required>
            <label>Password (min 8)</label>
            <svg viewBox="0 0 24 24"><rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/></svg>
          </div>
          <div class="field">
            <input type="password" name="confirmPassword" id="confirmPassword" placeholder=" " autocomplete="new-password" required>
            <label>Confirm password</label>
            <svg viewBox="0 0 24 24"><rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/></svg>
          </div>
        </div>

        <div id="pwError" class="msg-error" style="display:none;">Passwords do not match. Type the same password in both fields.</div>

        <label class="agree">
          <input type="checkbox" required>
          I confirm the details above are correct
        </label>

        <div class="actions">
          <button type="submit" class="btn">Create account</button>
          <a class="login-link" href="index.jsp">Have an account? Log in</a>
        </div>
      </form>
    </section>

  </div>

  <script>
    // simple check in the browser before the form is sent
    function checkPassword() {
      var p1 = document.getElementById("password").value;
      var p2 = document.getElementById("confirmPassword").value;
      var err = document.getElementById("pwError");
      if (p1 !== p2) {
        err.style.display = "block";
        return false;
      }
      err.style.display = "none";
      return true;
    }
  </script>
</body>
</html>
