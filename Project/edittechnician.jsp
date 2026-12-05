<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Aduan Kolej | Edit Technician Profile</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: #f4f6f9; color: #263445; }

        /* ===== SIDEBAR ===== */
        .sidebar {
            width: 240px;
            height: 100vh;
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            padding: 25px 15px;
            border-right: 1px solid rgba(255, 255, 255, 0.25);
            background:
                linear-gradient(180deg,
                    rgba(214, 80, 160, 0.55) 0%,
                    rgba(90, 100, 230, 0.45) 30%,
                    rgba(5, 5, 8, 0) 65%),
                #07070d;
        }
        .logo { font-size: 21px; font-weight: bold; letter-spacing: 1px; margin-bottom: 8px; }
        .subtitle { font-size: 12px; color: rgba(255, 255, 255, 0.8); margin-bottom: 35px; }
        .sidebar a {
            display: block;
            padding: 14px;
            margin-bottom: 8px;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            border: 1px solid transparent;
            transition: 0.25s ease;
        }
        .sidebar a:hover { background: rgba(255, 255, 255, 0.12); }
        .sidebar a.active {
            background: linear-gradient(90deg, rgba(214, 80, 160, 0.6), rgba(90, 100, 230, 0.6));
            border-color: rgba(255, 255, 255, 0.3);
            font-weight: 600;
        }
        /* ===== END SIDEBAR ===== */

        .main { margin-left: 240px; padding: 30px; min-height: 100vh; }
        .topbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; flex-wrap: wrap; gap: 12px; }
        .topbar h1 { font-size: 26px; }
        .topbar p { color: #718096; font-size: 14px; margin-top: 4px; }
        .box { background: white; padding: 22px; border-radius: 10px; box-shadow: 0 2px 8px #0000000d; }
        @media (max-width: 800px) {
            .sidebar { position: static; width: 100%; height: auto; }
            .main { margin-left: 0; padding: 20px; }
        }

        .layout { display: grid; grid-template-columns: 280px 1fr; gap: 20px; max-width: 1000px; }
        .summary { text-align: center; align-self: start; }
        .avatar {
            width: 90px; height: 90px; border-radius: 50%; margin: 0 auto 14px;
            display: grid; place-items: center;
            font-size: 32px; font-weight: bold; color: white;
            background: linear-gradient(135deg, #b8458f, #5a64e6);
        }
        .summary h2 { font-size: 20px; }
        .summary p { color: #718096; font-size: 13px; margin-top: 4px; }
        .badge {
            display: inline-block; margin-top: 12px; padding: 6px 12px; border-radius: 20px;
            font-size: 12px; font-weight: bold; background: #d1fae5; color: #047857;
        }

        .box h3 { font-size: 18px; margin-bottom: 18px; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
        .field { display: flex; flex-direction: column; gap: 6px; }
        .field label { font-size: 13px; font-weight: bold; color: #526174; }
        .field input {
            padding: 10px; border: 1px solid #bbb; border-radius: 4px; font-size: 14px;
            color: #263445; background: #fff;
        }
        .field input:focus {
            outline: none;
            border-color: #b8458f;
            box-shadow: 0 0 0 2px rgba(184, 69, 143, 0.15);
        }
        .field input[readonly] { background: #f1f3f6; color: #6b7785; cursor: not-allowed; }

        .actions { display: flex; align-items: center; gap: 12px; margin-top: 20px; flex-wrap: wrap; }
        .save-btn {
            padding: 11px 22px; border: 0; border-radius: 4px; cursor: pointer;
            font-size: 14px; font-weight: bold; color: white;
            background: linear-gradient(90deg, #b8458f, #5a64e6);
        }
        .save-btn:hover { opacity: 0.92; }
        .cancel-btn {
            padding: 10px 18px; border: 1px solid #bbb; border-radius: 4px;
            text-decoration: none; font-size: 14px; color: #526174; background: #fff;
        }
        .cancel-btn:hover { background: #f4f6f9; color: #263445; }

        .msg-success {
            margin-top: 14px; padding: 10px 12px; border-radius: 4px;
            font-size: 13px; color: #047857; background: #d1fae5;
        }
        .msg-error {
            margin-top: 14px; padding: 10px 12px; border-radius: 4px;
            font-size: 13px; color: #b91c1c; background: #fee2e2; border: 1px solid #fca5a5;
        }

        @media (max-width: 800px) { .layout, .form-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
    <%
        String fullName = request.getAttribute("name") != null
                ? request.getAttribute("name").toString()
                : (session.getAttribute("name") != null ? session.getAttribute("name").toString() : "Ahmad Bin Razak");

        String staffId = request.getAttribute("staffId") != null
                ? request.getAttribute("staffId").toString()
                : (session.getAttribute("staffId") != null ? session.getAttribute("staffId").toString() : "TECH-0012");

        String specialization = request.getAttribute("specialization") != null
                ? request.getAttribute("specialization").toString()
                : (session.getAttribute("specialization") != null ? session.getAttribute("specialization").toString() : "Electrical & Plumbing");

        String assignedCollege = request.getAttribute("assignedCollege") != null
                ? request.getAttribute("assignedCollege").toString()
                : (session.getAttribute("assignedCollege") != null ? session.getAttribute("assignedCollege").toString() : "Kolej Kediaman Utama");

        String phone = request.getAttribute("phone") != null
                ? request.getAttribute("phone").toString()
                : (session.getAttribute("phone") != null ? session.getAttribute("phone").toString() : "012-345 6789");

        String email = request.getAttribute("email") != null
                ? request.getAttribute("email").toString()
                : (session.getAttribute("email") != null ? session.getAttribute("email").toString() : "ahmad.razak@kolej.edu.my");

        String status = request.getAttribute("status") != null
                ? request.getAttribute("status").toString()
                : (session.getAttribute("status") != null ? session.getAttribute("status").toString() : "Active");

        String[] parts = fullName.trim().split("\\s+");
        String initials = parts.length >= 2
                ? ("" + parts[0].charAt(0) + parts[1].charAt(0)).toUpperCase()
                : (fullName.trim().length() >= 2 ? fullName.trim().substring(0, 2).toUpperCase() : "TC");
    %>

    <aside class="sidebar">
        <div class="logo">E-Aduan Kolej</div>
        <div class="subtitle">Technician Panel</div>
        <nav>
            <a href="technician.jsp">Assigned Complaints</a>
            <a href="technician-history.jsp">Completed Jobs</a>
            <a href="technician-profile.jsp" class="active">Profile</a>
            <a href="logout">Logout</a>
        </nav>
    </aside>

    <main class="main">
        <header class="topbar">
            <div>
                <h1>Edit Technician Profile</h1>
                <p>Update your contact details.</p>
            </div>
            <div style="font-weight: bold;"><%= fullName.toUpperCase() %></div>
        </header>

        <div class="layout">
            <section class="box summary">
                <div class="avatar"><%= initials %></div>
                <h2><%= fullName %></h2>
                <p><%= specialization %></p>
                <p><%= assignedCollege %></p>
                <span class="badge"><%= status %></span>
            </section>

            <section class="box">
                <h3>Personal Information</h3>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="msg-error"><%= request.getAttribute("error") %></div>
                <% } %>

                <% if (request.getAttribute("success") != null) { %>
                    <div class="msg-success"><%= request.getAttribute("success") %></div>
                <% } %>

                <form id="techProfileForm" action="update-technician-profile" method="post">
                    <div class="form-grid">
                        <div class="field">
                            <label for="name">Full Name</label>
                            <input type="text" id="name" name="name" value="<%= fullName %>" readonly>
                        </div>
                        <div class="field">
                            <label for="staffId">Staff ID</label>
                            <input type="text" id="staffId" name="staffId" value="<%= staffId %>" readonly>
                        </div>
                        <div class="field">
                            <label for="specialization">Specialization</label>
                            <input type="text" id="specialization" name="specialization" value="<%= specialization %>" readonly>
                        </div>
                        <div class="field">
                            <label for="assignedCollege">Assigned College</label>
                            <input type="text" id="assignedCollege" name="assignedCollege" value="<%= assignedCollege %>" readonly>
                        </div>
                        <div class="field">
                            <label for="phone">Phone Number</label>
                            <input type="text" id="phone" name="phone" value="<%= phone %>" required>
                        </div>
                        <div class="field">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" value="<%= email %>" required>
                        </div>
                    </div>

                    <div class="actions">
                        <button type="submit" class="save-btn">Save Changes</button>
                        <a href="technician-profile.jsp" class="cancel-btn">Cancel</a>
                    </div>
                </form>
            </section>
        </div>
    </main>

</body>
</html>