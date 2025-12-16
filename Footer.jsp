<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Online Book Store</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            
            
        }

        /* Footer Styling */
        #footer {
            background: #333;
            color: white;
            text-align: center;
            padding: 40px 10px;
            font-size: 14px;
            position: relative;
            
        }

        #footer p {
            margin: 10px 0;
        }

        /* Social Media Icon Styling */
        .social-icons {
            margin: 10px 0;
        }

        .social-icons a {
            display: inline-block;
            margin: 0 10px;
            color: white;
            text-decoration: none;
            font-size: 20px;
            transition: transform 0.3s, color 0.3s;
        }

        .social-icons a:hover {
            color: #f0db4f;
            transform: scale(1.2);
        }

        /* Responsive Text */
        @media (max-width: 600px) {
            #footer {
                font-size: 12px;
                padding: 15px 5px;
            }

            .social-icons a {
                margin: 0 5px;
                font-size: 18px;
            }
        }
    </style>
    <!-- Font Awesome CDN for Social Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

    <!-- Footer Section -->
    <div id="footer">
        <img src="img/im1.PNG" alt="E-Book Store Logo" style="width: 150px;">
        <div class="social-icons">
            <a href="https://facebook.com" target="_blank" title="Facebook"><i class="fab fa-facebook-f"></i></a>
            <a href="https://twitter.com" target="_blank" title="Twitter"><i class="fab fa-twitter"></i></a>
            <a href="https://instagram.com" target="_blank" title="Instagram"><i class="fab fa-instagram"></i></a>
            <a href="https://linkedin.com" target="_blank" title="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
        </div>
        <p>Copy &copy; of any contents of this website is strictly prohibited.</p>
    </div>

</body>
</html>
