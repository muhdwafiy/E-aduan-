<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Aduan Kolej | Edit Profile</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', Arial, sans-serif;
        }

        body {
            background: #f4f6f9;
            color: #263445;
        }

        /* Sidebar Navigation */
        .sidebar {
            width: 240px;
            height: 100vh;
            background: linear-gradient(180deg,
                rgba(214, 80, 160, 0.55) 0%,
                rgba(90, 100, 230, 0.45) 30%,
                rgba(5, 5, 8, 0) 65%),
                #07070d;
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            padding: 25px 15px;
        }

        .logo {
            font-size: 21px;
            font-weight: 700;
            margin-bottom: 6px;
        }

        .subtitle {
            font-size: 12px;
            color: #cbd8e8;
            margin-bottom: 35px;
        }

        .sidebar a {
            display: block;
            padding: 13px 14px;
            margin-bottom: 8px;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            transition: background 0.2s;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #440088;
        }

        /* Main Content Area */
        .main {
            margin-left: 240px;
            padding: 30px;
            min-height: 100vh;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            flex-wrap: wrap;
            gap: 12px;
        }

        .topbar h1 {
            font-size: 26px;
            font-weight: 600;
        }

        /* Layout */
        .profile-container {
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 25px;
            max-width: 1000px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .avatar-section {
            text-align: center;
            align-self: start;
        }

        .avatar {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #d650a0, #5900b3);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 34px;
            font-weight: 700;
            margin: 0 auto 15px;
        }

        .avatar-section h3 {
            font-size: 18px;
            margin-bottom: 4px;
        }

        .avatar-section p {
            color: #718096;
            font-size: 13px;
        }

        .status-badge {
            display: inline-block;
            margin-top: 12px;
            color: #2f855a;
            background: #f0fff4;
            border: 1px solid #c6f6d5;
            padding: 4px 12px;
            border-radius: 999px;
            font-weight: 600;
            font-size: 12px;
        }

        /* Form Fields */
        .section-title {
            font-size: 17px;
            font-weight: 600;
            margin-bottom: 18px;
            color: #1a202c;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px 22px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            font-size: 12px;
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 6px;
            letter-spacing: 0.3px;
        }

        .form-group input,
        .form-group select {
            height: 42px;
            padding: 0 12px;
            border: 1.5px solid #cbd5e0;
            border-radius: 8px;
            font-size: 14px;
            color: #1a202c;
            background: #fff;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #d650a0;
            box-shadow: 0 0 0 3px rgba(214, 80, 160, 0.14);
        }

        .form-group input[readonly] {
            background: #f7fafc;
            color: #718096;
            cursor: not-allowed;
        }

        .hint {
            font-size: 11.5px;
            color: #718096;
            margin-top: 5px;
        }

        /* Alerts */
        .msg-error {
            background: #fff5f5;
            border: 1px solid #feb2b2;
            color: #c53030;
            padding: 11px 14px;
            border-radius: 8px;
            font-size: 13.5px;
            margin-bottom: 18px;
        }

        .msg-success {
            background: #f0fff4;
            border: 1px solid #9ae6b4;
            color: #276749;
            padding: 11px 14px;
            border-radius: 8px;
            font-size: 13.5px;
            margin-bottom: 18px;
        }

        /* Actions */
        .actions {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-top: 26px;
            flex-wrap: wrap;
        }

        .btn-save {
            font-size: 14px;
            font-weight: 600;
            color: #fff;
            border: 0;
            border-radius: 999px;
            padding: 11px 28px;
            cursor: pointer;
            background: linear-gradient(90deg, #d650a0, #5a64e6);
            box-shadow: 0 6px 18px rgba(214, 80, 160, 0.3);
            transition: transform 0.15s, box-shadow 0.15s;
        }

        .btn-save:hover {
            transform: translateY(-1px);
            box-shadow: 0 8px 22px rgba(90, 100, 230, 0.4);
        }

        .btn-cancel {
            font-size: 14px;
            font-weight: 500;
            color: #4a5568;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 999px;
            border: 1px solid #cbd5e0;
            background: #fff;
            transition: background 0.15s, color 0.15s;
        }

        .btn-cancel:hover {
            background: #edf2f7;
            color: #1a202c;
        }

        .footer {
            margin-top: 35px;
            color: #718096;
            font-size: 12px;
            text-align: center;
        }

        @media (max-width: 900px) {
            .sidebar {
                position: static;
                width: 100%;
                height: auto;
            }
            .main {
                margin-left: 0;
                padding: 20px;
            }
            .profile-container {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 600px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

    <%
        String fullName = request.getAttribute("name") != null
                ? request.getAttribute("name").toString()
                : (session.getAttribute("name") != null ? session.getAttribute("name").toString() : "ALIFF IKRAM BIN IBRAHIM");

        String studentId = request.getAttribute("studentId") != null
                ? request.getAttribute("studentId").toString()
                : (session.getAttribute("studentId") != null ? session.getAttribute("studentId").toString() : "2024891023");

        String username = request.getAttribute("username") != null
                ? request.getAttribute("username").toString()
                : (session.getAttribute("username") != null ? session.getAttribute("username").toString() : "aliff_ikram");

        String email = request.getAttribute("email") != null
                ? request.getAttribute("email").toString()
                : (session.getAttribute("email") != null ? session.getAttribute("email").toString() : "aliffikram@student.uitm.edu.my");

        String phone = request.getAttribute("phone") != null
                ? request.getAttribute("phone").toString()
                : (session.getAttribute("phone") != null ? session.getAttribute("phone").toString() : "+60 12-345 6789");

        String college = request.getAttribute("college") != null
                ? request.getAttribute("college").toString()
                : (session.getAttribute("college") != null ? session.getAttribute("college").toString() : "Kolej Delima");

        String block = request.getAttribute("block") != null
                ? request.getAttribute("block").toString()
                : (session.getAttribute("block") != null ? session.getAttribute("block").toString() : "A");

        String room = request.getAttribute("room") != null
                ? request.getAttribute("room").toString()
                : (session.getAttribute("room") != null ? session.getAttribute("room").toString() : "302");

        String shortName = fullName.trim().length() > 0 ? fullName.trim().split("\\s+")[0] : "STUDENT";
        String[] nameParts = fullName.trim().split("\\s+");
        String initials = nameParts.length >= 2
                ? ("" + nameParts[0].charAt(0) + nameParts[1].charAt(0)).toUpperCase()
                : (fullName.trim().length() >= 2 ? fullName.trim().substring(0, 2).toUpperCase() : "ST");
    %>

    <!-- Sidebar Navigation -->
    <aside class="sidebar">
        <div class="logo">E-Aduan Kolej</div>
        <div class="subtitle">Colleges Maintenance &amp; Repair</div>

        <nav>
            <a href="dashboard.jsp">Dashboard</a>
            <a href="submit-complaint.jsp">Submit Complaint</a>
            <a href="my-complaints.jsp">My Complaints</a>
            <a href="notifications.jsp">Notifications</a>
            <a href="profile.jsp" class="active">Profile</a>
            <a href="logout">Logout</a>
        </nav>
    </aside>

    <!-- Main Content -->
    <main class="main">

        <header class="topbar">
            <div>
                <h1>Edit Profile</h1>
                <p style="color: #718096; font-size: 14px; margin-top: 4px;">Update your personal details and hostel room information.</p>
            </div>
            <div style="font-weight: 600;"><%= fullName %></div>
        </header>

        <div class="profile-container">

            <!-- Left Summary Card -->
            <div class="card avatar-section">
                <div class="avatar"><%= initials %></div>
                <h3><%= shortName %></h3>
                <p><%= studentId %></p>
                <p style="margin-top: 6px;"><%= college %> &bull; Block <%= block %> - <%= room %></p>
                <span class="status-badge">&#9679; Active Resident</span>
            </div>

            <!-- Right Edit Form Card -->
            <div class="card">
                <h2 class="section-title">Account &amp; Hostel Information</h2>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="msg-error"><%= request.getAttribute("error") %></div>
                <% } %>

                <% if (request.getAttribute("success") != null) { %>
                    <div class="msg-success"><%= request.getAttribute("success") %></div>
                <% } %>

                <form action="update-profile" method="post">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="name">Full Name</label>
                            <input type="text" id="name" name="name" value="<%= fullName %>" required>
                        </div>

                        <div class="form-group">
                            <label for="studentId">Student ID</label>
                            <input type="text" id="studentId" name="studentId" value="<%= studentId %>" readonly>
                            <span class="hint">Student ID cannot be changed.</span>
                        </div>

                        <div class="form-group">
                            <label for="username">Username</label>
                            <input type="text" id="username" name="username" value="<%= username %>"
                                   pattern="[A-Za-z0-9_]{4,20}"
                                   title="4 to 20 letters, numbers or underscore" required>
                        </div>

                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" value="<%= email %>" required>
                        </div>

                        <div class="form-group">
                            <label for="phone">Phone Number</label>
                            <input type="tel" id="phone" name="phone" value="<%= phone %>" required>
                        </div>

                        <div class="form-group">
                            <label for="college">College</label>
                            <select id="college" name="college" required>
                                <optgroup label="Men's colleges">
                                    <option value="Kolej Delima" <%= "Kolej Delima".equals(college) ? "selected" : "" %>>Kolej Delima</option>
                                    <option value="Kolej Meranti" <%= "Kolej Meranti".equals(college) ? "selected" : "" %>>Kolej Meranti</option>
                                    <option value="Kolej Perindu" <%= "Kolej Perindu".equals(college) ? "selected" : "" %>>Kolej Perindu</option>
                                    <option value="Kolej Teratai" <%= "Kolej Teratai".equals(college) ? "selected" : "" %>>Kolej Teratai</option>
                                </optgroup>
                                <optgroup label="Women's colleges">
                                    <option value="Kolej Anggerik" <%= "Kolej Anggerik".equals(college) ? "selected" : "" %>>Kolej Anggerik</option>
                                    <option value="Kolej Mawar" <%= "Kolej Mawar".equals(college) ? "selected" : "" %>>Kolej Mawar</option>
                                    <option value="Kolej Melati" <%= "Kolej Melati".equals(college) ? "selected" : "" %>>Kolej Melati</option>
                                    <option value="Kolej Seroja" <%= "Kolej Seroja".equals(college) ? "selected" : "" %>>Kolej Seroja</option>
                                </optgroup>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="block">Block</label>
                            <select id="block" name="block" required>
                                <option value="A" <%= "A".equals(block) ? "selected" : "" %>>Block A</option>
                                <option value="B" <%= "B".equals(block) ? "selected" : "" %>>Block B</option>
                                <option value="C" <%= "C".equals(block) ? "selected" : "" %>>Block C</option>
                                <option value="D" <%= "D".equals(block) ? "selected" : "" %>>Block D</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="room">Room Number</label>
                            <input type="text" id="room" name="room" value="<%= room %>" required>
                        </div>
                    </div>

                    <div class="actions">
                        <button type="submit" class="btn-save">Save Changes</button>
                        <a href="profile.jsp" class="btn-cancel">Cancel</a>
                    </div>
                </form>
            </div>

        </div>

        <footer class="footer">
            E-Aduan Kolej &copy; 2026 | Colleges Maintenance &amp; Repair System
        </footer>

    </main>

</body>
</html>