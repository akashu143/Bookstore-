<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>E-book store</title>
    <style>
        /* Reset default margin and padding */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            
        }

        body {
            font-family: 'Arial', sans-serif;
            
        }

        /* Header styling */
        .header {
            background: linear-gradient(135deg, #4b79a1, #283e51);
            padding: 15px 0;
            color: white;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        /* Container for alignment */
        .container {
            width: 90%;
            max-width: 1200px;
            margin: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        /* Logo */
        .logo img {
            width: 40px;
            height: 40px;
        }

        /* Navigation menu */
        .nav-menu {
            display: flex;
            gap: 60px;
        }

        /* Links styling */
        .nav-menu a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            position: relative;
            padding: 8px 0;
            transition: color 0.3s ease;
        }

        /* Hover effect */
        .nav-menu a::after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 0%;
            height: 2px;
            background: white;
            transition: width 0.3s ease;
        }

        .nav-menu a:hover::after {
            width: 100%;
        }

        .nav-menu a:hover {
            color: #f0db4f;
        }

        /* Hamburger menu */
        .menu-toggle {
            display: none;
            flex-direction: column;
            cursor: pointer;
        }

        .menu-toggle span {
            width: 25px;
            height: 3px;
            background: white;
            margin-bottom: 4px;
            border-radius: 3px;
        }

        /* Responsive design */
        @media (max-width: 768px) {
            .nav-menu {
                position: absolute;
                top: 70px;
                right: 0;
                background: #283e51;
                flex-direction: column;
                width: 200px;
                text-align: center;
                display: none;
                box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
                border-radius: 0 0 8px 8px;
            }

            .nav-menu a {
                padding: 15px 0;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }

            .menu-toggle {
                display: flex;
            }

            .nav-menu.active {
                display: flex;
            }
        }
    </style>
</head>
<body>

<header class="header">
    <div class="container">
        <div class="logo">
            <a href="index.jsp"><img src="img/im1.PNG" alt="E-Book Store Logo" style="width: 150px;"> </a>
        </div>
        <nav class="nav-menu">
            <a href="AboutUs.jsp">About Us</a>
            <a href="ContactUs.jsp">Contact Us</a>
            <a href="register.jsp">New User Registration</a>
            <a href="LoginHome.jsp">Login</a>
        </nav>
        <div class="menu-toggle" id="mobile-menu">
            <span></span>
            <span></span>
            <span></span>
        </div>
    </div>
</header>

<script>
    const mobileMenu = document.getElementById('mobile-menu');
    const navMenu = document.querySelector('.nav-menu');

    mobileMenu.addEventListener('click', () => {
        navMenu.classList.toggle('active');
    });
</script>

</body>
</html>
