<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
 
        .login-container {
            background: #ffffff;
            padding: 25px;
            border-radius: 8px;
            width: 300px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }
 
        .login-container h2 {
            text-align: center;
            margin-bottom: 20px;
        }
 
        .login-container label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }
 
        .login-container input {
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
 
        .login-container button {
            width: 100%;
            padding: 10px;
            background-color: #0078d4;
            color: #ffffff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
    </style>
</head>
<body>
 
<div class="login-container">
    <h2>Login</h2>
 
    <form onsubmit="return validateLogin()">
        <label for="username">Username</label>
        <input type="text" id="username" name="username">
 
        <label for="password">Password</label>
        <input type="password" id="password" name="password">
 
        <button type="submit">Login</button>
    </form>
</div>
 
<script src="validation.js"></script>
</body>
</html>
has context menu


has context menu