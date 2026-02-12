<%@ Page Language="C#" AutoEventWireup="true" CodeFile="help.aspx.cs" Inherits="help" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Help Page</title>

    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        #content {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }

        .policy-section {
            background-color: #fff;
            border: 1px solid #ddd;
            margin-bottom: 20px;
            padding: 20px;
            text-align: justify;
            overflow: hidden;
        }

        .policy-section img {
            display: block;
            margin: 0 auto;
            margin-bottom: 15px; /* Add margin below the image */
        }

        h2 {
            color: #FF0000;
        }

        h3 {
            color: #000;
        }

        p {
            color: #333;
        }

        /* Add more styles as needed */
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div id="content">
            <div class="policy-section" id="termsOfService">
                <img src="help pic/terms_icon.jpg" alt="Terms of Service Icon" height="100" width="100" />
                <h2>Terms of Service</h2>
                <p>Welcome to Lost and found!</p>

    <p>By accessing and using our services, you agree to comply with and be bound by the following terms and conditions. Please read these terms carefully before using our website.</p>

    <h3> Acceptance of Terms</h3>
    <p>By accessing this website, you are agreeing to be bound by these website Terms of Service, all applicable laws, and regulations, and agree that you are responsible for compliance with any applicable local laws. If you do not agree with any of these terms, you are prohibited from using or accessing this site.</p>

    <h3> Use License</h3>
    <p>Permission is granted to temporarily download one copy of the materials (information or software) on Lost and Found's website for personal, non-commercial transitory viewing only.</p>

    <!-- Add more sections and content as needed -->

    <p>Last Updated: 2023</p>
</div>

        </div>

       <div class="policy-section" id="privacyPolicy">
                <img src="help pic/privacy.jpg" alt="Privacy Policy Icon" height="100" width="100" />
                <h2>Privacy Policy</h2>
                <p>We respect your privacy and are committed to protecting your personal information. Our Privacy Policy explains how we collect, use, and safeguard your data.</p>
                
    <h3>Information Collection</h3>
    <p>We collect basic personal information, such as your name and email, to enhance your experience on our website. We do not share your information with third parties.</p>

    <h3>Usage of Information</h3>
    <p>Your information is used to improve our services, respond to inquiries, and personalize your user experience. We do not sell or rent your information to others.</p>

    <!-- Add more sections and content as needed -->

    <h3>Updates to Privacy Policy</h3>
    <p>This Privacy Policy may be updated periodically. Check this page for any changes. By using our services, you agree to the terms outlined in this policy.</p>

    <p>Last Updated: [Date]</p>
</div>
   
   <div class="policy-section" id="usageGuidelines">
                <img src="help pic/guidelines_icon.jpg" alt="Usage Guidelines Icon" height="100" width="100" />
                <h2>Usage Guidelines</h2>
                <p>Welcome to Lost And Found ! We've outlined some basic guidelines to ensure a positive and respectful experience for all users:</p>
            

     

    <h3> Respect Others</h3>
    <p>Treat fellow users with courtesy and respect. Avoid offensive language, harassment, or any form of harmful behavior.</p>

    <h3>  Content Policy</h3>
    <p>Do not post content that is illegal, infringes on copyrights, or violates any laws. Ensure your contributions are appropriate and follow community standards.</p>

    <!-- Add more guidelines as needed -->

    <h3>  Reporting Violations</h3>
    <p>If you encounter violations of these guidelines, report them to our moderation team. We'll take appropriate action to maintain a safe and enjoyable environment.</p>

    <p>Last Updated: [Date]</p>
</div>


    </div>
    </form>
</body>
</html>
