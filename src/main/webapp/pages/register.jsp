<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RideEasy - Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #2563eb;
            --secondary-color: #1e40af;
            --accent-color: #3b82f6;
            --text-color: #1f2937;
            --light-text: #6b7280;
            --card-bg: #ffffff;
            --gradient-start: #2563eb;
            --gradient-end: #1e40af;
        }
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, var(--gradient-start), var(--gradient-end));
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            overflow: hidden;
        }
        .register-container {
            background: var(--card-bg);
            padding: 2.5rem;
            border-radius: 1rem;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            max-width: 500px;
            width: 100%;
            animation: fadeIn 0.7s ease-in;
            margin: 1rem;
        }
        .register-container h2 {
            color: var(--primary-color);
            text-align: center;
            margin-bottom: 1.5rem;
            font-weight: 600;
            font-size: 1.8rem;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .register-container h2 i {
            margin-right: 0.5rem;
            color: var(--accent-color);
        }
        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }
        .form-group label {
            font-size: 0.9rem;
            color: var(--text-color);
            font-weight: 500;
            margin-bottom: 0.5rem;
            display: block;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid #d1d5db;
            border-radius: 0.5rem;
            font-size: 1rem;
            transition: border-color 0.3s, box-shadow 0.3s;
            background: #f9fafb;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: var(--accent-color);
            box-shadow: 0 0 8px rgba(59, 130, 246, 0.2);
        }
        .form-group input:invalid[required]:not(:placeholder-shown) {
            border-color: #ef4444;
        }
        .btn-register {
            width: 100%;
            padding: 0.75rem;
            background: linear-gradient(135deg, var(--gradient-start), var(--gradient-end));
            border: none;
            border-radius: 0.5rem;
            color: white;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
            position: relative;
            overflow: hidden;
        }
        .btn-register:hover {
            background: linear-gradient(135deg, var(--gradient-end), var(--gradient-start));
            transform: translateY(-2px);
        }
        .btn-register:disabled {
            background: #94a3b8;
            cursor: not-allowed;
        }
        .btn-register.loading::after {
            content: '';
            position: absolute;
            width: 20px;
            height: 20px;
            border: 2px solid white;
            border-top: 2px solid transparent;
            border-radius: 50%;
            animation: spin 0.6s linear infinite;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
        }
        @keyframes spin {
            0% { transform: translate(-50%, -50%) rotate(0deg); }
            100% { transform: translate(-50%, -50%) rotate(360deg); }
        }
        .error-message, .success-message {
            padding: 0.75rem;
            border-radius: 0.5rem;
            margin-bottom: 1.5rem;
            text-align: center;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .error-message {
            background: #fef2f2;
            color: #b91c1c;
        }
        .error-message i, .success-message i {
            margin-right: 0.5rem;
        }
        .success-message {
            background: #ecfdf5;
            color: #065f46;
        }
        .login-link {
            text-align: center;
            margin-top: 1.5rem;
            font-size: 0.9rem;
        }
        .login-link a {
            color: var(--accent-color);
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }
        .login-link a:hover {
            color: var(--gradient-end);
            text-decoration: underline;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @media (max-width: 576px) {
            .register-container {
                padding: 1.5rem;
            }
            .register-container h2 {
                font-size: 1.5rem;
            }
            .form-group input, .form-group select {
                font-size: 0.95rem;
            }
            .btn-register {
                font-size: 0.95rem;
            }
        }
    </style>
</head>
<body>
<div class="register-container">
    <h2><i class="fas fa-taxi"></i> RideEasy Register</h2>
    <% if (request.getAttribute("error") != null) { %>
    <div class="error-message"><i class="fas fa-exclamation-circle"></i><%= request.getAttribute("error") %></div>
    <% } %>
    <% if (request.getAttribute("success") != null) { %>
    <div class="success-message"><i class="fas fa-check-circle"></i><%= request.getAttribute("success") %></div>
    <% } %>
    <form id="registerForm" action="${pageContext.request.contextPath}/RegisterServlet" method="post">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required placeholder="Enter username" aria-required="true" aria-describedby="username-error">
            <div id="username-error" class="error-message" style="display: none;">Username is required</div>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required placeholder="Enter password" aria-required="true" aria-describedby="password-error">
            <div id="password-error" class="error-message" style="display: none;">Password is required</div>
        </div>
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" required placeholder="Enter email" aria-required="true" aria-describedby="email-error">
            <div id="email-error" class="error-message" style="display: none;">Email is required</div>
        </div>
        <div class="form-group">
            <label for="role">Role</label>
            <select id="role" name="role" required aria-required="true" aria-describedby="role-error">
                <option value="user">User</option>
                <option value="driver">Driver</option>
            </select>
            <div id="role-error" class="error-message" style="display: none;">Role is required</div>
        </div>
        <button type="submit" class="btn-register" id="registerButton">Register</button>
    </form>
    <div class="login-link">
        Already have an account? <a href="${pageContext.request.contextPath}/pages/login.jsp">Login here</a>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Client-side form validation and loading state
    const form = document.getElementById('registerForm');
    const registerButton = document.getElementById('registerButton');
    const usernameInput = document.getElementById('username');
    const passwordInput = document.getElementById('password');
    const emailInput = document.getElementById('email');
    const roleInput = document.getElementById('role');
    const usernameError = document.getElementById('username-error');
    const passwordError = document.getElementById('password-error');
    const emailError = document.getElementById('email-error');
    const roleError = document.getElementById('role-error');

    form.addEventListener('submit', function(event) {
        let isValid = true;

        // Reset error messages
        usernameError.style.display = 'none';
        passwordError.style.display = 'none';
        emailError.style.display = 'none';
        roleError.style.display = 'none';

        // Validate username
        if (!usernameInput.value.trim()) {
            usernameError.style.display = 'block';
            isValid = false;
        }

        // Validate password
        if (!passwordInput.value.trim()) {
            passwordError.style.display = 'block';
            isValid = false;
        }

        // Validate email
        if (!emailInput.value.trim()) {
            emailError.style.display = 'block';
            isValid = false;
        }

        // Validate role
        if (!roleInput.value) {
            roleError.style.display = 'block';
            isValid = false;
        }

        if (!isValid) {
            event.preventDefault();
            return;
        }

        // Add loading state
        registerButton.classList.add('loading');
        registerButton.disabled = true;
        registerButton.textContent = 'Registering...';

        // Simulate server delay (remove in production)
        setTimeout(() => {
            form.submit(); // Actual form submission
        }, 1000);
    });

    // Clear error messages on input
    usernameInput.addEventListener('input', () => {
        usernameError.style.display = 'none';
    });
    passwordInput.addEventListener('input', () => {
        passwordError.style.display = 'none';
    });
    emailInput.addEventListener('input', () => {
        emailError.style.display = 'none';
    });
    roleInput.addEventListener('change', () => {
        roleError.style.display = 'none';
    });
</script>
</body>
</html>