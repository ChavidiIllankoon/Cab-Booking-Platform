<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RideEasy - Driver Login</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #1E3A8A;        /* Deep Professional Blue */
            --primary-light: #3B82F6;   /* Lighter Blue for Accents */
            --secondary: #10B981;       /* Emerald Green for Success */
            --accent: #F59E0B;          /* Amber for Highlights */
            --bg-light: #F3F4F6;        /* Light Gray Background */
            --text-dark: #111827;       /* Dark Gray Text */
            --card-bg: #FFFFFF;         /* White Card Background */
            --shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            --danger: #EF4444;          /* Red for Errors */
            --border-radius: 12px;
            --gradient: linear-gradient(135deg, var(--primary), var(--primary-light));
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--gradient);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            padding: 1rem;
        }

        .login-container {
            background: var(--card-bg);
            padding: 2.5rem;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            max-width: 400px;
            width: 100%;
            animation: fadeIn 0.7s ease-in-out;
            text-align: center;
            position: relative;
        }

        .login-container h2 {
            color: var(--primary);
            font-size: 1.8rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
            text-align: left;
        }

        .form-group label {
            font-size: 0.9rem;
            font-weight: 500;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
            display: block;
        }

        .form-group input {
            width: 100%;
            padding: 0.8rem;
            border: 1px solid #E2E8F0;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
            background: #F9FAFB;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--primary-light);
            box-shadow: 0 0 8px rgba(59, 130, 246, 0.2);
        }

        .form-group input:invalid[required]:not(:placeholder-shown) {
            border-color: var(--danger);
        }

        .error-text {
            color: var(--danger);
            font-size: 0.85rem;
            margin-top: 0.25rem;
            display: none;
        }

        .btn-login {
            width: 100%;
            padding: 0.9rem;
            background: var(--gradient);
            border: none;
            border-radius: 8px;
            color: #FFFFFF;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.3s ease, transform 0.2s ease;
            position: relative;
            overflow: hidden;
        }

        .btn-login:hover {
            background: linear-gradient(135deg, var(--primary-light), var(--primary));
            transform: translateY(-2px);
        }

        .btn-login:disabled {
            background: #94A3B8;
            cursor: not-allowed;
        }

        .btn-login.loading::after {
            content: '';
            position: absolute;
            width: 20px;
            height: 20px;
            border: 2px solid #FFFFFF;
            border-top: 2px solid transparent;
            border-radius: 50%;
            animation: spin 0.6s linear infinite;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
        }

        .notification {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            font-weight: 500;
            font-size: 0.9rem;
            animation: slideIn 0.5s ease;
        }

        .error-message {
            background: #FEE2E2;
            color: var(--danger);
        }

        .success-message {
            background: #D1FAE5;
            color: var(--secondary);
        }

        .register-link {
            margin-top: 1.5rem;
            font-size: 0.9rem;
        }

        .register-link a {
            color: var(--primary-light);
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .register-link a:hover {
            color: var(--primary);
            text-decoration: underline;
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes slideIn {
            from { transform: translateX(-20px); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }

        @keyframes spin {
            0% { transform: translate(-50%, -50%) rotate(0deg); }
            100% { transform: translate(-50%, -50%) rotate(360deg); }
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .login-container {
                padding: 1.5rem;
            }
            .login-container h2 {
                font-size: 1.5rem;
            }
            .btn-login {
                font-size: 0.95rem;
            }
        }
    </style>
</head>
<body>
<div class="login-container">
    <h2><i class="fas fa-taxi"></i> Driver Login</h2>
    <% if (request.getAttribute("error") != null) { %>
    <div class="notification error-message">
        <i class="fas fa-exclamation-circle"></i><%= request.getAttribute("error") %>
    </div>
    <% } %>
    <% if (request.getAttribute("success") != null) { %>
    <div class="notification success-message">
        <i class="fas fa-check-circle"></i><%= request.getAttribute("success") %>
    </div>
    <% } %>
    <form id="loginForm" action="${pageContext.request.contextPath}/LoginServlet" method="post" onsubmit="return validateForm()">
        <input type="hidden" name="role" value="driver">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required placeholder="Enter username" aria-required="true" aria-describedby="username-error">
            <span class="error-text" id="username-error">Username is required</span>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required placeholder="Enter password" aria-required="true" aria-describedby="password-error">
            <span class="error-text" id="password-error">Password is required</span>
        </div>
        <button type="submit" class="btn-login" id="loginButton">Login</button>
    </form>
    <div class="register-link">
        Don't have an account? <a href="${pageContext.request.contextPath}/pages/register.jsp">Register here</a>
    </div>
</div>

<script>
    function validateForm() {
        let isValid = true;
        const username = document.getElementById('username').value.trim();
        const password = document.getElementById('password').value.trim();
        const usernameError = document.getElementById('username-error');
        const passwordError = document.getElementById('password-error');
        const loginButton = document.getElementById('loginButton');

        usernameError.style.display = 'none';
        passwordError.style.display = 'none';

        if (!username) {
            usernameError.style.display = 'block';
            isValid = false;
        }
        if (!password) {
            passwordError.style.display = 'block';
            isValid = false;
        }

        if (isValid) {
            loginButton.classList.add('loading');
            loginButton.disabled = true;
            loginButton.textContent = 'Logging in...';
        }

        return isValid;
    }

    document.getElementById('username').addEventListener('input', () => {
        document.getElementById('username-error').style.display = 'none';
    });
    document.getElementById('password').addEventListener('input', () => {
        document.getElementById('password-error').style.display = 'none';
    });
</script>
</body>
</html>