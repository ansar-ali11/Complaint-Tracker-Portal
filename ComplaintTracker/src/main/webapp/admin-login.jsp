<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login | Complaint Tracker</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Arial', sans-serif;
        }
        
        body {
            background: #f5f7fa;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }
        
        .login-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
            padding: 40px;
        }
        
        .logo {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .logo i {
            font-size: 2.5rem;
            color: #3498db;
            margin-bottom: 10px;
        }
        
        h1 {
            font-size: 1.5rem;
            color: #2c3e50;
            text-align: center;
            margin-bottom: 5px;
        }
        
        .subtitle {
            color: #7f8c8d;
            text-align: center;
            font-size: 0.9rem;
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #2c3e50;
            font-size: 0.9rem;
        }
        
        input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 1rem;
        }
        
        input:focus {
            border-color: #3498db;
            outline: none;
        }
        
        .password-field {
            position: relative;
        }
        
        .toggle-password {
            position: absolute;
            right: 15px;
            top: 12px;
            color: #95a5a6;
            cursor: pointer;
        }
        
        button {
            width: 100%;
            padding: 12px;
            background: #3498db;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 1rem;
            cursor: pointer;
            margin-top: 10px;
        }
        
        button:hover {
            background: #2980b9;
        }
        
        .error-message {
            color: #e74c3c;
            font-size: 0.9rem;
            margin-bottom: 15px;
            display: none;
        }
        
        .notice {
            font-size: 0.8rem;
            color: #7f8c8d;
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<div class="login-card">
    <div class="logo">
        <i class="fas fa-user-shield"></i>
        <h1>Admin Portal</h1>
        <p class="subtitle">Sign in to manage complaints</p>
    </div>
    
    <%-- Error message display --%>
    <% if (request.getParameter("error") != null) { %>
        <div class="error-message" style="display: block;">
            <i class="fas fa-exclamation-circle"></i> Invalid credentials
        </div>
    <% } %>
    
    <form action="admin-login" method="post">
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" 
                   id="email" 
                   name="email" 
                   required
                   placeholder="admin@institution.edu">
        </div>
        
        <div class="form-group">
            <label for="password">Password</label>
            <div class="password-field">
                <input type="password" 
                       id="password" 
                       name="password" 
                       required
                       placeholder="Enter your password">
                <i class="fas fa-eye toggle-password" id="togglePassword"></i>
            </div>
        </div>
        
        <button type="submit">
            <i class="fas fa-lock"></i> Sign In
        </button>
    </form>
    
    <p class="notice">
        <i class="fas fa-info-circle"></i> Authorized access only
    </p>
</div>

<script>
    // Toggle password visibility
    const togglePassword = document.getElementById('togglePassword');
    const password = document.getElementById('password');
    
    togglePassword.addEventListener('click', function() {
        const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
        password.setAttribute('type', type);
        this.classList.toggle('fa-eye-slash');
    });
    
    // Hide error when typing
    document.querySelectorAll('input').forEach(input => {
        input.addEventListener('input', () => {
            document.querySelector('.error-message').style.display = 'none';
        });
    });
</script>

</body>
</html>