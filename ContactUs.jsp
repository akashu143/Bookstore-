<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
  <title>Contact Us</title>
  <style>
    body {
      font-family: Arial, Helvetica, sans-serif;
      background-color: #f2f2f2;
      margin: 0;
      padding: 0;
    }

    .contact-container {
      max-width: 700px;
      margin: 60px auto;
      background-color: #fff;
      padding: 40px;
      border-radius: 12px;
      box-shadow: 0 0 20px rgba(0,0,0,0.1);
    }

    h2 {
      text-align: center;
      color: #2c3e50;
      margin-bottom: 30px;
      font-size: 28px;
      border-bottom: 2px solid #3498db;
      padding-bottom: 10px;
    }

    p {
      font-size: 16px;
      line-height: 1.8;
      color: #333;
    }

    .contact-info {
      margin-top: 30px;
    }

    .contact-info h4 {
      color: #2980b9;
      margin-bottom: 5px;
    }

    .contact-info p {
      margin: 5px 0 20px 0;
    }

    .back-link {
      display: inline-block;
      margin-top: 30px;
      color: #3498db;
      text-decoration: none;
      font-weight: bold;
    }

    .back-link:hover {
      text-decoration: underline;
    }

    /* Comment Box Styling */
    .comment-box {
      margin-top: 40px;
    }

    .comment-box h3 {
      color: #2c3e50;
      margin-bottom: 15px;
    }

    .comment-box textarea {
      width: 100%;
      height: 120px;
      padding: 10px;
      font-size: 14px;
      border: 1px solid #ccc;
      border-radius: 6px;
      resize: vertical;
    }

    .comment-box input[type="submit"] {
      margin-top: 15px;
      background-color: #3498db;
      color: white;
      border: none;
      padding: 10px 20px;
      font-size: 16px;
      border-radius: 6px;
      cursor: pointer;
    }

    .comment-box input[type="submit"]:hover {
      background-color: #2980b9;
    }
  </style>
</head>
<body>

  <div class="contact-container">
    <h2>Contact Us</h2>
    <p>
      If you have any suggestions or queries regarding our services and updates provided by us,
      feel free to contact us. Your suggestions are welcome for enhancing our services.
    </p>

    <div class="contact-info">
      <h4>Mailing Address:</h4>
      <p>
        C-10, Sector-3, Noida,<br/>
        U.P. Pincode-201301
      </p>

      <h4>Phone:</h4>
      <p>+91 9881737337</p>

      <h4>Email:</h4>
      <p><a href="mailto:info@E_bookstore.com">info@E_bookstore.com</a></p>
    </div>

    <!-- Comment Box -->
    <div class="comment-box">
      <h3>Leave a Comment or Suggestion</h3>
      <form action="SubmitComment.jsp" method="post">
        <textarea name="comment" placeholder="Write your comment here..."></textarea>
        <br/>
        <input type="submit" value="Submit Comment" />
      </form>
    </div>

    <a class="back-link" href="index.jsp">? Back to Home</a>
  </div>

</body>
</html>
